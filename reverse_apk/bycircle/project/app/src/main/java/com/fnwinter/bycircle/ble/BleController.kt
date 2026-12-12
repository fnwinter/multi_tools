package com.fnwinter.bycircle.ble

import android.Manifest
import android.annotation.SuppressLint
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothGattCharacteristic
import android.bluetooth.BluetoothGattDescriptor
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.bluetooth.le.ScanCallback
import android.bluetooth.le.ScanResult
import android.bluetooth.le.ScanSettings
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.util.Log
import androidx.annotation.RequiresPermission
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateListOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.core.content.ContextCompat

/** A device discovered during scanning. */
data class ScannedDevice(
    val address: String,
    val name: String?,
    val rssi: Int,
    val hasNusService: Boolean,
)

enum class ConnectionState { DISCONNECTED, CONNECTING, CONNECTED, READY }

/**
 * Drives BLE scanning, connection and command writing for LTWOO eStep devices.
 *
 * State is exposed through Compose snapshot state so the UI recomposes automatically.
 * BLE callbacks arrive on binder threads, so every state mutation is posted to the main
 * thread.
 */
class BleController(context: Context) {

    private val appContext = context.applicationContext
    private val main = Handler(Looper.getMainLooper())

    private val bluetoothManager =
        appContext.getSystemService(Context.BLUETOOTH_SERVICE) as BluetoothManager?
    private val adapter: BluetoothAdapter? = bluetoothManager?.adapter

    // ---- Observable state -------------------------------------------------

    val scanResults = mutableStateListOf<ScannedDevice>()
    var isScanning by mutableStateOf(false)
        private set
    var connectionState by mutableStateOf(ConnectionState.DISCONNECTED)
        private set
    var connectedDevice by mutableStateOf<ScannedDevice?>(null)
        private set
    val log = mutableStateListOf<String>()

    /** Number of rear gears reported by the device (GT), null until known. */
    var gearCount by mutableStateOf<Int?>(null)
        private set
    /** Gear as shown in the official app: device gear count minus the hardware index. */
    var currentGear by mutableStateOf<Int?>(null)
        private set
    /** Cable pull of the current gear in mm, and its fine-tune offset. */
    var wireMm by mutableStateOf<Float?>(null)
        private set
    var fineTuneMm by mutableStateOf<Float?>(null)
        private set
    var firmwareVersion by mutableStateOf<String?>(null)
        private set

    val isBluetoothReady: Boolean
        get() = adapter?.isEnabled == true

    // ---- Internals --------------------------------------------------------

    private var gatt: BluetoothGatt? = null
    private var rxChar: BluetoothGattCharacteristic? = null

    // Android allows one outstanding GATT write; frames wait here (main thread only).
    private val writeQueue = ArrayDeque<Pair<ByteArray, String>>()
    private var writeInFlight = false
    private var lastHardwareGear: Int? = null
    private val writeTimeout = Runnable {
        writeInFlight = false
        pumpWrites()
    }

    private val scanTimeout = Runnable { stopScan() }

    // Addresses already logged this scan, so the file log shows every advertiser once.
    private val seenThisScan = mutableSetOf<String>()

    private fun post(block: () -> Unit) = main.post(block)

    private val fileLogger = FileLogger(appContext)

    /** Folder holding the daily log files, for display in the UI. */
    val logDir: String get() = fileLogger.dir.absolutePath

    private fun logLine(line: String) = post {
        Log.i(TAG, line)
        fileLogger.write(line)
        log.add(0, line)
        if (log.size > 100) log.removeAt(log.size - 1)
    }

    private fun hasPermission(permission: String): Boolean =
        ContextCompat.checkSelfPermission(appContext, permission) ==
            PackageManager.PERMISSION_GRANTED

    /** Permissions that must be granted for the current API level. */
    fun requiredPermissions(): Array<String> =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            arrayOf(
                Manifest.permission.BLUETOOTH_SCAN,
                Manifest.permission.BLUETOOTH_CONNECT,
            )
        } else {
            arrayOf(Manifest.permission.ACCESS_FINE_LOCATION)
        }

    fun hasAllPermissions(): Boolean = requiredPermissions().all { hasPermission(it) }

    // ---- Scanning ---------------------------------------------------------

    @SuppressLint("MissingPermission")
    fun startScan() {
        val scanner = adapter?.bluetoothLeScanner
        if (scanner == null) {
            logLine("Bluetooth unavailable or disabled.")
            return
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            !hasPermission(Manifest.permission.BLUETOOTH_SCAN)
        ) {
            logLine("BLUETOOTH_SCAN permission not granted.")
            return
        }
        if (isScanning) return

        scanResults.clear()
        synchronized(seenThisScan) { seenThisScan.clear() }
        isScanning = true
        logLine("Scanning for devices...")

        val settings = ScanSettings.Builder()
            .setScanMode(ScanSettings.SCAN_MODE_LOW_LATENCY)
            .build()
        // Name prefix filtering happens in the callback; ScanFilter only supports exact names.
        scanner.startScan(null, settings, scanCallback)
        main.removeCallbacks(scanTimeout)
        main.postDelayed(scanTimeout, SCAN_DURATION_MS)
    }

    @SuppressLint("MissingPermission")
    fun stopScan() {
        if (!isScanning) return
        main.removeCallbacks(scanTimeout)
        isScanning = false
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
            hasPermission(Manifest.permission.BLUETOOTH_SCAN)
        ) {
            adapter?.bluetoothLeScanner?.stopScan(scanCallback)
        }
        logLine("Scan stopped. ${scanResults.size} device(s) found.")
    }

    private val scanCallback = object : ScanCallback() {
        override fun onScanResult(callbackType: Int, result: ScanResult) {
            val device = result.device ?: return
            val hasNus = result.scanRecord?.serviceUuids
                ?.any { it.uuid == LtwooProtocol.NUS_SERVICE } == true
            val name = runCatching { device.name }.getOrNull()
                ?: result.scanRecord?.deviceName
            if (synchronized(seenThisScan) { seenThisScan.add(device.address) }) {
                logLine("Seen ${device.address} \"${name ?: "-"}\" ${result.rssi} dBm nus=$hasNus")
            }
            // Only surface LTWOO devices, which advertise with the LTOED name prefix.
            if (name == null || !name.startsWith(DEVICE_NAME_PREFIX, ignoreCase = true)) return

            val entry = ScannedDevice(device.address, name, result.rssi, hasNus)
            post {
                val idx = scanResults.indexOfFirst { it.address == entry.address }
                if (idx >= 0) scanResults[idx] = entry else scanResults.add(entry)
                scanResults.sortWith(
                    compareByDescending<ScannedDevice> { it.hasNusService }
                        .thenByDescending { it.rssi }
                )
                // Auto-connect to the first match; connect() stops the scan, so later
                // results queued before the stop are ignored by the isScanning check.
                if (isScanning && connectionState == ConnectionState.DISCONNECTED) {
                    logLine("Found ${entry.name}, connecting automatically.")
                    connect(entry)
                }
            }
        }

        override fun onScanFailed(errorCode: Int) {
            post { isScanning = false }
            logLine("Scan failed (code $errorCode).")
        }
    }

    // ---- Connecting -------------------------------------------------------

    @SuppressLint("MissingPermission")
    fun connect(target: ScannedDevice) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            !hasPermission(Manifest.permission.BLUETOOTH_CONNECT)
        ) {
            logLine("BLUETOOTH_CONNECT permission not granted.")
            return
        }
        stopScan()
        disconnect()

        val device: BluetoothDevice = adapter?.getRemoteDevice(target.address) ?: run {
            logLine("Device ${target.address} unavailable.")
            return
        }
        post {
            connectionState = ConnectionState.CONNECTING
            connectedDevice = target
        }
        logLine("Connecting to ${target.name ?: target.address}...")
        gatt = device.connectGatt(appContext, false, gattCallback, BluetoothDevice.TRANSPORT_LE)
    }

    @SuppressLint("MissingPermission")
    fun disconnect() {
        gatt?.let {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
                hasPermission(Manifest.permission.BLUETOOTH_CONNECT)
            ) {
                it.disconnect()
                it.close()
            }
        }
        gatt = null
        rxChar = null
        post {
            connectionState = ConnectionState.DISCONNECTED
            connectedDevice = null
            resetDeviceState()
        }
    }

    private val gattCallback = object : BluetoothGattCallback() {
        @SuppressLint("MissingPermission")
        override fun onConnectionStateChange(g: BluetoothGatt, status: Int, newState: Int) {
            when (newState) {
                BluetoothProfile.STATE_CONNECTED -> {
                    logLine("Connected. Discovering services...")
                    post { connectionState = ConnectionState.CONNECTED }
                    if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
                        hasPermission(Manifest.permission.BLUETOOTH_CONNECT)
                    ) {
                        g.discoverServices()
                    }
                }
                BluetoothProfile.STATE_DISCONNECTED -> {
                    logLine("Disconnected (status $status).")
                    g.close()
                    if (gatt === g) gatt = null
                    rxChar = null
                    post {
                        connectionState = ConnectionState.DISCONNECTED
                        connectedDevice = null
                        resetDeviceState()
                    }
                }
            }
        }

        @SuppressLint("MissingPermission")
        override fun onServicesDiscovered(g: BluetoothGatt, status: Int) {
            if (status != BluetoothGatt.GATT_SUCCESS) {
                logLine("Service discovery failed (status $status).")
                return
            }
            // Same order as the official app: Nordic UART first, then OM6626 UART.
            val nus = g.getService(LtwooProtocol.NUS_SERVICE)
            val om = g.getService(LtwooProtocol.OM6626_SERVICE)
            val txChar = when {
                nus != null -> {
                    rxChar = nus.getCharacteristic(LtwooProtocol.NUS_RX_CHAR)
                    nus.getCharacteristic(LtwooProtocol.NUS_TX_CHAR)
                }
                om != null -> {
                    logLine("Using OM6626 UART service.")
                    rxChar = om.getCharacteristic(LtwooProtocol.OM6626_RX_CHAR)
                    om.getCharacteristic(LtwooProtocol.OM6626_TX_CHAR)
                }
                else -> {
                    logLine("No UART service (NUS / OM6626) found on this device.")
                    return
                }
            }
            logLine("RX props=0x%02X, TX props=0x%02X".format(rxChar?.properties ?: 0, txChar?.properties ?: 0))
            if (rxChar == null || txChar == null) {
                logLine("NUS characteristics missing.")
                return
            }
            enableNotifications(g, txChar)
        }

        @SuppressLint("MissingPermission")
        private fun enableNotifications(
            g: BluetoothGatt,
            txChar: BluetoothGattCharacteristic,
        ) {
            g.setCharacteristicNotification(txChar, true)
            val cccd = txChar.getDescriptor(LtwooProtocol.CCCD)
            if (cccd == null) {
                logLine("Notify ready (no CCCD).")
                post { onReady() }
                return
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                g.writeDescriptor(cccd, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE)
            } else {
                @Suppress("DEPRECATION")
                cccd.value = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                @Suppress("DEPRECATION")
                g.writeDescriptor(cccd)
            }
        }

        override fun onDescriptorWrite(
            g: BluetoothGatt,
            descriptor: BluetoothGattDescriptor,
            status: Int,
        ) {
            if (descriptor.uuid == LtwooProtocol.CCCD) {
                logLine("Ready. Notifications enabled.")
                post { onReady() }
            }
        }

        override fun onCharacteristicWrite(
            g: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic,
            status: Int,
        ) {
            if (status != BluetoothGatt.GATT_SUCCESS) {
                logLine("Write failed (status $status).")
            }
            post {
                main.removeCallbacks(writeTimeout)
                writeInFlight = false
                pumpWrites()
            }
        }

        // API 33+
        override fun onCharacteristicChanged(
            g: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic,
            value: ByteArray,
        ) {
            handleNotification(value)
        }

        // API < 33
        @Deprecated("Deprecated in Java")
        @Suppress("DEPRECATION")
        override fun onCharacteristicChanged(
            g: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic,
        ) {
            handleNotification(characteristic.value ?: ByteArray(0))
        }
    }

    private fun handleNotification(value: ByteArray) {
        logLine("<- ${LtwooProtocol.bytesToHex(value)}")
        if (value.isNotEmpty() && value.all { it.toInt() == 0 }) {
            logLine("Device answered with an all-zero frame: command not accepted.")
        }
        val reply = LtwooProtocol.parseReply(value) ?: return
        post {
            when (reply) {
                is LtwooProtocol.Reply.Version -> {
                    firmwareVersion = reply.version
                    logLine("Firmware ${reply.version}")
                    main.removeCallbacks(sendGearCount)
                    main.postDelayed(sendGearCount, STARTUP_GEAR_COUNT_DELAY_MS)
                }
                is LtwooProtocol.Reply.GearCount -> {
                    gearCount = reply.count
                    lastHardwareGear?.let { currentGear = reply.count - it }
                    logLine("Gear count: ${reply.count}")
                    awaitingInitialState = true
                    refreshState()
                }
                is LtwooProtocol.Reply.Battery -> {
                    logLine("Battery ${reply.percent}%")
                    enqueue(LtwooProtocol.shiftCountFrame(xor), "Shift count")
                    main.removeCallbacks(sendKc)
                    main.postDelayed(sendKc, STARTUP_KC_DELAY_MS)
                }
                is LtwooProtocol.Reply.GearState -> {
                    if (awaitingInitialState) {
                        awaitingInitialState = false
                        enqueue(LtwooProtocol.batteryFrame(xor), "Battery")
                    }
                    if (!reply.ok) {
                        logLine("Shift rejected by device (limit reached?).")
                        return@post
                    }
                    lastHardwareGear = reply.hardwareGear
                    currentGear = gearCount?.let { it - reply.hardwareGear }
                    wireMm = reply.wireMm
                    fineTuneMm = reply.fineTuneMm
                    logLine("Gear ${currentGear ?: "?"} · wire ${"%.2f".format(reply.wireMm)} mm")
                }
                is LtwooProtocol.Reply.FineTune -> {
                    if (!reply.ok) {
                        logLine("Fine-tune rejected by device (limit reached?).")
                        return@post
                    }
                    wireMm = reply.wireMm
                    logLine("Gear ${currentGear ?: "?"} wire now ${"%.2f".format(reply.wireMm)} mm")
                    // Refresh the fine-tune offset shown for this gear.
                    refreshState()
                }
            }
        }
    }

    /** Runs on the main thread once notifications are enabled. */
    private fun onReady() {
        connectionState = ConnectionState.READY
        // Same start-up order as the official app without account binding
        // (Detail2601Activity / RearDerailleur2601Fragment), each step driven by the previous
        // reply: GV -> GT -> KE -> GB -> GO -> KC. The bind frame ("BD") is deliberately not
        // sent: the official app only uses it to write a server-issued id into the device.
        // Its GL (per-gear wire table) reads only feed that app's fine-tune limits; skipped.
        main.removeCallbacks(sendVersion)
        main.postDelayed(sendVersion, STARTUP_VERSION_DELAY_MS)
    }

    private fun resetDeviceState() {
        writeQueue.clear()
        writeInFlight = false
        main.removeCallbacks(writeTimeout)
        main.removeCallbacks(sendVersion)
        main.removeCallbacks(sendGearCount)
        main.removeCallbacks(sendKc)
        awaitingInitialState = false
        lastHardwareGear = null
        gearCount = null
        currentGear = null
        wireMm = null
        fineTuneMm = null
        firmwareVersion = null
    }

    // Start-up sequence state; main thread only.
    private var awaitingInitialState = false
    private val sendVersion = Runnable { enqueue(LtwooProtocol.versionFrame(xor), "Version") }
    private val sendGearCount = Runnable { enqueue(LtwooProtocol.gearCountFrame(xor), "Gear count") }
    private val sendKc = Runnable { enqueue(LtwooProtocol.kcFrame(xor), "KC") }

    private val xor: Boolean
        get() = LtwooProtocol.usesXor(connectedDevice?.name)

    // ---- Commands ---------------------------------------------------------

    fun gearUp() = enqueue(LtwooProtocol.gearUpFrame(xor), "Gear up")

    fun gearDown() = enqueue(LtwooProtocol.gearDownFrame(xor), "Gear down")

    /** Pulls the cable 0.1 mm further at the current gear (official app's "+" button). */
    fun fineTuneAdd() = enqueue(LtwooProtocol.fineTuneAddFrame(xor), "Fine-tune +0.1 mm")

    /** Releases the cable 0.1 mm at the current gear (official app's "-" button). */
    fun fineTuneSub() = enqueue(LtwooProtocol.fineTuneSubFrame(xor), "Fine-tune -0.1 mm")

    fun refreshState() = enqueue(LtwooProtocol.gearStateFrame(xor), "Gear state")

    private fun enqueue(frame: ByteArray, label: String) = post {
        if (connectionState != ConnectionState.READY) {
            logLine("$label ignored: not connected.")
            return@post
        }
        writeQueue.add(frame to label)
        pumpWrites()
    }

    /**
     * The official app (FastBle) never sets a write type, so Android's default applies:
     * write-without-response whenever the RX characteristic supports it.
     */
    private fun writeType(c: BluetoothGattCharacteristic): Int =
        if (c.properties and BluetoothGattCharacteristic.PROPERTY_WRITE_NO_RESPONSE != 0) {
            BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
        } else {
            BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT
        }

    @SuppressLint("MissingPermission")
    private fun pumpWrites() {
        if (writeInFlight) return
        val (frame, label) = writeQueue.removeFirstOrNull() ?: return
        val g = gatt
        val characteristic = rxChar
        if (g == null || characteristic == null) {
            logLine("$label ignored: not connected.")
            writeQueue.clear()
            return
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            !hasPermission(Manifest.permission.BLUETOOTH_CONNECT)
        ) {
            logLine("$label ignored: BLUETOOTH_CONNECT not granted.")
            return
        }
        logLine("-> $label: ${LtwooProtocol.bytesToHex(frame)}")
        val started = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            g.writeCharacteristic(characteristic, frame, writeType(characteristic)) ==
                BluetoothGatt.GATT_SUCCESS
        } else {
            @Suppress("DEPRECATION")
            characteristic.value = frame
            @Suppress("DEPRECATION")
            characteristic.writeType = writeType(characteristic)
            @Suppress("DEPRECATION")
            g.writeCharacteristic(characteristic)
        }
        if (!started) {
            logLine("$label: write could not start.")
            pumpWrites()
            return
        }
        writeInFlight = true
        main.postDelayed(writeTimeout, WRITE_TIMEOUT_MS)
    }

    companion object {
        private const val SCAN_DURATION_MS = 12_000L
        private const val DEVICE_NAME_PREFIX = "LTOED"
        private const val WRITE_TIMEOUT_MS = 1_000L
        // Delays used by the official app between start-up commands.
        private const val STARTUP_VERSION_DELAY_MS = 100L
        private const val STARTUP_GEAR_COUNT_DELAY_MS = 100L
        private const val STARTUP_KC_DELAY_MS = 200L
        private const val TAG = "ByCircle"
    }
}
