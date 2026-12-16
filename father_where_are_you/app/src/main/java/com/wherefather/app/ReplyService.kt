package com.wherefather.app

import android.app.Activity
import android.app.PendingIntent
import android.app.Service
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import android.telephony.SmsManager
import android.telephony.SubscriptionManager
import android.util.Log
import androidx.core.content.ContextCompat
import androidx.core.content.FileProvider
import java.io.File
import java.util.UUID
import java.util.concurrent.CountDownLatch
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit

/** 위치 확인 → 지도 생성 → MMS 전송. MMS가 안 되면 지도 링크를 SMS로 보낸다. */
class ReplyService : Service() {
    private val worker = Executors.newSingleThreadExecutor()

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val name = intent?.getStringExtra("name").orEmpty()
        val phone = intent?.getStringExtra("phone").orEmpty()
        val subId = intent?.getIntExtra("subId", -1) ?: -1
        startForeground(
            Notifications.PROGRESS_ID,
            Notifications.build(this, "${name}님에게 위치를 보내는 중", "현재 위치를 확인하고 있어요"),
            ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION,
        )
        worker.execute {
            val (title, detail) = try {
                reply(phone, smsManager(subId))
            } catch (e: Exception) {
                Log.e(TAG, "reply failed", e)
                "위치를 보내지 못했어요" to (e.message ?: e.javaClass.simpleName)
            }
            Store(this).addLog("$name: $title - $detail")
            Notifications.result(this, "$name: $title", detail)
            stopSelf(startId)
        }
        return START_NOT_STICKY
    }

    override fun onDestroy() {
        worker.shutdown()
        super.onDestroy()
    }

    private fun reply(phone: String, sms: SmsManager): Pair<String, String> {
        val report = Report.create(this)
        if (report == null) {
            val why = if (Perms.locationOn(this)) "위치 신호를 잡지 못함" else "폰의 위치 서비스가 꺼져 있음"
            val sent = sendSms(sms, phone, "지금은 아빠 위치를 확인할 수 없어요.")
            return "위치를 보내지 못했어요" to if (sent) "$why (안내 문자는 보냄)" else why
        }
        val mmsProblem =
            if (report.map == null) "지도를 내려받지 못함"
            else sendMms(sms, phone, report.mmsText, MapRenderer.toJpeg(report.map))
        if (mmsProblem == null) return "위치를 보냈어요" to "지도 MMS"

        return if (sendSms(sms, phone, report.smsText)) "위치를 보냈어요" to "링크 SMS ($mmsProblem)"
        else "위치를 보내지 못했어요" to "$mmsProblem, SMS도 실패"
    }

    /** 성공하면 null, 실패하면 이유. */
    private fun sendMms(sms: SmsManager, phone: String, text: String, jpeg: ByteArray): String? {
        val dir = File(cacheDir, "mms").apply { mkdirs() }
        val id = UUID.randomUUID().toString().replace("-", "")
        val file = File(dir, "$id.pdu")
        try {
            file.writeBytes(MmsPdu.sendRequest(phone, "아빠 위치", text, jpeg, "T$id"))
            val uri = FileProvider.getUriForFile(this, "$packageName.files", file)
            val code = awaitResult(120) { sms.sendMultimediaMessage(this, uri, null, null, it) }
            Log.i(TAG, "mms result=$code")
            return when (code) {
                Activity.RESULT_OK -> null
                null -> "MMS 응답 없음"
                else -> "MMS 실패 코드 $code"
            }
        } catch (e: RuntimeException) { // MMS를 막아 둔 기기에서도 SMS는 시도한다
            Log.e(TAG, "mms failed", e)
            return "MMS 사용 불가"
        } finally {
            file.delete() // 위치가 담긴 파일을 남기지 않는다
        }
    }

    private fun sendSms(sms: SmsManager, phone: String, text: String): Boolean {
        val code = awaitResult(60) { sent ->
            // 길면 나눠 보내되, 결과는 마지막 조각으로 판단한다.
            val parts = sms.divideMessage(text)
            val intents = ArrayList<PendingIntent?>(parts.map { null })
            intents[parts.lastIndex] = sent
            sms.sendMultipartTextMessage(phone, null, parts, intents, null)
        }
        Log.i(TAG, "sms result=$code")
        return code == Activity.RESULT_OK
    }

    /** 전송 결과 방송을 기다린다. 시간이 지나면 null. */
    private fun awaitResult(timeoutSec: Long, send: (PendingIntent) -> Unit): Int? {
        val action = "$packageName.SENT.${UUID.randomUUID()}"
        val done = CountDownLatch(1)
        var code: Int? = null
        val receiver = object : BroadcastReceiver() {
            override fun onReceive(c: Context, i: Intent) {
                code = resultCode
                done.countDown()
            }
        }
        ContextCompat.registerReceiver(
            this, receiver, IntentFilter(action), ContextCompat.RECEIVER_NOT_EXPORTED
        )
        try {
            send(
                PendingIntent.getBroadcast(
                    this, 0, Intent(action).setPackage(packageName),
                    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_ONE_SHOT,
                )
            )
            done.await(timeoutSec, TimeUnit.SECONDS)
        } finally {
            unregisterReceiver(receiver)
        }
        return code
    }

    /** 듀얼심이면 문자를 받은 유심으로 답장한다. */
    private fun smsManager(subId: Int): SmsManager {
        val valid = SubscriptionManager.isValidSubscriptionId(subId)
        if (Build.VERSION.SDK_INT >= 31) {
            val m = getSystemService(SmsManager::class.java)
            return if (valid) m.createForSubscriptionId(subId) else m
        }
        @Suppress("DEPRECATION")
        return if (valid) SmsManager.getSmsManagerForSubscriptionId(subId) else SmsManager.getDefault()
    }

    companion object {
        private const val TAG = "WhereFather"

        fun intent(c: Context, contact: Contact, subId: Int): Intent =
            Intent(c, ReplyService::class.java)
                .putExtra("name", contact.name)
                .putExtra("phone", contact.phone)
                .putExtra("subId", subId)
    }
}
