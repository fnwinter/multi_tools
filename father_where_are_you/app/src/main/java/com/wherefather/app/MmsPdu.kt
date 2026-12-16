package com.wherefather.app

import java.io.ByteArrayOutputStream

/**
 * 사진 1장 + 글 1개짜리 MMS 전송 요청(M-Send.req)을 OMA MMS 1.2 / WAP-230 WSP 형식으로 만든다.
 * 안드로이드는 전송 API(SmsManager.sendMultimediaMessage)만 공개하고 본문 인코더는 공개하지 않는다.
 */
object MmsPdu {
    private const val UTF8 = 106 // IANA MIBenum

    fun sendRequest(
        to: String, subject: String, text: String, jpeg: ByteArray, transactionId: String,
    ): ByteArray = Writer().apply {
        raw(0x8C, 0x80)                                // X-Mms-Message-Type: m-send-req
        raw(0x98); text(transactionId)                 // X-Mms-Transaction-Id
        raw(0x8D, 0x92)                                // X-Mms-MMS-Version: 1.2
        raw(0x89, 0x01, 0x81)                          // From: 통신사가 내 번호를 채움
        raw(0x97); encoded("$to/TYPE=PLMN")            // To
        raw(0x96); encoded(subject)                    // Subject
        raw(0x8A, 0x80)                                // X-Mms-Message-Class: personal
        raw(0x8F, 0x81)                                // X-Mms-Priority: normal
        raw(0x86, 0x81)                                // X-Mms-Delivery-Report: no
        raw(0x90, 0x81)                                // X-Mms-Read-Report: no
        raw(0x84)                                      // Content-Type (반드시 마지막 헤더)
        sized {
            raw(0xB3)                                  // multipart/related
            raw(0x8A); text("<smil>")                  // start
            raw(0x89); text("application/smil")        // type
        }

        uintvar(3)
        part("smil", "smil.xml", SMIL.toByteArray()) { text("application/smil") }
        part("map", "map.jpg", jpeg) { raw(0x9E) }     // image/jpeg
        part("text", "text.txt", text.toByteArray()) {
            raw(0x83)                                  // text/plain
            raw(0x81, UTF8 or 0x80)                    // charset=utf-8
        }
    }.bytes()

    private fun Writer.part(id: String, name: String, data: ByteArray, type: Writer.() -> Unit) {
        val headers = Writer().apply {
            sized {
                type()
                raw(0x85); text(name)                  // name
            }
            raw(0xC0, 0x22); text("<$id>")             // Content-ID (quoted-string)
            raw(0x8E); text(name)                      // Content-Location
        }.bytes()
        uintvar(headers.size)
        uintvar(data.size)
        raw(headers)
        raw(data)
    }

    private class Writer {
        private val out = ByteArrayOutputStream()
        fun bytes(): ByteArray = out.toByteArray()
        fun raw(vararg b: Int) = b.forEach { out.write(it) }
        fun raw(b: ByteArray) = out.write(b, 0, b.size)

        fun text(s: String) {
            val b = s.toByteArray()
            if (b.isNotEmpty() && b[0] < 0) out.write(0x7F) // 첫 바이트가 128 이상이면 Quote 필요
            raw(b)
            out.write(0)
        }

        fun uintvar(v: Int) {
            for (shift in intArrayOf(28, 21, 14, 7)) {
                if (v ushr shift != 0) out.write((v ushr shift and 0x7F) or 0x80)
            }
            out.write(v and 0x7F)
        }

        /** 길이를 앞에 붙인다 (Value-length). */
        fun sized(block: Writer.() -> Unit) {
            val b = Writer().apply(block).bytes()
            if (b.size > 30) out.write(31)
            uintvar(b.size)
            raw(b)
        }

        /** Encoded-string-value (UTF-8). */
        fun encoded(s: String) = sized {
            raw(UTF8 or 0x80)
            text(s)
        }
    }

    private const val SMIL =
        """<smil><head><layout><root-layout width="100%" height="100%"/>""" +
            """<region id="Image" left="0" top="0" width="100%" height="70%" fit="meet"/>""" +
            """<region id="Text" left="0" top="70%" width="100%" height="30%" fit="scroll"/>""" +
            """</layout></head><body><par dur="8000ms"><img src="map.jpg" region="Image"/>""" +
            """<text src="text.txt" region="Text"/></par></body></smil>"""
}
