package com.google.zxing.datamatrix.encoder;

final class Base256Encoder implements Encoder {
  private static char randomize255State(char paramChar, int paramInt) {
    int i = paramChar + paramInt * 149 % 255 + 1;
    return (i <= 255) ? (char)i : (char)(i - 256);
  }
  
  public void encode(EncoderContext paramEncoderContext) {
    StringBuilder stringBuilder = new StringBuilder();
    boolean bool = false;
    stringBuilder.append(false);
    while (paramEncoderContext.hasMoreCharacters()) {
      stringBuilder.append(paramEncoderContext.getCurrentChar());
      paramEncoderContext.pos++;
      if (HighLevelEncoder.lookAheadTest(paramEncoderContext.getMessage(), paramEncoderContext.pos, getEncodingMode()) != getEncodingMode()) {
        paramEncoderContext.signalEncoderChange(0);
        break;
      } 
    } 
    int j = stringBuilder.length() - 1;
    int i = paramEncoderContext.getCodewordCount() + j + 1;
    paramEncoderContext.updateSymbolInfo(i);
    if (paramEncoderContext.getSymbolInfo().getDataCapacity() - i > 0) {
      i = 1;
    } else {
      i = 0;
    } 
    if (paramEncoderContext.hasMoreCharacters() || i != 0)
      if (j <= 249) {
        stringBuilder.setCharAt(0, (char)j);
      } else if (j <= 1555) {
        stringBuilder.setCharAt(0, (char)(j / 250 + 249));
        stringBuilder.insert(1, (char)(j % 250));
      } else {
        throw new IllegalStateException("Message length not in valid ranges: " + j);
      }  
    j = stringBuilder.length();
    for (i = bool; i < j; i++)
      paramEncoderContext.writeCodeword(randomize255State(stringBuilder.charAt(i), paramEncoderContext.getCodewordCount() + 1)); 
  }
  
  public int getEncodingMode() {
    return 5;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\Base256Encoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */