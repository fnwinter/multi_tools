package com.google.zxing.datamatrix.encoder;

final class EdifactEncoder implements Encoder {
  private static void encodeChar(char paramChar, StringBuilder paramStringBuilder) {
    if (paramChar >= ' ' && paramChar <= '?') {
      paramStringBuilder.append(paramChar);
    } else if (paramChar >= '@' && paramChar <= '^') {
      paramStringBuilder.append((char)(paramChar - 64));
    } else {
      HighLevelEncoder.illegalCharacter(paramChar);
    } 
  }
  
  private static String encodeToCodewords(CharSequence paramCharSequence) {
    int i = paramCharSequence.length();
    if (i != 0) {
      byte b;
      char c = Character.MIN_VALUE;
      char c4 = paramCharSequence.charAt(0);
      if (i >= 2) {
        j = paramCharSequence.charAt(1);
      } else {
        j = 0;
      } 
      if (i >= 3) {
        b = paramCharSequence.charAt(2);
      } else {
        b = 0;
      } 
      if (i >= 4)
        c = paramCharSequence.charAt(3); 
      int j = (c4 << 18) + (j << 12) + (b << 6) + c;
      char c2 = (char)(j >> 16 & 0xFF);
      char c1 = (char)(j >> 8 & 0xFF);
      char c3 = (char)(j & 0xFF);
      paramCharSequence = new StringBuilder(3);
      paramCharSequence.append(c2);
      if (i >= 2)
        paramCharSequence.append(c1); 
      if (i >= 3)
        paramCharSequence.append(c3); 
      return paramCharSequence.toString();
    } 
    throw new IllegalStateException("StringBuilder must not be empty");
  }
  
  private static void handleEOD(EncoderContext paramEncoderContext, CharSequence paramCharSequence) {
    try {
      int i = paramCharSequence.length();
      if (i == 0)
        return; 
      boolean bool = true;
      if (i == 1) {
        paramEncoderContext.updateSymbolInfo();
        int k = paramEncoderContext.getSymbolInfo().getDataCapacity() - paramEncoderContext.getCodewordCount();
        int m = paramEncoderContext.getRemainingCharacters();
        int j = k;
        if (m > k) {
          paramEncoderContext.updateSymbolInfo(paramEncoderContext.getCodewordCount() + 1);
          k = paramEncoderContext.getSymbolInfo().getDataCapacity();
          j = paramEncoderContext.getCodewordCount();
          j = k - j;
        } 
        if (m <= j && j <= 2)
          return; 
      } 
      if (i <= 4) {
        boolean bool1;
        int j = i - 1;
        paramCharSequence = encodeToCodewords(paramCharSequence);
        if (!paramEncoderContext.hasMoreCharacters() && j <= 2) {
          bool1 = bool;
        } else {
          bool1 = false;
        } 
        bool = bool1;
        if (j <= 2) {
          paramEncoderContext.updateSymbolInfo(paramEncoderContext.getCodewordCount() + j);
          bool = bool1;
          if (paramEncoderContext.getSymbolInfo().getDataCapacity() - paramEncoderContext.getCodewordCount() >= 3) {
            paramEncoderContext.updateSymbolInfo(paramEncoderContext.getCodewordCount() + paramCharSequence.length());
            bool = false;
          } 
        } 
        if (bool) {
          paramEncoderContext.resetSymbolInfo();
          paramEncoderContext.pos -= j;
        } else {
          paramEncoderContext.writeCodewords((String)paramCharSequence);
        } 
        return;
      } 
      IllegalStateException illegalStateException = new IllegalStateException();
      this("Count must not exceed 4");
      throw illegalStateException;
    } finally {
      paramEncoderContext.signalEncoderChange(0);
    } 
  }
  
  public void encode(EncoderContext paramEncoderContext) {
    StringBuilder stringBuilder = new StringBuilder();
    while (paramEncoderContext.hasMoreCharacters()) {
      encodeChar(paramEncoderContext.getCurrentChar(), stringBuilder);
      paramEncoderContext.pos++;
      if (stringBuilder.length() >= 4) {
        paramEncoderContext.writeCodewords(encodeToCodewords(stringBuilder));
        stringBuilder.delete(0, 4);
        if (HighLevelEncoder.lookAheadTest(paramEncoderContext.getMessage(), paramEncoderContext.pos, getEncodingMode()) != getEncodingMode()) {
          paramEncoderContext.signalEncoderChange(0);
          break;
        } 
      } 
    } 
    stringBuilder.append('\037');
    handleEOD(paramEncoderContext, stringBuilder);
  }
  
  public int getEncodingMode() {
    return 4;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\EdifactEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */