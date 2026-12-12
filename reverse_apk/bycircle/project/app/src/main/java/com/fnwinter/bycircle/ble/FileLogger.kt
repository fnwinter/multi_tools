package com.fnwinter.bycircle.ble

import android.content.Context
import android.os.Build
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.concurrent.Executors

/**
 * Appends log lines to one file per day so a test ride can be analysed later, away from
 * the computer. Files live in the app's external files dir:
 *
 *     /sdcard/Android/data/com.fnwinter.bycircle/files/logs/bycircle-YYYYMMDD.log
 *
 * Writes happen on a single background thread so BLE callbacks and the UI never block.
 */
class FileLogger(context: Context) {

    val dir: File = File(context.getExternalFilesDir(null) ?: context.filesDir, "logs")

    private val io = Executors.newSingleThreadExecutor()
    private val dayFormat = SimpleDateFormat("yyyyMMdd", Locale.US)
    private val timeFormat = SimpleDateFormat("HH:mm:ss.SSS", Locale.US)

    init {
        write(
            "==== session start · ${Build.MANUFACTURER} ${Build.MODEL} · " +
                "Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT}) ===="
        )
    }

    fun write(line: String) {
        val now = Date()
        io.execute {
            runCatching {
                dir.mkdirs()
                pruneOldFiles()
                File(dir, "bycircle-${dayFormat.format(now)}.log")
                    .appendText("${timeFormat.format(now)} $line\n")
            }
        }
    }

    /** Keeps the newest [KEEP_FILES] daily files. */
    private fun pruneOldFiles() {
        val files = dir.listFiles { f -> f.name.endsWith(".log") } ?: return
        files.sortedByDescending { it.name }.drop(KEEP_FILES).forEach { it.delete() }
    }

    private companion object {
        const val KEEP_FILES = 14
    }
}
