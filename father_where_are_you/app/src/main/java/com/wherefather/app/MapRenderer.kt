package com.wherefather.app

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.location.Location
import android.text.TextPaint
import android.text.TextUtils
import android.util.Log
import java.io.ByteArrayOutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.Callable
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit
import kotlin.math.floor

/** OpenStreetMap 타일을 이어 붙여 현재 위치 핀이 찍힌 지도 이미지를 만든다. */
object MapRenderer {
    private const val VIEW = 512          // 지도에서 잘라낼 영역(타일 픽셀)
    private const val SCALE = 1.5f        // 휴대폰에서 글자가 보이도록 확대
    private const val SIZE = 768          // VIEW * SCALE
    private const val BANNER = 112
    private const val MAX_BYTES = 250_000 // 통신사 MMS 용량 제한(보통 300KB)보다 작게

    /** 지도를 전혀 받지 못하면 null. */
    fun render(l: Location, title: String, subtitle: String): Bitmap? {
        val zoom = when {
            l.accuracy <= 100 -> 16
            l.accuracy <= 500 -> 14
            else -> 12
        }
        val left = Mercator.x(l.longitude, zoom) - VIEW / 2
        val top = Mercator.y(l.latitude, zoom) - VIEW / 2
        val tiles = download(zoom, left, top)
        if (tiles.isEmpty()) return null

        val bmp = Bitmap.createBitmap(SIZE, SIZE + BANNER, Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp)
        c.drawColor(Color.rgb(224, 224, 224))
        val smooth = Paint(Paint.FILTER_BITMAP_FLAG)
        for ((pos, tile) in tiles) {
            val x = ((pos.first * Mercator.TILE - left) * SCALE).toFloat()
            val y = ((pos.second * Mercator.TILE - top) * SCALE).toFloat()
            val side = Mercator.TILE * SCALE
            c.drawBitmap(tile, null, RectF(x, y, x + side, y + side), smooth)
        }
        val radius = (l.accuracy / Mercator.metersPerPixel(l.latitude, zoom) * SCALE).toFloat()
        drawMarker(c, SIZE / 2f, SIZE / 2f, radius)
        drawCredit(c)
        drawBanner(c, title, subtitle)
        return bmp
    }

    fun toJpeg(bmp: Bitmap): ByteArray {
        var quality = 85
        while (true) {
            val out = ByteArrayOutputStream()
            bmp.compress(Bitmap.CompressFormat.JPEG, quality, out)
            if (out.size() <= MAX_BYTES || quality <= 25) return out.toByteArray()
            quality -= 15
        }
    }

    private fun download(zoom: Int, left: Double, top: Double): Map<Pair<Int, Int>, Bitmap> {
        val n = 1 shl zoom
        fun index(px: Double) = floor(px / Mercator.TILE).toInt()
        val wanted = (index(left)..index(left + VIEW - 1)).flatMap { x ->
            (index(top)..index(top + VIEW - 1)).filter { it in 0 until n }.map { y -> x to y }
        }
        val pool = Executors.newFixedThreadPool(2)
        try {
            val jobs = wanted.map { (x, y) -> Callable { fetch(zoom, Math.floorMod(x, n), y) } }
            val results = pool.invokeAll(jobs, 25, TimeUnit.SECONDS)
            return wanted.zip(results).mapNotNull { (pos, f) ->
                val tile = if (f.isCancelled) null else f.get()
                tile?.let { pos to it }
            }.toMap()
        } finally {
            pool.shutdownNow()
        }
    }

    private fun fetch(z: Int, x: Int, y: Int): Bitmap? = try {
        val conn = URL("https://tile.openstreetmap.org/$z/$x/$y.png").openConnection() as HttpURLConnection
        conn.connectTimeout = 8000
        conn.readTimeout = 8000
        conn.setRequestProperty("User-Agent", "WhereFather/1.0 (Android; com.wherefather.app)")
        try {
            if (conn.responseCode == 200) conn.inputStream.use(BitmapFactory::decodeStream) else null
        } finally {
            conn.disconnect()
        }
    } catch (e: Exception) {
        Log.w("WhereFather", "tile failed: ${e.javaClass.simpleName}")
        null
    }

    private fun drawMarker(c: Canvas, x: Float, y: Float, radius: Float) {
        val p = Paint(Paint.ANTI_ALIAS_FLAG)
        p.color = Color.argb(45, 30, 111, 217)
        c.drawCircle(x, y, radius, p)

        // 핀 끝(x, y)이 실제 위치를 가리킨다.
        val r = 26f
        val cy = y - 60f
        val tail = Path().apply {
            moveTo(x - r * 0.9f, cy + r * 0.44f)
            lineTo(x, y)
            lineTo(x + r * 0.9f, cy + r * 0.44f)
            close()
        }
        val pin = Path().apply {
            addCircle(x, cy, r, Path.Direction.CW)
            op(tail, Path.Op.UNION)
        }
        p.color = Color.WHITE
        p.style = Paint.Style.STROKE
        p.strokeWidth = 8f
        p.strokeJoin = Paint.Join.ROUND
        c.drawPath(pin, p)
        p.style = Paint.Style.FILL
        p.color = Color.rgb(220, 38, 38)
        c.drawPath(pin, p)
        p.color = Color.WHITE
        c.drawCircle(x, cy, 10f, p)
    }

    private fun drawCredit(c: Canvas) {
        val text = "© OpenStreetMap contributors"
        val p = Paint(Paint.ANTI_ALIAS_FLAG).apply { textSize = 18f }
        val w = p.measureText(text) + 16
        p.color = Color.argb(210, 255, 255, 255)
        c.drawRect(SIZE - w, SIZE - 28f, SIZE.toFloat(), SIZE.toFloat(), p)
        p.color = Color.DKGRAY
        c.drawText(text, SIZE - w + 8, SIZE - 8f, p)
    }

    private fun drawBanner(c: Canvas, title: String, subtitle: String) {
        val p = TextPaint(Paint.ANTI_ALIAS_FLAG)
        p.color = Color.rgb(30, 41, 59)
        c.drawRect(0f, SIZE.toFloat(), SIZE.toFloat(), (SIZE + BANNER).toFloat(), p)
        fun line(s: String, size: Float, baseline: Float) {
            p.textSize = size
            val fit = TextUtils.ellipsize(s, p, SIZE - 48f, TextUtils.TruncateAt.END)
            c.drawText(fit.toString(), 24f, SIZE + baseline, p)
        }
        p.color = Color.WHITE
        p.isFakeBoldText = true
        line(title, 32f, 46f)
        p.isFakeBoldText = false
        p.color = Color.rgb(203, 213, 225)
        line(subtitle, 24f, 86f)
    }
}
