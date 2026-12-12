package com.google.zxing.datamatrix.encoder;

class C40Encoder implements Encoder {
  private int backtrackOneCharacter(EncoderContext paramEncoderContext, StringBuilder paramStringBuilder1, StringBuilder paramStringBuilder2, int paramInt) {
    int i = paramStringBuilder1.length();
    paramStringBuilder1.delete(i - paramInt, i);
    paramEncoderContext.pos--;
    paramInt = encodeChar(paramEncoderContext.getCurrentChar(), paramStringBuilder2);
    paramEncoderContext.resetSymbolInfo();
    return paramInt;
  }
  
  private static String encodeToCodewords(CharSequence paramCharSequence) {
    int i = paramCharSequence.charAt(0) * 1600 + paramCharSequence.charAt(1) * 40 + paramCharSequence.charAt(2) + 1;
    return new String(new char[] { (char)(i / 256), (char)(i % 256) });
  }
  
  static void writeNextTriplet(EncoderContext paramEncoderContext, StringBuilder paramStringBuilder) {
    paramEncoderContext.writeCodewords(encodeToCodewords(paramStringBuilder));
    paramStringBuilder.delete(0, 3);
  }
  
  public void encode(EncoderContext paramEncoderContext) {
    StringBuilder stringBuilder = new StringBuilder();
    while (paramEncoderContext.hasMoreCharacters()) {
      char c = paramEncoderContext.getCurrentChar();
      paramEncoderContext.pos++;
      int j = encodeChar(c, stringBuilder);
      int i = stringBuilder.length() / 3;
      i = paramEncoderContext.getCodewordCount() + i * 2;
      paramEncoderContext.updateSymbolInfo(i);
      int k = paramEncoderContext.getSymbolInfo().getDataCapacity() - i;
      if (!paramEncoderContext.hasMoreCharacters()) {
        StringBuilder stringBuilder1 = new StringBuilder();
        i = j;
        if (stringBuilder.length() % 3 == 2) {
          i = j;
          if (k != 2)
            i = backtrackOneCharacter(paramEncoderContext, stringBuilder, stringBuilder1, j); 
        } 
        while (stringBuilder.length() % 3 == 1 && (i > 3 || k != 1))
          i = backtrackOneCharacter(paramEncoderContext, stringBuilder, stringBuilder1, i); 
        break;
      } 
      if (stringBuilder.length() % 3 == 0 && HighLevelEncoder.lookAheadTest(paramEncoderContext.getMessage(), paramEncoderContext.pos, getEncodingMode()) != getEncodingMode()) {
        paramEncoderContext.signalEncoderChange(0);
        break;
      } 
    } 
    handleEOD(paramEncoderContext, stringBuilder);
  }
  
  int encodeChar(char paramChar, StringBuilder paramStringBuilder) {
    if (paramChar == ' ') {
      paramStringBuilder.append('\003');
      return 1;
    } 
    if (paramChar >= '0' && paramChar <= '9') {
      paramStringBuilder.append((char)(paramChar - 44));
      return 1;
    } 
    if (paramChar >= 'A' && paramChar <= 'Z') {
      paramStringBuilder.append((char)(paramChar - 51));
      return 1;
    } 
    if (paramChar < ' ') {
      paramStringBuilder.append(false);
      paramStringBuilder.append(paramChar);
      return 2;
    } 
    if (paramChar <= '/') {
      paramStringBuilder.append('\001');
      paramStringBuilder.append((char)(paramChar - 33));
      return 2;
    } 
    if (paramChar <= '@') {
      paramStringBuilder.append('\001');
      paramStringBuilder.append((char)(paramChar - 43));
      return 2;
    } 
    if (paramChar <= '_') {
      paramStringBuilder.append('\001');
      paramStringBuilder.append((char)(paramChar - 69));
      return 2;
    } 
    if (paramChar <= '') {
      paramStringBuilder.append('\002');
      paramStringBuilder.append((char)(paramChar - 96));
      return 2;
    } 
    paramStringBuilder.append("\001\036");
    return encodeChar((char)(paramChar - 128), paramStringBuilder) + 2;
  }
  
  void encodeMaximal(EncoderContext paramEncoderContext) {
    StringBuilder stringBuilder = new StringBuilder();
    int j = paramEncoderContext.pos;
    int k = 0;
    int i = 0;
    while (paramEncoderContext.hasMoreCharacters()) {
      char c = paramEncoderContext.getCurrentChar();
      paramEncoderContext.pos++;
      int m = encodeChar(c, stringBuilder);
      i = m;
      if (stringBuilder.length() % 3 == 0) {
        j = paramEncoderContext.pos;
        k = stringBuilder.length();
        i = m;
      } 
    } 
    if (k != stringBuilder.length()) {
      int m = stringBuilder.length() / 3;
      m = paramEncoderContext.getCodewordCount() + m * 2 + 1;
      paramEncoderContext.updateSymbolInfo(m);
      m = paramEncoderContext.getSymbolInfo().getDataCapacity() - m;
      int n = stringBuilder.length() % 3;
      if ((n == 2 && m != 2) || (n == 1 && (i > 3 || m != 1))) {
        stringBuilder.setLength(k);
        paramEncoderContext.pos = j;
      } 
    } 
    if (stringBuilder.length() > 0)
      paramEncoderContext.writeCodeword('æ'); 
    handleEOD(paramEncoderContext, stringBuilder);
  }
  
  public int getEncodingMode() {
    return 1;
  }
  
  void handleEOD(EncoderContext paramEncoderContext, StringBuilder paramStringBuilder) {
    int j = paramStringBuilder.length() / 3;
    int i = paramStringBuilder.length() % 3;
    j = paramEncoderContext.getCodewordCount() + j * 2;
    paramEncoderContext.updateSymbolInfo(j);
    j = paramEncoderContext.getSymbolInfo().getDataCapacity() - j;
    if (i == 2) {
      paramStringBuilder.append(false);
      while (paramStringBuilder.length() >= 3)
        writeNextTriplet(paramEncoderContext, paramStringBuilder); 
      if (paramEncoderContext.hasMoreCharacters())
        paramEncoderContext.writeCodeword('þ'); 
    } else if (j == 1 && i == 1) {
      while (paramStringBuilder.length() >= 3)
        writeNextTriplet(paramEncoderContext, paramStringBuilder); 
      if (paramEncoderContext.hasMoreCharacters())
        paramEncoderContext.writeCodeword('þ'); 
      paramEncoderContext.pos--;
    } else if (i == 0) {
      while (paramStringBuilder.length() >= 3)
        writeNextTriplet(paramEncoderContext, paramStringBuilder); 
      if (j > 0 || paramEncoderContext.hasMoreCharacters())
        paramEncoderContext.writeCodeword('þ'); 
    } else {
      throw new IllegalStateException("Unexpected case. Please report!");
    } 
    paramEncoderContext.signalEncoderChange(0);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\C40Encoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */