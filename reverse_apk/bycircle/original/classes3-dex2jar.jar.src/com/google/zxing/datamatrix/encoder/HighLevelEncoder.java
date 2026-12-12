package com.google.zxing.datamatrix.encoder;

import com.google.zxing.Dimension;
import java.util.Arrays;

public final class HighLevelEncoder {
  static final int ASCII_ENCODATION = 0;
  
  static final int BASE256_ENCODATION = 5;
  
  static final int C40_ENCODATION = 1;
  
  static final char C40_UNLATCH = 'þ';
  
  static final int EDIFACT_ENCODATION = 4;
  
  static final char LATCH_TO_ANSIX12 = 'î';
  
  static final char LATCH_TO_BASE256 = 'ç';
  
  static final char LATCH_TO_C40 = 'æ';
  
  static final char LATCH_TO_EDIFACT = 'ð';
  
  static final char LATCH_TO_TEXT = 'ï';
  
  private static final char MACRO_05 = 'ì';
  
  static final String MACRO_05_HEADER = "[)>\03605\035";
  
  private static final char MACRO_06 = 'í';
  
  static final String MACRO_06_HEADER = "[)>\03606\035";
  
  static final String MACRO_TRAILER = "\036\004";
  
  private static final char PAD = '';
  
  static final int TEXT_ENCODATION = 2;
  
  static final char UPPER_SHIFT = 'ë';
  
  static final int X12_ENCODATION = 3;
  
  static final char X12_UNLATCH = 'þ';
  
  public static int determineConsecutiveDigitCount(CharSequence paramCharSequence, int paramInt) {
    int j = paramCharSequence.length();
    int i;
    for (i = paramInt; i < j && isDigit(paramCharSequence.charAt(i)); i++);
    return i - paramInt;
  }
  
  public static String encodeHighLevel(String paramString) {
    return encodeHighLevel(paramString, SymbolShapeHint.FORCE_NONE, null, null, false);
  }
  
  public static String encodeHighLevel(String paramString, SymbolShapeHint paramSymbolShapeHint, Dimension paramDimension1, Dimension paramDimension2) {
    return encodeHighLevel(paramString, paramSymbolShapeHint, paramDimension1, paramDimension2, false);
  }
  
  public static String encodeHighLevel(String paramString, SymbolShapeHint paramSymbolShapeHint, Dimension paramDimension1, Dimension paramDimension2, boolean paramBoolean) {
    C40Encoder c40Encoder = new C40Encoder();
    ASCIIEncoder aSCIIEncoder = new ASCIIEncoder();
    int i = 0;
    TextEncoder textEncoder = new TextEncoder();
    X12Encoder x12Encoder = new X12Encoder();
    EdifactEncoder edifactEncoder = new EdifactEncoder();
    Base256Encoder base256Encoder = new Base256Encoder();
    EncoderContext encoderContext = new EncoderContext(paramString);
    encoderContext.setSymbolShape(paramSymbolShapeHint);
    encoderContext.setSizeConstraints(paramDimension1, paramDimension2);
    if (paramString.startsWith("[)>\03605\035") && paramString.endsWith("\036\004")) {
      encoderContext.writeCodeword('ì');
      encoderContext.setSkipAtEnd(2);
      encoderContext.pos += "[)>\03605\035".length();
    } else if (paramString.startsWith("[)>\03606\035") && paramString.endsWith("\036\004")) {
      encoderContext.writeCodeword('í');
      encoderContext.setSkipAtEnd(2);
      encoderContext.pos += "[)>\03606\035".length();
    } 
    if (paramBoolean) {
      c40Encoder.encodeMaximal(encoderContext);
      i = encoderContext.getNewEncoding();
      encoderContext.resetEncoderSignal();
    } 
    while (encoderContext.hasMoreCharacters()) {
      (new Encoder[6])[0] = aSCIIEncoder;
      (new Encoder[6])[1] = c40Encoder;
      (new Encoder[6])[2] = textEncoder;
      (new Encoder[6])[3] = x12Encoder;
      (new Encoder[6])[4] = edifactEncoder;
      (new Encoder[6])[5] = base256Encoder;
      (new Encoder[6])[i].encode(encoderContext);
      if (encoderContext.getNewEncoding() >= 0) {
        i = encoderContext.getNewEncoding();
        encoderContext.resetEncoderSignal();
      } 
    } 
    int k = encoderContext.getCodewordCount();
    encoderContext.updateSymbolInfo();
    int j = encoderContext.getSymbolInfo().getDataCapacity();
    if (k < j && i != 0 && i != 5 && i != 4)
      encoderContext.writeCodeword('þ'); 
    StringBuilder stringBuilder = encoderContext.getCodewords();
    if (stringBuilder.length() < j)
      stringBuilder.append(''); 
    while (stringBuilder.length() < j)
      stringBuilder.append(randomize253State(stringBuilder.length() + 1)); 
    return encoderContext.getCodewords().toString();
  }
  
  private static int findMinimums(float[] paramArrayOffloat, int[] paramArrayOfint, int paramInt, byte[] paramArrayOfbyte) {
    byte b = 0;
    int i;
    for (i = paramInt; b < 6; i = paramInt) {
      int j = (int)Math.ceil(paramArrayOffloat[b]);
      paramArrayOfint[b] = j;
      paramInt = i;
      if (i > j) {
        Arrays.fill(paramArrayOfbyte, (byte)0);
        paramInt = j;
      } 
      if (paramInt == j)
        paramArrayOfbyte[b] = (byte)(paramArrayOfbyte[b] + 1); 
      b++;
    } 
    return i;
  }
  
  private static int getMinimumCount(byte[] paramArrayOfbyte) {
    byte b = 0;
    int i = 0;
    while (b < 6) {
      i += paramArrayOfbyte[b];
      b++;
    } 
    return i;
  }
  
  static void illegalCharacter(char paramChar) {
    String str = Integer.toHexString(paramChar);
    str = "0000".substring(0, 4 - str.length()) + str;
    throw new IllegalArgumentException("Illegal character: " + paramChar + " (0x" + str + ')');
  }
  
  static boolean isDigit(char paramChar) {
    boolean bool;
    if (paramChar >= '0' && paramChar <= '9') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isExtendedASCII(char paramChar) {
    boolean bool;
    if (paramChar >= '' && paramChar <= 'ÿ') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isNativeC40(char paramChar) {
    return (paramChar == ' ' || (paramChar >= '0' && paramChar <= '9') || (paramChar >= 'A' && paramChar <= 'Z'));
  }
  
  static boolean isNativeEDIFACT(char paramChar) {
    boolean bool;
    if (paramChar >= ' ' && paramChar <= '^') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isNativeText(char paramChar) {
    return (paramChar == ' ' || (paramChar >= '0' && paramChar <= '9') || (paramChar >= 'a' && paramChar <= 'z'));
  }
  
  static boolean isNativeX12(char paramChar) {
    return (isX12TermSep(paramChar) || paramChar == ' ' || (paramChar >= '0' && paramChar <= '9') || (paramChar >= 'A' && paramChar <= 'Z'));
  }
  
  private static boolean isSpecialB256(char paramChar) {
    return false;
  }
  
  private static boolean isX12TermSep(char paramChar) {
    return (paramChar == '\r' || paramChar == '*' || paramChar == '>');
  }
  
  static int lookAheadTest(CharSequence paramCharSequence, int paramInt1, int paramInt2) {
    int i = lookAheadTestIntern(paramCharSequence, paramInt1, paramInt2);
    if (paramInt2 == 3 && i == 3) {
      paramInt2 = Math.min(paramInt1 + 3, paramCharSequence.length());
      while (paramInt1 < paramInt2) {
        if (!isNativeX12(paramCharSequence.charAt(paramInt1)))
          return 0; 
        paramInt1++;
      } 
    } else if (paramInt2 == 4 && i == 4) {
      paramInt2 = Math.min(paramInt1 + 4, paramCharSequence.length());
      while (paramInt1 < paramInt2) {
        if (!isNativeEDIFACT(paramCharSequence.charAt(paramInt1)))
          return 0; 
        paramInt1++;
      } 
    } 
    return i;
  }
  
  static int lookAheadTestIntern(CharSequence paramCharSequence, int paramInt1, int paramInt2) {
    float[] arrayOfFloat;
    if (paramInt1 >= paramCharSequence.length())
      return paramInt2; 
    int k = 2;
    byte b = 4;
    int i = 3;
    if (paramInt2 == 0) {
      arrayOfFloat = new float[6];
      arrayOfFloat[0] = 0.0F;
      arrayOfFloat[1] = 1.0F;
      arrayOfFloat[2] = 1.0F;
      arrayOfFloat[3] = 1.0F;
      arrayOfFloat[4] = 1.0F;
      arrayOfFloat[5] = 1.25F;
    } else {
      arrayOfFloat = new float[6];
      arrayOfFloat[0] = 1.0F;
      arrayOfFloat[1] = 2.0F;
      arrayOfFloat[2] = 2.0F;
      arrayOfFloat[3] = 2.0F;
      arrayOfFloat[4] = 2.0F;
      arrayOfFloat[5] = 2.25F;
      arrayOfFloat[paramInt2] = 0.0F;
    } 
    byte[] arrayOfByte = new byte[6];
    int[] arrayOfInt = new int[6];
    int j = 0;
    paramInt2 = k;
    while (true) {
      k = paramInt1 + j;
      if (k == paramCharSequence.length()) {
        Arrays.fill(arrayOfByte, (byte)0);
        Arrays.fill(arrayOfInt, 0);
        paramInt1 = findMinimums(arrayOfFloat, arrayOfInt, 2147483647, arrayOfByte);
        j = getMinimumCount(arrayOfByte);
        if (arrayOfInt[0] == paramInt1)
          return 0; 
        if (j == 1) {
          if (arrayOfByte[5] > 0)
            return 5; 
          if (arrayOfByte[b] > 0)
            return b; 
          if (arrayOfByte[paramInt2] > 0)
            return paramInt2; 
          if (arrayOfByte[i] > 0)
            return i; 
        } 
        return 1;
      } 
      char c = paramCharSequence.charAt(k);
      k = j + 1;
      if (isDigit(c)) {
        arrayOfFloat[0] = arrayOfFloat[0] + 0.5F;
      } else if (isExtendedASCII(c)) {
        float f = (float)Math.ceil(arrayOfFloat[0]);
        arrayOfFloat[0] = f;
        arrayOfFloat[0] = f + 2.0F;
      } else {
        float f = (float)Math.ceil(arrayOfFloat[0]);
        arrayOfFloat[0] = f;
        arrayOfFloat[0] = f + 1.0F;
      } 
      if (isNativeC40(c)) {
        arrayOfFloat[1] = arrayOfFloat[1] + 0.6666667F;
      } else if (isExtendedASCII(c)) {
        arrayOfFloat[1] = arrayOfFloat[1] + 2.6666667F;
      } else {
        arrayOfFloat[1] = arrayOfFloat[1] + 1.3333334F;
      } 
      if (isNativeText(c)) {
        arrayOfFloat[paramInt2] = arrayOfFloat[paramInt2] + 0.6666667F;
      } else if (isExtendedASCII(c)) {
        arrayOfFloat[paramInt2] = arrayOfFloat[paramInt2] + 2.6666667F;
      } else {
        arrayOfFloat[paramInt2] = arrayOfFloat[paramInt2] + 1.3333334F;
      } 
      if (isNativeX12(c)) {
        arrayOfFloat[i] = arrayOfFloat[i] + 0.6666667F;
      } else if (isExtendedASCII(c)) {
        arrayOfFloat[i] = arrayOfFloat[i] + 4.3333335F;
      } else {
        arrayOfFloat[i] = arrayOfFloat[i] + 3.3333333F;
      } 
      if (isNativeEDIFACT(c)) {
        arrayOfFloat[b] = arrayOfFloat[b] + 0.75F;
      } else if (isExtendedASCII(c)) {
        arrayOfFloat[b] = arrayOfFloat[b] + 4.25F;
      } else {
        arrayOfFloat[b] = arrayOfFloat[b] + 3.25F;
      } 
      if (isSpecialB256(c)) {
        arrayOfFloat[5] = arrayOfFloat[5] + 4.0F;
      } else {
        arrayOfFloat[5] = arrayOfFloat[5] + 1.0F;
      } 
      if (k >= b) {
        Arrays.fill(arrayOfByte, (byte)0);
        Arrays.fill(arrayOfInt, 0);
        findMinimums(arrayOfFloat, arrayOfInt, 2147483647, arrayOfByte);
        if (arrayOfInt[0] < min(arrayOfInt[5], arrayOfInt[1], arrayOfInt[paramInt2], arrayOfInt[i], arrayOfInt[b]))
          return 0; 
        paramInt2 = arrayOfInt[5];
        if (paramInt2 < arrayOfInt[0] || paramInt2 + 1 < min(arrayOfInt[1], arrayOfInt[2], arrayOfInt[3], arrayOfInt[b]))
          return 5; 
        if (arrayOfInt[b] + 1 < min(arrayOfInt[5], arrayOfInt[1], arrayOfInt[2], arrayOfInt[3], arrayOfInt[0]))
          return b; 
        if (arrayOfInt[2] + 1 < min(arrayOfInt[5], arrayOfInt[1], arrayOfInt[b], arrayOfInt[3], arrayOfInt[0]))
          return 2; 
        if (arrayOfInt[3] + 1 < min(arrayOfInt[5], arrayOfInt[1], arrayOfInt[4], arrayOfInt[2], arrayOfInt[0]))
          return 3; 
        int m = arrayOfInt[1];
        j = arrayOfInt[0];
        paramInt2 = arrayOfInt[5];
        b = 4;
        int n = arrayOfInt[4];
        i = 2;
        if (m + 1 < min(j, paramInt2, n, arrayOfInt[2])) {
          j = arrayOfInt[1];
          paramInt2 = arrayOfInt[3];
          if (j < paramInt2)
            return 1; 
          if (j == paramInt2) {
            for (paramInt1 = paramInt1 + k + 1; paramInt1 < paramCharSequence.length(); paramInt1++) {
              c = paramCharSequence.charAt(paramInt1);
              if (isX12TermSep(c))
                return 3; 
              if (!isNativeX12(c))
                break; 
            } 
            return 1;
          } 
        } 
        paramInt2 = 3;
      } else {
        j = i;
        i = paramInt2;
        paramInt2 = j;
      } 
      j = i;
      i = paramInt2;
      paramInt2 = j;
      j = k;
    } 
  }
  
  private static int min(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    return Math.min(paramInt1, Math.min(paramInt2, Math.min(paramInt3, paramInt4)));
  }
  
  private static int min(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    return Math.min(min(paramInt1, paramInt2, paramInt3, paramInt4), paramInt5);
  }
  
  private static char randomize253State(int paramInt) {
    int i = paramInt * 149 % 253;
    paramInt = i + 130;
    if (paramInt > 254)
      paramInt = i - 124; 
    return (char)paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\HighLevelEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */