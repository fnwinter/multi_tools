package com.wherefather.app

import android.annotation.SuppressLint
import android.content.Context
import android.location.Address
import android.location.Geocoder
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Bundle
import android.os.Looper
import android.os.SystemClock
import java.util.Locale
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

/** 모든 함수는 작업 스레드에서 호출해야 한다(블로킹). */
class LocationFinder(private val context: Context) {
    private val manager = context.getSystemService(LocationManager::class.java)

    /**
     * 정확한 위치를 최대 [timeoutSec]초 기다린다. 못 얻으면 그동안 받은 것 중 가장 정확한 위치,
     * 그것도 없으면(실내 등) 마지막으로 알려진 위치를 쓴다.
     */
    @SuppressLint("MissingPermission")
    fun find(timeoutSec: Long = 30): Location? {
        val providers = manager.getProviders(true).filter { it != LocationManager.PASSIVE_PROVIDER }
        val last = manager.allProviders.mapNotNull {
            try { manager.getLastKnownLocation(it) } catch (_: SecurityException) { null }
        }.maxByOrNull { it.elapsedRealtimeNanos }
        if (last != null && ageSec(last) < 30 && last.accuracy <= GOOD_METERS) return last

        val done = CountDownLatch(1)
        val lock = Any()
        var best: Location? = null
        val listener = object : LocationListener {
            override fun onLocationChanged(l: Location) {
                if (ageSec(l) > 60) return
                synchronized(lock) {
                    val b = best
                    if (b == null || l.accuracy <= b.accuracy) best = l
                }
                if (l.accuracy <= GOOD_METERS) done.countDown()
            }
            // Android 10에는 기본 구현이 없어 생략하면 크래시가 난다.
            override fun onProviderEnabled(provider: String) {}
            override fun onProviderDisabled(provider: String) {}
            @Deprecated("Deprecated in Java")
            override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) {}
        }
        try {
            var listening = false
            for (p in providers) {
                try {
                    manager.requestLocationUpdates(p, 1000L, 0f, listener, Looper.getMainLooper())
                    listening = true
                } catch (_: SecurityException) { // '대략적 위치'만 허용되면 GPS 제공자는 거부된다
                }
            }
            if (listening) done.await(timeoutSec, TimeUnit.SECONDS)
        } finally {
            manager.removeUpdates(listener)
        }
        return synchronized(lock) { best } ?: last
    }

    /** 주소 변환은 부가 정보라서 실패하거나 5초를 넘기면 포기한다. */
    fun address(l: Location): String? {
        if (!Geocoder.isPresent()) return null
        var found: String? = null
        val t = Thread {
            found = try {
                @Suppress("DEPRECATION")
                Geocoder(context, Locale.KOREA).getFromLocation(l.latitude, l.longitude, 1)
                    ?.firstOrNull()?.let(::format)
            } catch (_: Exception) {
                null
            }
        }
        t.start()
        t.join(5000)
        return if (t.isAlive) null else found
    }

    private fun format(a: Address) = a.getAddressLine(0)?.removePrefix("대한민국")?.trim()

    companion object {
        private const val GOOD_METERS = 40f
        fun ageSec(l: Location) =
            (SystemClock.elapsedRealtimeNanos() - l.elapsedRealtimeNanos) / 1_000_000_000
    }
}
