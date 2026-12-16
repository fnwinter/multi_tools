package com.wherefather.app

import android.app.job.JobInfo
import android.app.job.JobParameters
import android.app.job.JobScheduler
import android.app.job.JobService
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.PersistableBundle
import android.provider.Telephony
import android.telephony.SubscriptionManager
import android.util.Log
import java.util.concurrent.ConcurrentHashMap
import kotlin.concurrent.thread

/**
 * MMS 수신 신호에는 본문이 없다. 본문은 기본 메시지 앱이 내려받아 메시지함에 저장하므로
 * 잠시 동안 메시지함을 확인하는 작업을 예약한다.
 */
class MmsReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Telephony.Sms.Intents.WAP_PUSH_RECEIVED_ACTION) return
        val store = Store(context)
        if (!store.enabled || store.contacts.isEmpty() || !Perms.has(context, Perms.SMS)) return

        val now = System.currentTimeMillis()
        val extras = PersistableBundle().apply {
            putLong(MmsJob.SINCE, now)
            putInt(
                MmsJob.SUB_ID,
                intent.getIntExtra(
                    SubscriptionManager.EXTRA_SUBSCRIPTION_INDEX,
                    SubscriptionManager.INVALID_SUBSCRIPTION_ID,
                ),
            )
        }
        // 잇달아 온 MMS가 앞선 확인 작업을 취소하지 않도록 번호를 다르게 한다.
        fun job() = JobInfo.Builder(
            (now and 0x3FFFFFFF).toInt(), ComponentName(context, MmsJob::class.java)
        ).setExtras(extras)

        val scheduler = context.getSystemService(JobScheduler::class.java)
        val started = Build.VERSION.SDK_INT >= 31 &&
            scheduler.schedule(job().setExpedited(true).build()) == JobScheduler.RESULT_SUCCESS
        if (!started) scheduler.schedule(job().setOverrideDeadline(0).build())
    }
}

class MmsJob : JobService() {
    private val running = ConcurrentHashMap<Int, Thread>()

    override fun onStartJob(params: JobParameters): Boolean {
        val since = params.extras.getLong(SINCE)
        val subId = params.extras.getInt(SUB_ID, SubscriptionManager.INVALID_SUBSCRIPTION_ID)
        running[params.jobId] = thread(start = false) {
            try {
                val end = System.nanoTime() + WAIT_MS * 1_000_000
                while (!check(since, subId) && System.nanoTime() < end) Thread.sleep(POLL_MS)
            } catch (_: InterruptedException) {
                return@thread // 시스템이 작업을 중단함
            } catch (e: RuntimeException) {
                Log.e("WhereFather", "mms check failed", e)
            }
            running.remove(params.jobId)
            jobFinished(params, false)
        }.also { it.start() }
        return true
    }

    override fun onStopJob(params: JobParameters): Boolean {
        running.remove(params.jobId)?.interrupt()
        return true
    }

    /** 최근 받은 MMS 중 위치 요청이 있으면 처리하고 true. */
    private fun check(since: Long, subId: Int): Boolean {
        val recent = mutableListOf<Pair<Long, Long>>() // 번호, 받은 시각(ms)
        contentResolver.query(
            Telephony.Mms.Inbox.CONTENT_URI,
            arrayOf(Telephony.Mms._ID, Telephony.Mms.DATE),
            "${Telephony.Mms.DATE} >= ? AND ${Telephony.Mms.MESSAGE_TYPE} = $RETRIEVE_CONF",
            arrayOf(((since - SKEW_MS) / 1000).toString()),
            "${Telephony.Mms.DATE} DESC",
        )?.use { while (it.moveToNext()) recent += it.getLong(0) to it.getLong(1) * 1000 }

        // 이미 답장한 MMS는 받은 시각 때문에 tryAcquire에서 걸러진다.
        return recent.any { (id, date) ->
            Requests.handle(this, text(id), date, subId) { contact ->
                sender(id)?.let { Matching.samePhone(contact.phone, it) } == true
            }
        }
    }

    private fun text(id: Long): String = strings(
        Uri.parse("content://mms/part"), "text", "mid = ? AND ct = 'text/plain'", arrayOf(id.toString())
    ).joinToString("\n")

    private fun sender(id: Long): String? =
        strings(Uri.parse("content://mms/$id/addr"), "address", "type = $ADDR_FROM", null).firstOrNull()

    private fun strings(uri: Uri, column: String, where: String, args: Array<String>?): List<String> =
        contentResolver.query(uri, arrayOf(column), where, args, null)?.use {
            buildList { while (it.moveToNext()) it.getString(0)?.let(::add) }
        }.orEmpty()

    companion object {
        const val SINCE = "since"
        const val SUB_ID = "subId"
        private const val WAIT_MS = 120_000L
        private const val POLL_MS = 3_000L
        private const val SKEW_MS = 600_000L // 메시지 앱에 따라 보낸 시각을 저장하기도 한다
        private const val RETRIEVE_CONF = 132 // 본문까지 내려받은 MMS
        private const val ADDR_FROM = 137
    }
}
