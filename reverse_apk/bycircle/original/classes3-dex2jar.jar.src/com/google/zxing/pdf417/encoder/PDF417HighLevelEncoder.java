package com.google.zxing.pdf417.encoder;

import com.google.zxing.WriterException;
import com.google.zxing.common.CharacterSetECI;
import com.google.zxing.common.ECIInput;
import com.google.zxing.common.MinimalECIInput;
import java.math.BigInteger;
import java.nio.charset.Charset;
import java.nio.charset.CharsetEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;

final class PDF417HighLevelEncoder {
  static final boolean $assertionsDisabled = false;
  
  private static final int BYTE_COMPACTION = 1;
  
  private static final Charset DEFAULT_ENCODING;
  
  private static final int ECI_CHARSET = 927;
  
  private static final int ECI_GENERAL_PURPOSE = 926;
  
  private static final int ECI_USER_DEFINED = 925;
  
  private static final int LATCH_TO_BYTE = 924;
  
  private static final int LATCH_TO_BYTE_PADDED = 901;
  
  private static final int LATCH_TO_NUMERIC = 902;
  
  private static final int LATCH_TO_TEXT = 900;
  
  private static final byte[] MIXED;
  
  private static final int NUMERIC_COMPACTION = 2;
  
  private static final byte[] PUNCTUATION;
  
  private static final int SHIFT_TO_BYTE = 913;
  
  private static final int SUBMODE_ALPHA = 0;
  
  private static final int SUBMODE_LOWER = 1;
  
  private static final int SUBMODE_MIXED = 2;
  
  private static final int SUBMODE_PUNCTUATION = 3;
  
  private static final int TEXT_COMPACTION = 0;
  
  private static final byte[] TEXT_MIXED_RAW = new byte[] { 
      48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 
      38, 13, 9, 44, 58, 35, 45, 46, 36, 47, 
      43, 37, 42, 61, 94, 0, 32, 0, 0, 0 };
  
  private static final byte[] TEXT_PUNCTUATION_RAW = new byte[] { 
      59, 60, 62, 64, 91, 92, 93, 95, 96, 126, 
      33, 13, 9, 44, 58, 10, 45, 46, 36, 47, 
      34, 124, 42, 40, 41, 63, 123, 125, 39, 0 };
  
  static {
    byte[] arrayOfByte = new byte[128];
    MIXED = arrayOfByte;
    PUNCTUATION = new byte[128];
    DEFAULT_ENCODING = StandardCharsets.ISO_8859_1;
    Arrays.fill(arrayOfByte, (byte)-1);
    byte b2 = 0;
    byte b1 = 0;
    while (true) {
      arrayOfByte = TEXT_MIXED_RAW;
      if (b1 < arrayOfByte.length) {
        byte b = arrayOfByte[b1];
        if (b > 0)
          MIXED[b] = (byte)b1; 
        b1++;
        continue;
      } 
      Arrays.fill(PUNCTUATION, (byte)-1);
      b1 = b2;
      while (true) {
        arrayOfByte = TEXT_PUNCTUATION_RAW;
        if (b1 < arrayOfByte.length) {
          b2 = arrayOfByte[b1];
          if (b2 > 0)
            PUNCTUATION[b2] = (byte)b1; 
          b1++;
          continue;
        } 
        break;
      } 
      return;
    } 
  }
  
  private static int determineConsecutiveBinaryCount(ECIInput paramECIInput, int paramInt, Charset paramCharset) throws WriterException {
    CharsetEncoder charsetEncoder;
    if (paramCharset == null) {
      paramCharset = null;
    } else {
      charsetEncoder = paramCharset.newEncoder();
    } 
    int j = paramECIInput.length();
    int i = paramInt;
    while (i < j) {
      int n;
      int k = 0;
      int m = i;
      while (true) {
        n = k;
        if (k < 13) {
          n = k;
          if (!paramECIInput.isECI(m)) {
            n = k;
            if (isDigit(paramECIInput.charAt(m))) {
              n = k + 1;
              int i1 = i + n;
              k = n;
              m = i1;
              if (i1 >= j)
                break; 
              continue;
            } 
          } 
        } 
        break;
      } 
      if (n >= 13)
        return i - paramInt; 
      if (charsetEncoder == null || charsetEncoder.canEncode(paramECIInput.charAt(i))) {
        i++;
        continue;
      } 
      char c = paramECIInput.charAt(i);
      throw new WriterException("Non-encodable character detected: " + c + " (Unicode: " + c + ')');
    } 
    return i - paramInt;
  }
  
  private static int determineConsecutiveDigitCount(ECIInput paramECIInput, int paramInt) {
    int j = paramECIInput.length();
    int i = 0;
    boolean bool = false;
    if (paramInt < j) {
      int k = paramInt;
      paramInt = bool;
      while (true) {
        i = paramInt;
        if (k < j) {
          i = paramInt;
          if (!paramECIInput.isECI(k)) {
            i = paramInt;
            if (isDigit(paramECIInput.charAt(k))) {
              paramInt++;
              k++;
              continue;
            } 
          } 
        } 
        break;
      } 
    } 
    return i;
  }
  
  private static int determineConsecutiveTextCount(ECIInput paramECIInput, int paramInt) {
    int j;
    int k = paramECIInput.length();
    int i = paramInt;
    while (true) {
      j = i;
      if (i < k) {
        j = 0;
        while (j < 13 && i < k && !paramECIInput.isECI(i) && isDigit(paramECIInput.charAt(i))) {
          j++;
          i++;
        } 
        if (j >= 13)
          return i - paramInt - j; 
        if (j > 0)
          continue; 
        j = i;
        if (!paramECIInput.isECI(i)) {
          if (!isText(paramECIInput.charAt(i))) {
            j = i;
            break;
          } 
          i++;
          continue;
        } 
      } 
      break;
    } 
    return j - paramInt;
  }
  
  private static void encodeBinary(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, StringBuilder paramStringBuilder) {
    int i;
    if (paramInt2 == 1 && paramInt3 == 0) {
      paramStringBuilder.append('Α');
    } else if (paramInt2 % 6 == 0) {
      paramStringBuilder.append('Μ');
    } else {
      paramStringBuilder.append('΅');
    } 
    if (paramInt2 >= 6) {
      char[] arrayOfChar = new char[5];
      paramInt3 = paramInt1;
      while (true) {
        i = paramInt3;
        if (paramInt1 + paramInt2 - paramInt3 >= 6) {
          byte b1;
          long l2;
          byte b2 = 0;
          long l1 = 0L;
          i = 0;
          while (true) {
            b1 = b2;
            l2 = l1;
            if (i < 6) {
              l1 = (l1 << 8L) + (paramArrayOfbyte[paramInt3 + i] & 0xFF);
              i++;
              continue;
            } 
            break;
          } 
          while (b1 < 5) {
            arrayOfChar[b1] = (char)(int)(l2 % 900L);
            l2 /= 900L;
            b1++;
          } 
          for (i = 4; i >= 0; i--)
            paramStringBuilder.append(arrayOfChar[i]); 
          paramInt3 += 6;
          continue;
        } 
        break;
      } 
    } else {
      i = paramInt1;
    } 
    while (i < paramInt1 + paramInt2) {
      paramStringBuilder.append((char)(paramArrayOfbyte[i] & 0xFF));
      i++;
    } 
  }
  
