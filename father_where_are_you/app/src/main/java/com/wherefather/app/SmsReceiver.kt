package com.wherefather.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.provider.Telephony
import android.telephony.SubscriptionManager
import android.util.Log

class SmsReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Telephony.Sms.Intents.SMS_RECEIVED_ACTION) return
        val store = Store(context)
        if (!store.enabled) return

        val parts = Telephony.Sms.Intents.getMessagesFromIntent(intent)?.filterNotNull().orEmpty()
        val sender = parts.firstOrNull()?.originatingAddress ?: return
        val contact = store.contacts.firstOrNull { Matching.samePhone(it.phone, sender) } ?: return
        val body = parts.joinToString("") { it.messageBody.orEmpty() }
        if (!Matching.containsPhrase(body, store.phrase)) return

        if (!Perms.hasAnyLocation(context) || !Perms.has(context, Perms.BACKGROUND)) {
            fail(context, store, contact, "위치 권한이 ‘항상 허용’이 아닙니다")
            return
        }
        if (!store.tryAcquire(contact.phone)) {
            store.addLog("${contact.name}: 1분 안에 다시 요청해서 건너뜀")
            return
        }

        val subId = intent.getIntExtra(
            SubscriptionManager.EXTRA_SUBSCRIPTION_INDEX,
            SubscriptionManager.INVALID_SUBSCRIPTION_ID,
        )
        try {
            context.startForegroundService(ReplyService.intent(context, contact, subId))
        } catch (e: RuntimeException) { // 백그라운드 시작 제한
            Log.e("WhereFather", "service start refused", e)
            fail(context, store, contact, "백그라운드 실행이 제한되었습니다")
        }
    }

    private fun fail(context: Context, store: Store, contact: Contact, why: String) {
        store.addLog("${contact.name}: 실패 - $why")
        Notifications.result(context, "${contact.name}님에게 위치를 보내지 못했어요", why)
    }
}
