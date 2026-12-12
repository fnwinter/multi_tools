package com.fnwinter.bycircle.ble

import java.util.UUID

/**
 * LTWOO eStep BLE protocol for the LTOED26xx rear derailleur family, reconstructed from
 * the official companion app (Command_2601, InstructChar, BleTool, RearDerailleur2601Fragment).
 *
 * Transport is the Nordic UART Service (NUS): the phone writes command frames to the
 * RX characteristic and receives replies as notifications on the TX characteristic.
 *
 * Command frame layout:
 *
 *     A5 | ID x6 | CMD CMD | LEN | DATA[LEN] | TAIL TAIL | (XOR)
 *
 *   A5        send flag
 *   ID x6     device id, "464646464646" (= "FFFFFF") unless bound to an account online
 *   CMD x2    two ASCII letters, e.g. "KU" = 4B 55 (gear up)
 *   TAIL x2   fixed trailer copied verbatim from the official app (e.g. 40 BF)
 *   XOR       XOR of all previous bytes; appended for every family *except* 2601
 *
 * Replies start with 5A + device id and mirror the command letters. Field offsets
 * below are counted from the end of the frame, exactly as the official app does.
 */
object LtwooProtocol {

    val NUS_SERVICE: UUID = UUID.fromString("6e400001-b5a3-f393-e0a9-e50e24dcca9e")

    /** Phone -> device (write). */
    val NUS_RX_CHAR: UUID = UUID.fromString("6e400002-b5a3-f393-e0a9-e50e24dcca9e")

    /** Device -> phone (notify). */
    val NUS_TX_CHAR: UUID = UUID.fromString("6e400003-b5a3-f393-e0a9-e50e24dcca9e")

    /** Alternative UART used by newer OM6626-based units (official app 2.9.0+). */
    val OM6626_SERVICE: UUID = UUID.fromString("0000ff01-0000-1000-8000-00805f9b34fb")
    val OM6626_RX_CHAR: UUID = UUID.fromString("0000ff02-0000-1000-8000-00805f9b34fb")
    val OM6626_TX_CHAR: UUID = UUID.fromString("0000ff03-0000-1000-8000-00805f9b34fb")

    /** Client Characteristic Configuration descriptor. */
    val CCCD: UUID = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb")

    private const val SEND_FLAG = "A5"
    private const val ANSWER_FLAG = "5A"

    // FindDeviceActivity.gotoDetail sets CHAR_DEVICE_ID to this 6-byte value for 2601/2606.
    // Only the older families use the 3-byte "464646".
    private const val DEVICE_ID = "464646464646"

    // Commands (CMD + LEN + DATA + TAIL) from Command_2601.
    private const val CMD_GEAR_UP = "4B550040BF"        // KU
    private const val CMD_GEAR_DOWN = "4B440040BF"      // KD
    private const val CMD_GEAR_STATE = "4B450040BF"     // KE: current gear + wire position
    private const val CMD_GEAR_COUNT = "47540040BF"     // GT: number of gears
    private const val CMD_VERSION = "47560040BF"        // GV: firmware version
    private const val CMD_FINE_TUNE_ADD = "43460040BF"  // CF: pull wire +0.1 mm at current gear
    private const val CMD_FINE_TUNE_SUB = "43420040BF"  // CB: release wire -0.1 mm at current gear
    private const val CMD_BATTERY = "47420040BF"        // GB: battery percentage
    private const val CMD_SHIFT_COUNT = "474F0040BF"    // GO: lifetime shift counter
    private const val CMD_KC = "4B430040BF"             // KC: last start-up command; purpose unknown

    /**
     * 2601 devices (name contains "LTOED00" or "2601" at index 5..9) take frames without
     * the trailing XOR; every other family gets one. Mirrors DeviceType.getType + BleTool.
     */
    fun usesXor(deviceName: String?): Boolean {
        val name = deviceName ?: return false
        if (name.contains("LTOED00")) return false
        return !(name.length >= 9 && name.substring(5, 9) == "2601")
    }

