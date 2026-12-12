package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import java.util.Collection;
import java.util.Collections;

public class Code93Writer extends OneDimensionalCodeWriter {
  private static int appendPattern(boolean[] paramArrayOfboolean, int paramInt1, int paramInt2) {
    for (byte b = 0; b < 9; b++) {
      boolean bool = true;
      if ((1 << 8 - b & paramInt2) == 0)
        bool = false; 
      paramArrayOfboolean[paramInt1 + b] = bool;
    } 
    return 9;
  }
  
  @Deprecated
  protected static int appendPattern(boolean[] paramArrayOfboolean, int paramInt, int[] paramArrayOfint, boolean paramBoolean) {
    int i = paramArrayOfint.length;
    byte b = 0;
    while (b < i) {
      if (paramArrayOfint[b] != 0) {
        paramBoolean = true;
      } else {
        paramBoolean = false;
      } 
      paramArrayOfboolean[paramInt] = paramBoolean;
      b++;
      paramInt++;
    } 
    return 9;
  }
  
  private static int computeChecksumIndex(String paramString, int paramInt) {
    int j = paramString.length() - 1;
    int k = 0;
    int i = 1;
    while (j >= 0) {
      k += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*".indexOf(paramString.charAt(j)) * i;
      int m = i + 1;
      i = m;
      if (m > paramInt)
        i = 1; 
      j--;
    } 
    return k % 47;
  }
  
  static String convertToExtended(String paramString) {
    int i = paramString.length();
    StringBuilder stringBuilder = new StringBuilder(i * 2);
    for (byte b = 0; b < i; b++) {
      char c = paramString.charAt(b);
      if (c == '\000') {
        stringBuilder.append("bU");
      } else if (c <= '\032') {
        stringBuilder.append('a');
        stringBuilder.append((char)(c + 64));
      } else if (c <= '\037') {
        stringBuilder.append('b');
        stringBuilder.append((char)(c + 38));
      } else if (c == ' ' || c == '$' || c == '%' || c == '+') {
        stringBuilder.append(c);
      } else if (c <= ',') {
        stringBuilder.append('c');
        stringBuilder.append((char)(c + 32));
      } else if (c <= '9') {
        stringBuilder.append(c);
      } else if (c == ':') {
        stringBuilder.append("cZ");
      } else if (c <= '?') {
        stringBuilder.append('b');
        stringBuilder.append((char)(c + 11));
      } else if (c == '@') {
        stringBuilder.append("bV");
      } else if (c <= 'Z') {
        stringBuilder.append(c);
      } else if (c <= '_') {
        stringBuilder.append('b');
        stringBuilder.append((char)(c - 16));
      } else if (c == '`') {
        stringBuilder.append("bW");
      } else if (c <= 'z') {
        stringBuilder.append('d');
        stringBuilder.append((char)(c - 32));
      } else if (c <= '') {
        stringBuilder.append('b');
        stringBuilder.append((char)(c - 43));
      } else {
        throw new IllegalArgumentException("Requested content contains a non-encodable character: '" + c + "'");
      } 
    } 
    return stringBuilder.toString();
  }
  
  public boolean[] encode(String paramString) {
    String str = convertToExtended(paramString);
    int i = str.length();
    if (i <= 80) {
      boolean[] arrayOfBoolean = new boolean[(str.length() + 4) * 9 + 1];
      int k = Code93Reader.ASTERISK_ENCODING;
      int j = 0;
      k = appendPattern(arrayOfBoolean, 0, k);
      while (j < i) {
        int m = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*".indexOf(str.charAt(j));
        k += appendPattern(arrayOfBoolean, k, Code93Reader.CHARACTER_ENCODINGS[m]);
        j++;
      } 
      j = computeChecksumIndex(str, 20);
      k += appendPattern(arrayOfBoolean, k, Code93Reader.CHARACTER_ENCODINGS[j]);
      j = computeChecksumIndex(str + "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*".charAt(j), 15);
      j = k + appendPattern(arrayOfBoolean, k, Code93Reader.CHARACTER_ENCODINGS[j]);
      arrayOfBoolean[j + appendPattern(arrayOfBoolean, j, Code93Reader.ASTERISK_ENCODING)] = true;
      return arrayOfBoolean;
    } 
    throw new IllegalArgumentException("Requested contents should be less than 80 digits long after converting to extended encoding, but got " + i);
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.CODE_93);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\Code93Writer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */