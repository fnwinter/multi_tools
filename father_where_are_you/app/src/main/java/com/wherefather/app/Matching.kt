package com.wherefather.app

import java.text.Normalizer

object Matching {
    /** 공백·문장부호·이모지를 없애 "아빠 어디야??" 와 "아빠어디야" 를 같게 본다. */
    fun normalizeText(s: String): String =
        Normalizer.normalize(s, Normalizer.Form.NFC).filter(Char::isLetterOrDigit).lowercase()

    fun containsPhrase(body: String, phrase: String): Boolean {
        val p = normalizeText(phrase)
        return p.isNotEmpty() && normalizeText(body).contains(p)
    }

    /** "+82 10-1234-5678" 과 "010-1234-5678" 을 같은 번호로 만든다. */
    fun normalizePhone(s: String): String {
        val digits = s.filter { it in '0'..'9' }
        val national = when {
            digits.startsWith("0082") -> digits.drop(4)
            digits.startsWith("82") && digits.length >= 10 -> digits.drop(2)
            else -> return digits
        }
        return "0" + national.trimStart('0')
    }

    fun isValidPhone(s: String) = normalizePhone(s).length in 8..15

    /** 위치는 민감하므로 뒷자리만 비교하지 않고 번호 전체가 같아야 한다. */
    fun samePhone(a: String, b: String): Boolean =
        isValidPhone(a) && normalizePhone(a) == normalizePhone(b)

    /** 알림 제목에 섞여 오는 글자 방향 표시 같은 보이지 않는 문자를 없앤다. */
    fun stripInvisible(s: String) = s.filter { it.category != CharCategory.FORMAT }.trim()

    fun looksLikePhone(s: String) = isValidPhone(s) && s.all { it in "0123456789+-(). " }

    /** 같은 이름의 연락처(각각의 번호 목록)가 모두 [phone]을 가지고 있을 때만 그 사람으로 본다. */
    fun allOwn(owners: Collection<List<String>>, phone: String) =
        owners.isNotEmpty() && owners.all { numbers -> numbers.any { samePhone(phone, it) } }
}
