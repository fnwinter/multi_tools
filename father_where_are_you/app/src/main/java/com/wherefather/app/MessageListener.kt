package com.wherefather.app

import android.app.Notification
import android.net.Uri
import android.provider.ContactsContract
import android.provider.ContactsContract.CommonDataKinds.Phone
import android.provider.Telephony
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log
import androidx.core.app.NotificationCompat

/**
 * RCS(채팅+)는 다른 앱이 받을 수 있는 공개 API가 없어서 기본 메시지 앱이 띄우는 알림을 읽는다.
 * 기본 메시지 앱이 아닌 앱의 알림은 내용을 보지 않는다.
 */
class MessageListener : NotificationListenerService() {
    private class Message(val name: String?, val uri: String?, val text: String, val time: Long)

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        if (sbn.packageName != Telephony.Sms.getDefaultSmsPackage(this)) return
        val n = sbn.notification
        if (n.flags and Notification.FLAG_GROUP_SUMMARY != 0) return
        try {
            // 알림이 갱신될 때 지난 메시지도 다시 실려 오므로 오래된 것은 버린다.
            val oldest = System.currentTimeMillis() - MAX_AGE_MS
            for (m in messages(sbn, n)) {
                if (m.time < oldest) continue
                Requests.handle(this, m.text, m.time) { isSender(it, m) }
            }
        } catch (e: RuntimeException) {
            Log.e("WhereFather", "notification check failed", e)
        }
    }

    private fun messages(sbn: StatusBarNotification, n: Notification): List<Message> {
        val style = NotificationCompat.MessagingStyle.extractMessagingStyleFromNotification(n)
        if (style != null && style.messages.isNotEmpty()) {
            return style.messages.mapNotNull { m ->
                val p = m.person ?: return@mapNotNull null // 이 폰에서 보낸 메시지
                Message(p.name?.toString(), p.uri, m.text?.toString().orEmpty(), m.timestamp)
            }
        }
        val text = n.extras.getCharSequence(Notification.EXTRA_BIG_TEXT)
            ?: n.extras.getCharSequence(Notification.EXTRA_TEXT) ?: return emptyList()
        val title = n.extras.getCharSequence(Notification.EXTRA_TITLE)?.toString()
        return listOf(Message(title, null, text.toString(), if (n.`when` > 0) n.`when` else sbn.postTime))
    }

    /** 알림에는 번호 대신 이름만 있을 수 있어, 그때는 폰 연락처에서 번호를 찾아 비교한다. */
    private fun isSender(contact: Contact, m: Message): Boolean {
        val uri = m.uri?.let(Uri::parse)
        if (uri?.scheme == "tel") return Matching.samePhone(contact.phone, uri.schemeSpecificPart)
        val name = Matching.stripInvisible(m.name.orEmpty())
        if (Matching.looksLikePhone(name)) return Matching.samePhone(contact.phone, name)
        if (name.isEmpty() || !Perms.has(this, Perms.CONTACTS)) return false

        val lookupId = uri?.takeIf { it.authority == ContactsContract.AUTHORITY }?.let(::contactId)
        val owners =
            if (lookupId != null) phones("${Phone.CONTACT_ID} = ?", lookupId.toString())
            else phones("${Phone.DISPLAY_NAME} = ?", name)
        // 동명이인이 있으면 누구인지 알 수 없으므로 보내지 않는다.
        return Matching.allOwn(owners, contact.phone)
    }

    private fun contactId(uri: Uri): Long? = try {
        contentResolver.query(uri, arrayOf(ContactsContract.Contacts._ID), null, null, null)
            ?.use { if (it.moveToFirst()) it.getLong(0) else null }
    } catch (_: RuntimeException) { // 연락처 항목이 아닌 URI
        null
    }

    /** 연락처별 전화번호 목록. */
    private fun phones(where: String, arg: String): Collection<List<String>> {
        val rows = mutableListOf<Pair<Long, String>>()
        contentResolver.query(
            Phone.CONTENT_URI, arrayOf(Phone.CONTACT_ID, Phone.NUMBER), where, arrayOf(arg), null
        )?.use { while (it.moveToNext()) rows += it.getLong(0) to it.getString(1).orEmpty() }
        return rows.groupBy({ it.first }, { it.second }).values
    }

    private companion object {
        const val MAX_AGE_MS = 600_000L
    }
}
