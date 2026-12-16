package com.wherefather.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.provider.Telephony
import android.telephony.SubscriptionManager

class SmsReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action != Telephony.Sms.Intents.SMS_RECEIVED_ACTION) return
        val parts = Telephony.Sms.Intents.getMessagesFromIntent(intent)?.filterNotNull().orEmpty()
        val sender = parts.firstOrNull()?.originatingAddress ?: return
        Requests.handle(
            context,
            body = parts.joinToString("") { it.messageBody.orEmpty() },
            receivedAt = System.currentTimeMillis(),
            subId = intent.getIntExtra(
                SubscriptionManager.EXTRA_SUBSCRIPTION_INDEX,
                SubscriptionManager.INVALID_SUBSCRIPTION_ID,
            ),
            logRepeat = true,
        ) { Matching.samePhone(it.phone, sender) }
    }
}
