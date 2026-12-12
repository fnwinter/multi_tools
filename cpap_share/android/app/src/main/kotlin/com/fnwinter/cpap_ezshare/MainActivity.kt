package com.fnwinter.cpap_ezshare

import android.Manifest
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var pendingPermissionResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger

        MethodChannel(messenger, "cpap_ezshare/network")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "bindWifi" -> result.success(bindToWifi())
                    "unbind" -> {
                        connectivity().bindProcessToNetwork(null)
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(messenger, "cpap_ezshare/storage")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "hasAccess" -> result.success(hasStorageAccess())
                    "requestAccess" -> requestStorageAccess(result)
                    "externalRoot" ->
                        @Suppress("DEPRECATION")
                        result.success(Environment.getExternalStorageDirectory().absolutePath)
                    else -> result.notImplemented()
                }
            }
    }

    private fun connectivity() =
        getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager

    /**
     * EzShare WiFi 는 인터넷이 없어서 Android 가 기본 경로를 모바일 데이터로 잡는다.
     * 앱 프로세스의 소켓을 WiFi 네트워크로 고정해 ezshare.card 에 접근할 수 있게 한다.
     */
    @Suppress("DEPRECATION")
    private fun bindToWifi(): Boolean {
        val cm = connectivity()
        val wifi = cm.allNetworks.firstOrNull { n ->
            cm.getNetworkCapabilities(n)?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
        }
        if (wifi == null) {
            cm.bindProcessToNetwork(null)
            return false
        }
        return cm.bindProcessToNetwork(wifi)
    }

    /** /sdcard/cpap 에 쓰기 위한 권한. Android 11+ 는 "모든 파일 접근" 권한이 필요하다. */
    private fun hasStorageAccess(): Boolean =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            Environment.isExternalStorageManager()
        } else {
            checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) ==
                PackageManager.PERMISSION_GRANTED
        }

    private fun requestStorageAccess(result: MethodChannel.Result) {
        if (hasStorageAccess()) {
            result.success(true)
            return
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            try {
                startActivity(
                    Intent(
                        Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                        Uri.parse("package:$packageName")
                    )
                )
            } catch (e: Exception) {
                startActivity(Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION))
            }
            // 사용자가 설정 화면에서 돌아온 뒤 Dart 쪽에서 다시 확인한다.
            result.success(false)
        } else {
            pendingPermissionResult?.success(false)
            pendingPermissionResult = result
            requestPermissions(
                arrayOf(
                    Manifest.permission.WRITE_EXTERNAL_STORAGE,
                    Manifest.permission.READ_EXTERNAL_STORAGE
                ),
                STORAGE_REQUEST
            )
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == STORAGE_REQUEST) {
            pendingPermissionResult?.success(hasStorageAccess())
            pendingPermissionResult = null
        }
    }

    companion object {
        private const val STORAGE_REQUEST = 4711
    }
}
