package com.wherefather.app

import android.annotation.SuppressLint
import android.app.Activity
import android.app.AlertDialog
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.ContactsContract.CommonDataKinds.Phone
import android.provider.Settings
import android.text.InputType
import android.view.Gravity
import android.view.View
import android.widget.Button
import android.widget.EditText
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.Switch
import android.widget.TextView
import android.widget.Toast
import kotlin.concurrent.thread

class MainActivity : Activity() {
    private lateinit var store: Store

    /** 준비 항목: 이름, 충족 여부, 해결 방법 */
    private class Step(val label: String, val ok: Boolean, val fix: () -> Unit)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)
        store = Store(this)

        findViewById<Switch>(R.id.enabled).apply {
            isChecked = store.enabled
            setOnCheckedChangeListener { _, on -> store.enabled = on }
        }
        findViewById<View>(R.id.pick).setOnClickListener {
            try {
                @Suppress("DEPRECATION")
                startActivityForResult(Intent(Intent.ACTION_PICK, Phone.CONTENT_URI), PICK)
            } catch (_: ActivityNotFoundException) {
                toast("연락처 앱이 없습니다. 번호를 직접 입력해 주세요.")
            }
        }
        findViewById<View>(R.id.type).setOnClickListener { typeContact() }
        findViewById<View>(R.id.phrase).setOnClickListener { editPhrase() }
        findViewById<Button>(R.id.preview).apply { setOnClickListener { preview(this) } }
    }

    override fun onResume() {
        super.onResume()
        refresh()
    }

    private fun refresh() {
        val steps = listOf(
            Step("문자·MMS 받기/읽기/보내기 권한", Perms.has(this, Perms.SMS)) { request(Perms.SMS) },
            Step("연락처 권한 (채팅+ 보낸 사람 확인)", Perms.has(this, Perms.CONTACTS)) { request(Perms.CONTACTS) },
            Step("알림 접근 (채팅+/RCS 감지)", Perms.notificationAccess(this)) { explainNotificationAccess() },
            Step("정확한 위치 권한", Perms.has(this, Perms.LOCATION)) { request(Perms.LOCATION) },
            Step("위치 ‘항상 허용’", Perms.has(this, Perms.BACKGROUND)) { explainBackground() },
            Step("알림 권한", Perms.has(this, Perms.NOTIFICATION)) { request(Perms.NOTIFICATION) },
            Step("폰 위치(GPS) 켜짐", Perms.locationOn(this)) {
                startActivity(Intent(Settings.ACTION_LOCATION_SOURCE_SETTINGS))
            },
            Step("배터리 최적화 제외", Perms.batteryUnrestricted(this)) { requestBattery() },
        )
        findViewById<TextView>(R.id.status).text =
            steps.joinToString("\n") { (if (it.ok) "✅ " else "❌ ") + it.label }
        val next = steps.firstOrNull { !it.ok }
        findViewById<Button>(R.id.fix).apply {
            visibility = if (next == null) View.GONE else View.VISIBLE
            text = "설정하기: ${next?.label}"
            setOnClickListener { next?.fix?.invoke() }
        }
        findViewById<Button>(R.id.phrase).text = "“${store.phrase}” 변경"
        findViewById<TextView>(R.id.log).text = store.log.ifEmpty { "아직 기록이 없습니다." }
        showContacts()
    }

    // ---- 권한 ----

    private fun request(perms: Array<String>) = requestPermissions(perms, PERMS)

    override fun onRequestPermissionsResult(code: Int, perms: Array<String>, results: IntArray) {
        super.onRequestPermissionsResult(code, perms, results)
        refresh()
        // 더 이상 시스템 창이 뜨지 않는 상태라면 앱 설정으로 안내한다.
        if (perms.isNotEmpty() && !Perms.has(this, perms) &&
            perms.none { shouldShowRequestPermissionRationale(it) }
        ) {
            AlertDialog.Builder(this)
                .setMessage("앱 정보 화면의 ‘권한’에서 직접 허용해 주세요.\n\n문자 권한이 막혀 있으면 앱 정보 오른쪽 위 ⋮ 메뉴에서 ‘제한된 설정 허용’을 먼저 눌러 주세요.")
                .setPositiveButton("앱 정보 열기") { _, _ -> openAppInfo() }
                .setNegativeButton("닫기", null)
                .show()
        }
    }

    private fun explainBackground() {
        AlertDialog.Builder(this)
            .setTitle("위치 항상 허용")
            .setMessage("앱을 열지 않은 상태에서 문자가 와도 답장하려면 백그라운드 위치 접근이 필요합니다. 위치는 등록한 사람이 호출 문구를 보냈을 때와 미리보기를 누를 때만 확인하며, 지도를 그리기 위해 주변 지도 조각을 OpenStreetMap에서 내려받습니다.\n\n다음 화면에서 ‘항상 허용’을 선택해 주세요.")
            .setPositiveButton("계속") { _, _ -> request(Perms.BACKGROUND) }
            .setNegativeButton("취소", null)
            .show()
    }

    private fun explainNotificationAccess() {
        AlertDialog.Builder(this)
            .setTitle("알림 접근 허용")
            .setMessage("채팅+(RCS) 메시지는 메시지 앱의 알림으로만 확인할 수 있습니다. 기본 메시지 앱의 알림에서 호출 문구와 보낸 사람만 확인하며, 내용을 저장하거나 외부로 보내지 않습니다.\n\n다음 화면에서 ‘$title’을 켜 주세요. 켤 수 없으면 앱 정보 오른쪽 위 ⋮ 메뉴에서 ‘제한된 설정 허용’을 먼저 눌러 주세요.")
            .setPositiveButton("계속") { _, _ -> openNotificationAccess() }
            .setNeutralButton("앱 정보") { _, _ -> openAppInfo() }
            .setNegativeButton("취소", null)
            .show()
    }

    private fun openNotificationAccess() {
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                startActivity(
                    Intent(Settings.ACTION_NOTIFICATION_LISTENER_DETAIL_SETTINGS).putExtra(
                        Settings.EXTRA_NOTIFICATION_LISTENER_COMPONENT_NAME,
                        Perms.listener(this).flattenToString(),
                    )
                )
                return
            } catch (_: ActivityNotFoundException) { // 앱별 화면이 없으면 전체 목록을 연다
            }
        }
        startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
    }

    private fun openAppInfo() =
        startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, packageUri()))

    @SuppressLint("BatteryLife")
    private fun requestBattery() =
        startActivity(Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, packageUri()))

    private fun packageUri() = Uri.fromParts("package", packageName, null)

    // ---- 받을 사람 ----

    private fun showContacts() {
        val box = findViewById<LinearLayout>(R.id.contacts)
        box.removeAllViews()
        if (store.contacts.isEmpty()) {
            box.addView(TextView(this).apply { text = "아직 없습니다. 등록해야 동작합니다." })
        }
        for (c in store.contacts) {
            val row = LinearLayout(this).apply { gravity = Gravity.CENTER_VERTICAL }
            row.addView(
                TextView(this).apply { text = "${c.name}\n${c.phone}"; textSize = 16f },
                LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f),
            )
            row.addView(Button(this).apply {
                text = "삭제"
                contentDescription = "${c.name} 삭제"
                setOnClickListener {
                    store.contacts = store.contacts - c
                    refresh()
                }
            })
            box.addView(row)
        }
    }

    private fun addContact(name: String, phone: String) {
        if (!Matching.isValidPhone(phone)) {
            toast("전화번호를 확인해 주세요.")
            return
        }
        val number = Matching.normalizePhone(phone)
        store.contacts = store.contacts.filter { it.phone != number } +
            Contact(name.trim().ifEmpty { number }, number)
        refresh()
    }

    private fun typeContact() {
        val name = EditText(this).apply { hint = "이름" }
        val phone = EditText(this).apply {
            hint = "전화번호"
            inputType = InputType.TYPE_CLASS_PHONE
        }
        AlertDialog.Builder(this)
            .setTitle("위치를 받을 사람")
            .setView(padded(name, phone))
            .setPositiveButton("추가") { _, _ -> addContact(name.text.toString(), phone.text.toString()) }
            .setNegativeButton("취소", null)
            .show()
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        @Suppress("DEPRECATION")
        super.onActivityResult(requestCode, resultCode, data)
        val uri = data?.data
        if (requestCode != PICK || resultCode != RESULT_OK || uri == null) return
        contentResolver.query(uri, arrayOf(Phone.DISPLAY_NAME, Phone.NUMBER), null, null, null)?.use {
            if (it.moveToFirst()) addContact(it.getString(0).orEmpty(), it.getString(1).orEmpty())
        }
    }

    // ---- 문구, 미리보기 ----

    private fun editPhrase() {
        val input = EditText(this).apply { setText(store.phrase) }
        AlertDialog.Builder(this)
            .setTitle("호출 문구")
            .setView(padded(input))
            .setPositiveButton("저장") { _, _ ->
                val s = input.text.toString().trim()
                // 너무 짧으면 일상 대화에서도 위치가 나간다.
                if (Matching.normalizeText(s).length < 2) toast("두 글자 이상 입력해 주세요.")
                else store.phrase = s
                refresh()
            }
            .setNegativeButton("취소", null)
            .show()
    }

    private fun preview(button: Button) {
        if (!Perms.hasAnyLocation(this)) {
            toast("먼저 위치 권한을 허용해 주세요.")
            return
        }
        val label = button.text
        button.isEnabled = false
        button.text = "위치 확인 중… (최대 1분)"
        thread {
            val report = try { Report.create(applicationContext) } catch (_: Exception) { null }
            runOnUiThread {
                if (isDestroyed || isFinishing) return@runOnUiThread
                button.isEnabled = true
                button.text = label
                if (report == null) toast("위치를 확인하지 못했습니다.") else showReport(report)
            }
        }
    }

    private fun showReport(report: Report) {
        val note = if (report.map == null) "\n\n(지도를 내려받지 못해 링크 SMS로 보내집니다)" else ""
        AlertDialog.Builder(this)
            .setMessage(report.mmsText + note)
            .setView(ImageView(this).apply {
                adjustViewBounds = true
                setImageBitmap(report.map)
            })
            .setPositiveButton("닫기", null)
            .show()
    }

    private fun padded(vararg views: View) = LinearLayout(this).apply {
        orientation = LinearLayout.VERTICAL
        val p = (20 * resources.displayMetrics.density).toInt()
        setPadding(p, p / 2, p, 0)
        views.forEach { addView(it) }
    }

    private fun toast(s: String) = Toast.makeText(this, s, Toast.LENGTH_LONG).show()

    private companion object {
        const val PICK = 1
        const val PERMS = 2
    }
}
