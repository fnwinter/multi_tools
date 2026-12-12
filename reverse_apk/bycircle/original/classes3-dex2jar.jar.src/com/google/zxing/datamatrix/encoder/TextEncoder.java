package com.google.zxing.datamatrix.encoder;

final class TextEncoder extends C40Encoder {
  int encodeChar(char paramChar, StringBuilder paramStringBuilder) {
    if (paramChar == ' ') {
      paramStringBuilder.append('\003');
      return 1;
    } 
    if (paramChar >= '0' && paramChar <= '9') {
      paramStringBuilder.append((char)(paramChar - 44));
      return 1;
    } 
    if (paramChar >= 'a' && paramChar <= 'z') {
      paramStringBuilder.append((char)(paramChar - 83));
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
    if (paramChar >= '[' && paramChar <= '_') {
      paramStringBuilder.append('\001');
      paramStringBuilder.append((char)(paramChar - 69));
      return 2;
    } 
    if (paramChar == '`') {
      paramStringBuilder.append('\002');
      paramStringBuilder.append(false);
      return 2;
    } 
    if (paramChar <= 'Z') {
      paramStringBuilder.append('\002');
      paramStringBuilder.append((char)(paramChar - 64));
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
  
  public int getEncodingMode() {
    return 2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\TextEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */