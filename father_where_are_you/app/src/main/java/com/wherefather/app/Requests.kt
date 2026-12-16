package com.wherefather.app

import android.content.Context
import android.telephony.SubscriptionManager
import android.util.Log

/** SMS·MMS·메시지 앱 알림(RCS) 중 어디로 왔든 위치 요청은 모두 여기서 처리한다. */
object Requests {
    /**
     * @param receivedAt 메시지가 온 시각. 같은 메시지가 여러 경로로 잡혀도 한 번만 답장하는 기준이다.
     * @param logRepeat 1분 안에 다시 온 요청을 기록에 남길지
     * @return 등록한 사람이 보낸 호출 문구였으면 true
     */
    fun handle(
        context: Context,
        body: String,
        receivedAt: Long,
        subId: Int = SubscriptionManager.INVALID_SUBSCRIPTION_ID,
        logRepeat: Boolean = false,
        isSender: (Contact) -> Boolean,
    ): Boolean {
        val store = Store(context)
        if (!store.enabled || !Matching.containsPhrase(body, store.phrase)) return false
        val contact = store.contacts.firstOrNull(isSender) ?: return false

        if (!store.tryAcquire(contact.phone, receivedAt)) {
            if (logRepeat) store.addLog("${contact.name}: 1분 안에 다시 요청해서 건너뜀")
            return true
        }
        if (!Perms.hasAnyLocation(context) || !Perms.has(context, Perms.BACKGROUND)) {
            fail(context, store, contact, "위치 권한이 ‘항상 허용’이 아닙니다")
            return true
        }
        try {
            context.startForegroundService(ReplyService.intent(context, contact, subId))
        } catch (e: RuntimeException) { // 백그라운드 시작 제한
            Log.e("WhereFather", "service start refused", e)
            fail(context, store, contact, "백그라운드 실행이 제한되었습니다")
        }
        return true
    }

    private fun fail(context: Context, store: Store, contact: Contact, why: String) {
        store.addLog("${contact.name}: 실패 - $why")
        Notifications.result(context, "${contact.name}님에게 위치를 보내지 못했어요", why)
    }
}
