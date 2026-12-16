package com.wherefather.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent

object Notifications {
    const val PROGRESS_ID = 1
    private const val RESULT_ID = 2
    private const val CHANNEL = "reply"

    fun build(c: Context, title: String, text: String): Notification {
        c.getSystemService(NotificationManager::class.java).createNotificationChannel(
            NotificationChannel(CHANNEL, "위치 답장", NotificationManager.IMPORTANCE_DEFAULT)
        )
        val open = PendingIntent.getActivity(
            c, 0, Intent(c, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE
        )
        return Notification.Builder(c, CHANNEL)
            .setSmallIcon(R.drawable.ic_pin)
            .setContentTitle(title)
            .setContentText(text)
            .setContentIntent(open)
            .setAutoCancel(true)
            .build()
    }

    /** 위치가 나갈 때마다 폰 주인이 알 수 있도록 결과를 항상 알린다. */
    fun result(c: Context, title: String, text: String) {
        val n = build(c, title, text)
        c.getSystemService(NotificationManager::class.java).notify(RESULT_ID, n)
    }
}
