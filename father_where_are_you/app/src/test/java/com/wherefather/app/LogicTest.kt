package com.wherefather.app

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class LogicTest {
    @Test fun phraseIgnoresSpacingAndPunctuation() {
        for (s in listOf("아빠어디야", "아빠 어디야?", "  아빠, 어디야~~ ㅠㅠ", "근데 아빠 어디야"))
            assertTrue(s, Matching.containsPhrase(s, "아빠어디야"))
        for (s in listOf("", "아빠", "엄마 어디야", "어디야 아빠"))
            assertFalse(s, Matching.containsPhrase(s, "아빠어디야"))
    }

    @Test fun blankPhraseNeverMatches() = assertFalse(Matching.containsPhrase("아무 말", " ?"))

    @Test fun phoneFormatsAreEquivalent() {
        for (s in listOf("01012345678", "+82 10-1234-5678", "821012345678", "+82 010 1234 5678", "0082-10-1234-5678"))
            assertTrue(s, Matching.samePhone("010-1234-5678", s))
    }

    @Test fun differentPhonesDoNotMatch() {
        for (s in listOf("01112345678", "12345678", "+1 10 1234 5678", "", "알수없음"))
            assertFalse(s, Matching.samePhone("01012345678", s))
        assertFalse(Matching.samePhone("", ""))
    }

    @Test fun notificationTitleIsPhoneOnlyWhenItIsANumber() {
        val title = Matching.stripInvisible("\u2068+82 10-1234-5678\u2069")
        assertTrue(Matching.looksLikePhone(title))
        assertTrue(Matching.samePhone("01012345678", title))
        for (s in listOf("딸", "딸 01012345678", "1234", "")) assertFalse(s, Matching.looksLikePhone(s))
    }

    @Test fun ambiguousContactNameIsRejected() {
        val me = listOf("02-123-4567", "+82 10-1234-5678")
        assertTrue(Matching.allOwn(listOf(me), "01012345678"))
        assertTrue(Matching.allOwn(listOf(me, me), "01012345678"))
        assertFalse(Matching.allOwn(listOf(me, listOf("01099998888")), "01012345678"))
        assertFalse(Matching.allOwn(emptyList(), "01012345678"))
    }

    @Test fun mercatorMatchesReference() {
        // 서울시청, zoom 16 타일 좌표 (별도 공식 ln(tan+sec)로 계산한 값)
        assertEquals(55883.6, Mercator.x(126.9780, 16) / 256, 0.1)
        assertEquals(25379.0, Mercator.y(37.5665, 16) / 256, 0.1)
    }

    @Test fun pduStartsWithSendRequestAndEndsWithText() {
        val pdu = MmsPdu.sendRequest("01012345678", "아빠 위치", "여기", ByteArray(100_000) { it.toByte() }, "T1")
        val start = byteArrayOf(0x8C.toByte(), 0x80.toByte(), 0x98.toByte(), 'T'.code.toByte(), '1'.code.toByte(), 0)
        assertArrayEquals(start, pdu.copyOf(6))
        val text = "여기".toByteArray()
        assertArrayEquals(text, pdu.copyOfRange(pdu.size - text.size, pdu.size))
    }
}
