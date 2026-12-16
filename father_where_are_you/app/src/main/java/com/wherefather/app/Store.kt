package com.wherefather.app

import android.content.Context
import androidx.core.content.edit
import org.json.JSONArray
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

data class Contact(val name: String, val phone: String)

/** 설정과 최근 기록. 모두 이 폰 안에만 저장된다. */
class Store(context: Context) {
    private val prefs = context.getSharedPreferences("settings", Context.MODE_PRIVATE)

    var enabled: Boolean
        get() = prefs.getBoolean("enabled", true)
        set(v) = prefs.edit { putBoolean("enabled", v) }

    var phrase: String
        get() = prefs.getString("phrase", null) ?: DEFAULT_PHRASE
        set(v) = prefs.edit { putString("phrase", v) }

    var contacts: List<Contact>
        get() {
            val a = JSONArray(prefs.getString("contacts", "[]"))
            return List(a.length()) {
                val o = a.getJSONObject(it)
                Contact(o.getString("name"), o.getString("phone"))
            }
        }
        set(v) = prefs.edit {
            val a = JSONArray()
            v.forEach { a.put(JSONObject().put("name", it.name).put("phone", it.phone)) }
            putString("contacts", a.toString())
        }

    val log: String get() = prefs.getString("log", "").orEmpty()

    fun addLog(line: String) = synchronized(LOCK) {
        val time = SimpleDateFormat("M/d HH:mm:ss", Locale.KOREA).format(Date())
        val lines = listOf("$time  $line") + log.lines().filter(String::isNotEmpty)
        prefs.edit { putString("log", lines.take(20).joinToString("\n")) }
    }

    /**
     * 연속 문자로 MMS 요금이 쌓이지 않도록 사람마다 1분에 한 번만 허용한다.
     * 메시지가 온 시각으로 비교하므로, 이미 답장한 메시지가 나중에 다시 잡혀도 거절된다.
     */
    fun tryAcquire(phone: String, receivedAt: Long): Boolean {
        synchronized(LOCK) {
            val key = "last_$phone"
            val now = System.currentTimeMillis()
            val last = prefs.getLong(key, 0)
            // last가 미래면 폰 시계가 바뀐 것이므로 무시한다.
            if (last <= now && receivedAt < last + COOLDOWN_MS) return false
            prefs.edit { putLong(key, now) }
            return true
        }
    }

    companion object {
        const val DEFAULT_PHRASE = "아빠어디야"
        private const val COOLDOWN_MS = 60_000L
        private val LOCK = Any()
    }
}