  static String encodeHighLevel(String paramString, Compaction paramCompaction, Charset paramCharset, boolean paramBoolean) throws WriterException {
    if (!paramString.isEmpty()) {
      Charset charset;
      NoECIInput noECIInput;
      if (paramCharset == null && !paramBoolean) {
        byte b = 0;
        while (b < paramString.length()) {
          if (paramString.charAt(b) <= 'ÿ') {
            b++;
            continue;
          } 
          throw new WriterException("Non-encodable character detected: " + paramString.charAt(b) + " (Unicode: " + paramString.charAt(b) + "). Consider specifying EncodeHintType.PDF417_AUTO_ECI and/or EncodeTypeHint.CHARACTER_SET.");
        } 
      } 
      StringBuilder stringBuilder = new StringBuilder(paramString.length());
      if (paramBoolean) {
        MinimalECIInput minimalECIInput = new MinimalECIInput(paramString, paramCharset, -1);
        charset = paramCharset;
      } else {
        NoECIInput noECIInput1 = new NoECIInput((String)charset);
        if (paramCharset == null) {
          charset = DEFAULT_ENCODING;
          noECIInput = noECIInput1;
        } else {
          noECIInput = noECIInput1;
          charset = paramCharset;
          if (!DEFAULT_ENCODING.equals(paramCharset)) {
            CharacterSetECI characterSetECI = CharacterSetECI.getCharacterSetECI(paramCharset);
            noECIInput = noECIInput1;
            charset = paramCharset;
            if (characterSetECI != null) {
              encodingECI(characterSetECI.getValue(), stringBuilder);
              charset = paramCharset;
              noECIInput = noECIInput1;
            } 
          } 
        } 
      } 
      int j = noECIInput.length();
      int i = null.$SwitchMap$com$google$zxing$pdf417$encoder$Compaction[paramCompaction.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            int k = 0;
            i = 0;
            int m = i;
            while (k < j) {
              Charset charset1;
              byte[] arrayOfByte;
              while (k < j && noECIInput.isECI(k)) {
                encodingECI(noECIInput.getECIValue(k), stringBuilder);
                k++;
              } 
              if (k >= j)
                break; 
              int n = determineConsecutiveDigitCount(noECIInput, k);
              if (n >= 13) {
                stringBuilder.append('Ά');
                encodeNumeric(noECIInput, k, n, stringBuilder);
                k += n;
                i = 0;
                m = 2;
                continue;
              } 
              int i1 = determineConsecutiveTextCount(noECIInput, k);
              if (i1 >= 5 || n == j) {
                n = m;
                if (m != 0) {
                  stringBuilder.append('΄');
                  i = 0;
                  n = 0;
                } 
                i = encodeText(noECIInput, k, i1, stringBuilder, i);
                k += i1;
                m = n;
                continue;
              } 
              if (paramBoolean) {
                paramCompaction = null;
              } else {
                charset1 = charset;
              } 
              i1 = determineConsecutiveBinaryCount(noECIInput, k, charset1);
              n = i1;
              if (i1 == 0)
                n = 1; 
              if (paramBoolean) {
                charset1 = null;
              } else {
                arrayOfByte = noECIInput.subSequence(k, k + n).toString().getBytes(charset);
              } 
              if (((arrayOfByte == null && n == 1) || (arrayOfByte != null && arrayOfByte.length == 1)) && m == 0) {
                if (paramBoolean) {
                  encodeMultiECIBinary(noECIInput, k, 1, 0, stringBuilder);
                } else {
                  encodeBinary(arrayOfByte, 0, 1, 0, stringBuilder);
                } 
              } else {
                if (paramBoolean) {
                  encodeMultiECIBinary(noECIInput, k, k + n, m, stringBuilder);
                } else {
                  encodeBinary(arrayOfByte, 0, arrayOfByte.length, m, stringBuilder);
                } 
                i = 0;
                m = 1;
              } 
              k += n;
            } 
          } else {
            stringBuilder.append('Ά');
            encodeNumeric(noECIInput, 0, j, stringBuilder);
          } 
        } else if (paramBoolean) {
          encodeMultiECIBinary(noECIInput, 0, noECIInput.length(), 0, stringBuilder);
        } else {
          byte[] arrayOfByte = noECIInput.toString().getBytes(charset);
          encodeBinary(arrayOfByte, 0, arrayOfByte.length, 1, stringBuilder);
        } 
      } else {
        encodeText(noECIInput, 0, j, stringBuilder, 0);
      } 
      return stringBuilder.toString();
    } 
    throw new WriterException("Empty message not allowed");
  }
  
  private static void encodeMultiECIBinary(ECIInput paramECIInput, int paramInt1, int paramInt2, int paramInt3, StringBuilder paramStringBuilder) throws WriterException {
    int i = Math.min(paramInt2 + paramInt1, paramECIInput.length());
    for (paramInt2 = paramInt1;; paramInt2 = j) {
      if (paramInt2 < i && paramECIInput.isECI(paramInt2)) {
        encodingECI(paramECIInput.getECIValue(paramInt2), paramStringBuilder);
        paramInt2++;
        continue;
      } 
      int j;
      for (j = paramInt2; j < i && !paramECIInput.isECI(j); j++);
      int k = j - paramInt2;
      if (k <= 0)
        return; 
      byte[] arrayOfByte = subBytes(paramECIInput, paramInt2, j);
      if (paramInt2 == paramInt1) {
        paramInt2 = paramInt3;
      } else {
        paramInt2 = 1;
      } 
      encodeBinary(arrayOfByte, 0, k, paramInt2, paramStringBuilder);
    } 
  }
  
  private static void encodeNumeric(ECIInput paramECIInput, int paramInt1, int paramInt2, StringBuilder paramStringBuilder) {
    StringBuilder stringBuilder = new StringBuilder(paramInt2 / 3 + 1);
    BigInteger bigInteger2 = BigInteger.valueOf(900L);
    BigInteger bigInteger1 = BigInteger.valueOf(0L);
    int i;
    for (i = 0; i < paramInt2; i += k) {
      stringBuilder.setLength(0);
      int k = Math.min(44, paramInt2 - i);
      StringBuilder stringBuilder1 = new StringBuilder("1");
      int j = paramInt1 + i;
      BigInteger bigInteger = new BigInteger(stringBuilder1.append(paramECIInput.subSequence(j, j + k)).toString());
      while (true) {
        stringBuilder.append((char)bigInteger.mod(bigInteger2).intValue());
        BigInteger bigInteger3 = bigInteger.divide(bigInteger2);
        bigInteger = bigInteger3;
        if (bigInteger3.equals(bigInteger1)) {
          for (j = stringBuilder.length() - 1; j >= 0; j--)
            paramStringBuilder.append(stringBuilder.charAt(j)); 
          break;
        } 
      } 
    } 
  }
  
  private static int encodeText(ECIInput paramECIInput, int paramInt1, int paramInt2, StringBuilder paramStringBuilder, int paramInt3) throws WriterException {
    StringBuilder stringBuilder = new StringBuilder(paramInt2);
    boolean bool = false;
    for (int i = 0;; i = j) {
      int j = paramInt1 + i;
      if (paramECIInput.isECI(j)) {
        encodingECI(paramECIInput.getECIValue(j), paramStringBuilder);
        i++;
        continue;
      } 
      char c = paramECIInput.charAt(j);
      if (paramInt3 != 0) {
        if (paramInt3 != 1) {
          if (paramInt3 != 2) {
            if (isPunctuation(c)) {
              stringBuilder.append((char)PUNCTUATION[c]);
            } else {
              stringBuilder.append('\035');
              paramInt3 = 0;
            } 
          } else if (isMixed(c)) {
            stringBuilder.append((char)MIXED[c]);
          } else {
            if (isAlphaUpper(c)) {
              stringBuilder.append('\034');
            } else {
              if (isAlphaLower(c)) {
                stringBuilder.append('\033');
              } else {
                if (++j < paramInt2 && !paramECIInput.isECI(j) && isPunctuation(paramECIInput.charAt(j))) {
                  stringBuilder.append('\031');
                  paramInt3 = 3;
                  continue;
                } 
                stringBuilder.append('\035');
                stringBuilder.append((char)PUNCTUATION[c]);
                j = i + 1;
                i = j;
              } 
              paramInt3 = 1;
            } 
            paramInt3 = 0;
          } 
        } else if (isAlphaLower(c)) {
          if (c == ' ') {
            stringBuilder.append('\032');
          } else {
            stringBuilder.append((char)(c - 97));
          } 
        } else if (isAlphaUpper(c)) {
          stringBuilder.append('\033');
          stringBuilder.append((char)(c - 65));
        } else {
          if (isMixed(c)) {
            stringBuilder.append('\034');
          } else {
            stringBuilder.append('\035');
            stringBuilder.append((char)PUNCTUATION[c]);
            j = i + 1;
            i = j;
          } 
          paramInt3 = 2;
        } 
      } else if (isAlphaUpper(c)) {
        if (c == ' ') {
          stringBuilder.append('\032');
        } else {
          stringBuilder.append((char)(c - 65));
        } 
      } else {
        if (isAlphaLower(c)) {
          stringBuilder.append('\033');
        } else {
          if (isMixed(c)) {
            stringBuilder.append('\034');
          } else {
            stringBuilder.append('\035');
            stringBuilder.append((char)PUNCTUATION[c]);
            j = i + 1;
            i = j;
          } 
          paramInt3 = 2;
        } 
        paramInt3 = 1;
      } 
      j = i + 1;
    } 
  }
  
  private static void encodingECI(int paramInt, StringBuilder paramStringBuilder) throws WriterException {
    if (paramInt >= 0 && paramInt < 900) {
      paramStringBuilder.append('Ο');
      paramStringBuilder.append((char)paramInt);
    } else if (paramInt < 810900) {
      paramStringBuilder.append('Ξ');
      paramStringBuilder.append((char)(paramInt / 900 - 1));
      paramStringBuilder.append((char)(paramInt % 900));
    } else {
      if (paramInt < 811800) {
        paramStringBuilder.append('Ν');
        paramStringBuilder.append((char)(810900 - paramInt));
        return;
      } 
      throw new WriterException("ECI number not in valid range from 0..811799, but was " + paramInt);
    } 
  }
  
  private static boolean isAlphaLower(char paramChar) {
    return (paramChar == ' ' || (paramChar >= 'a' && paramChar <= 'z'));
  }
  
  private static boolean isAlphaUpper(char paramChar) {
    return (paramChar == ' ' || (paramChar >= 'A' && paramChar <= 'Z'));
  }
  
  private static boolean isDigit(char paramChar) {
    boolean bool;
    if (paramChar >= '0' && paramChar <= '9') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isMixed(char paramChar) {
    boolean bool;
    if (MIXED[paramChar] != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isPunctuation(char paramChar) {
    boolean bool;
    if (PUNCTUATION[paramChar] != -1) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isText(char paramChar) {
    return (paramChar == '\t' || paramChar == '\n' || paramChar == '\r' || (paramChar >= ' ' && paramChar <= '~'));
  }
  
  static byte[] subBytes(ECIInput paramECIInput, int paramInt1, int paramInt2) {
    byte[] arrayOfByte = new byte[paramInt2 - paramInt1];
    for (int i = paramInt1; i < paramInt2; i++)
      arrayOfByte[i - paramInt1] = (byte)(paramECIInput.charAt(i) & 0xFF); 
    return arrayOfByte;
  }
  
  private static final class NoECIInput implements ECIInput {
    String input;
    
    private NoECIInput(String param1String) {
      this.input = param1String;
    }
    
    public char charAt(int param1Int) {
      return this.input.charAt(param1Int);
    }
    
    public int getECIValue(int param1Int) {
      return -1;
    }
    
    public boolean haveNCharacters(int param1Int1, int param1Int2) {
      boolean bool;
      if (param1Int1 + param1Int2 <= this.input.length()) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public boolean isECI(int param1Int) {
      return false;
    }
    
    public int length() {
      return this.input.length();
    }
    
    public CharSequence subSequence(int param1Int1, int param1Int2) {
      return this.input.subSequence(param1Int1, param1Int2);
    }
    
    public String toString() {
      return this.input;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\encoder\PDF417HighLevelEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */