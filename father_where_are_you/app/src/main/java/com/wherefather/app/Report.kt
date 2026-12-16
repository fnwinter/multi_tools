package com.wherefather.app

import android.content.Context
import android.graphics.Bitmap
import android.location.Location
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlin.math.roundToInt

/** 위치 하나로 만든, 보낼 내용. */
class Report(val map: Bitmap?, val mmsText: String, val smsText: String) {
    companion object {
        /** 작업 스레드에서 호출. 위치를 전혀 알 수 없으면 null. */
        fun create(context: Context): Report? {
            val finder = LocationFinder(context)
            val l = finder.find() ?: return null
            return of(l, finder.address(l))
        }

        private fun of(l: Location, address: String?): Report {
            val stale = LocationFinder.ageSec(l) > 120
            val time = SimpleDateFormat("M월 d일 HH:mm", Locale.KOREA).format(Date(l.time))
            val accuracy = "오차 약 ${l.accuracy.roundToInt()}m"
            val coords = String.format(Locale.US, "%.6f,%.6f", l.latitude, l.longitude)
            val link = "https://maps.google.com/?q=$coords"
            val heading = if (stale) "아빠의 마지막 위치" else "아빠 지금 여기 있어"
            val where = address ?: coords
            val detail = "$time · $accuracy"
            return Report(
                map = MapRenderer.render(l, where, if (stale) "마지막 위치 · $detail" else detail),
                mmsText = "$heading\n$where\n$detail\n$link",
                // 한글 SMS 한 통(70자) 안팎이 되도록 짧게
                smsText = "${if (stale) "아빠 $time 위치" else "아빠 위치"} $link",
            )
        }
    }
}