    fun gearUpFrame(xor: Boolean) = buildFrame(CMD_GEAR_UP, xor)
    fun gearDownFrame(xor: Boolean) = buildFrame(CMD_GEAR_DOWN, xor)
    fun gearStateFrame(xor: Boolean) = buildFrame(CMD_GEAR_STATE, xor)
    fun gearCountFrame(xor: Boolean) = buildFrame(CMD_GEAR_COUNT, xor)
    fun versionFrame(xor: Boolean) = buildFrame(CMD_VERSION, xor)
    fun fineTuneAddFrame(xor: Boolean) = buildFrame(CMD_FINE_TUNE_ADD, xor)
    fun fineTuneSubFrame(xor: Boolean) = buildFrame(CMD_FINE_TUNE_SUB, xor)
    fun batteryFrame(xor: Boolean) = buildFrame(CMD_BATTERY, xor)
    fun shiftCountFrame(xor: Boolean) = buildFrame(CMD_SHIFT_COUNT, xor)
    fun kcFrame(xor: Boolean) = buildFrame(CMD_KC, xor)

    fun buildFrame(commandHex: String, xor: Boolean): ByteArray {
        val body = hexToBytes(SEND_FLAG + DEVICE_ID + commandHex)
        if (!xor) return body
        var x = 0
        for (b in body) x = x xor (b.toInt() and 0xFF)
        return body + x.toByte()
    }

    // ---- Replies -----------------------------------------------------------

    sealed interface Reply {
        /** KU / KD / KE: [hardwareGear] counts down from the largest cog (0-based). */
        data class GearState(
            val ok: Boolean,
            val hardwareGear: Int,
            val fineTuneMm: Float,
            val wireMm: Float,
        ) : Reply

        /** CF / CB: wire position of the current gear after fine-tuning. */
        data class FineTune(val ok: Boolean, val wireMm: Float) : Reply

        data class GearCount(val count: Int) : Reply

        data class Version(val version: String) : Reply

        data class Battery(val percent: Int) : Reply
    }

    fun parseReply(bytes: ByteArray): Reply? {
        val hex = bytes.joinToString("") { "%02X".format(it.toInt() and 0xFF) }
        val head = ANSWER_FLAG + DEVICE_ID
        if (!hex.startsWith(head)) return null
        val n = hex.length
        fun field(fromEnd: Int, toEnd: Int) = hex.substring(n - fromEnd, n - toEnd).toInt(16)
        return runCatching {
            when {
                hex.startsWith(head + "4B5507") || hex.startsWith(head + "4B4407") ||
                    hex.startsWith(head + "4B4507") -> {
                    val sign = if (field(14, 12) == 1) 1f else -1f
                    Reply.GearState(
                        ok = field(18, 16) == 0,
                        hardwareGear = field(16, 14),
                        fineTuneMm = sign * field(12, 8) / 100f,
                        wireMm = field(8, 4) / 100f,
                    )
                }
                hex.startsWith(head + "434607") || hex.startsWith(head + "434207") ->
                    Reply.FineTune(ok = field(18, 16) == 0, wireMm = field(8, 4) / 100f)
                hex.startsWith(head + "475406") -> Reply.GearCount(field(16, 14))
                hex.startsWith(head + "474202") -> Reply.Battery(field(6, 4))
                // The official app reads the version digits as decimal, not hex.
                hex.startsWith(head + "475606") -> Reply.Version(
                    "v" + listOf(16 to 14, 14 to 12, 12 to 10)
                        .joinToString(".") { (a, b) -> hex.substring(n - a, n - b).toInt().toString() }
                )
                else -> null
            }
        }.getOrNull()
    }

    fun hexToBytes(hex: String): ByteArray {
        val clean = hex.trim()
        require(clean.length % 2 == 0) { "hex string must have an even length: $hex" }
        return ByteArray(clean.length / 2) { i ->
            clean.substring(i * 2, i * 2 + 2).toInt(16).toByte()
        }
    }

    fun bytesToHex(bytes: ByteArray): String =
        bytes.joinToString(" ") { "%02X".format(it.toInt() and 0xFF) }
}
