package com.wherefather.app

import kotlin.math.PI
import kotlin.math.asinh
import kotlin.math.cos
import kotlin.math.tan

/** 웹 메르카토르 지도의 픽셀 좌표 계산 (타일 한 변 256px). */
object Mercator {
    const val TILE = 256

    fun x(lon: Double, zoom: Int) = (lon + 180) / 360 * TILE * (1 shl zoom)

    fun y(lat: Double, zoom: Int) =
        (1 - asinh(tan(Math.toRadians(lat))) / PI) / 2 * TILE * (1 shl zoom)

    fun metersPerPixel(lat: Double, zoom: Int) =
        156543.03392 * cos(Math.toRadians(lat)) / (1 shl zoom)
}
