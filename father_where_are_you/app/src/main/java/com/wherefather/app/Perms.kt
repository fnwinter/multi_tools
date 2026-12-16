package com.wherefather.app

import android.Manifest.permission.ACCESS_BACKGROUND_LOCATION
import android.Manifest.permission.ACCESS_COARSE_LOCATION
import android.Manifest.permission.ACCESS_FINE_LOCATION
import android.Manifest.permission.POST_NOTIFICATIONS
import android.Manifest.permission.READ_CONTACTS
import android.Manifest.permission.READ_SMS
import android.Manifest.permission.RECEIVE_MMS
import android.Manifest.permission.RECEIVE_SMS
import android.Manifest.permission.RECEIVE_WAP_PUSH
import android.Manifest.permission.SEND_SMS
import android.app.NotificationManager
import android.content.ComponentName
import android.content.Context
import android.content.pm.PackageManager
import android.location.LocationManager
import android.os.Build
import android.os.PowerManager

object Perms {
    val SMS = arrayOf(RECEIVE_SMS, RECEIVE_MMS, RECEIVE_WAP_PUSH, READ_SMS, SEND_SMS)
    val CONTACTS = arrayOf(READ_CONTACTS)
    val LOCATION = arrayOf(ACCESS_FINE_LOCATION, ACCESS_COARSE_LOCATION)
    val BACKGROUND = arrayOf(ACCESS_BACKGROUND_LOCATION)
    val NOTIFICATION =
        if (Build.VERSION.SDK_INT >= 33) arrayOf(POST_NOTIFICATIONS) else emptyArray()

    fun has(c: Context, perms: Array<String>) =
        perms.all { c.checkSelfPermission(it) == PackageManager.PERMISSION_GRANTED }

    /** 대략적 위치만 허용한 경우에도 동작은 하므로 둘 중 하나면 된다. */
    fun hasAnyLocation(c: Context) = LOCATION.any { has(c, arrayOf(it)) }

    fun listener(c: Context) = ComponentName(c, MessageListener::class.java)

    /** RCS 감지에 필요한 ‘알림 접근’. 일반 권한 창이 아니라 설정 화면에서만 켤 수 있다. */
    fun notificationAccess(c: Context) =
        c.getSystemService(NotificationManager::class.java).isNotificationListenerAccessGranted(listener(c))

    fun locationOn(c: Context) = c.getSystemService(LocationManager::class.java).isLocationEnabled

    fun batteryUnrestricted(c: Context) =
        c.getSystemService(PowerManager::class.java).isIgnoringBatteryOptimizations(c.packageName)
}
