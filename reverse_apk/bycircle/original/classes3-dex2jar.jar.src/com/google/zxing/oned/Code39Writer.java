package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import java.util.Collection;
import java.util.Collections;

public final class Code39Writer extends OneDimensionalCodeWriter {
  private static void toIntArray(int paramInt, int[] paramArrayOfint) {
    for (byte b = 0; b < 9; b++) {
      byte b1 = 1;
      if ((1 << 8 - b & paramInt) != 0)
        b1 = 2; 
      paramArrayOfint[b] = b1;
    } 
  }
  
  private static String tryToConvertToExtendedMode(String paramString) {
    int i = paramString.length();
    StringBuilder stringBuilder = new StringBuilder();
    for (byte b = 0; b < i; b++) {
      char c = paramString.charAt(b);
      if (c != '\000') {
        if (c != ' ')
          if (c != '@') {
            if (c != '`') {
              if (c != '-' && c != '.') {
                if (c <= '\032') {
                  stringBuilder.append('$');
                  stringBuilder.append((char)(c + 64));
                } else if (c < ' ') {
                  stringBuilder.append('%');
                  stringBuilder.append((char)(c + 38));
                } else if (c <= ',' || c == '/' || c == ':') {
                  stringBuilder.append('/');
                  stringBuilder.append((char)(c + 32));
                } else if (c <= '9') {
                  stringBuilder.append(c);
                } else if (c <= '?') {
                  stringBuilder.append('%');
                  stringBuilder.append((char)(c + 11));
                } else if (c <= 'Z') {
                  stringBuilder.append(c);
                } else if (c <= '_') {
                  stringBuilder.append('%');
                  stringBuilder.append((char)(c - 16));
                } else if (c <= 'z') {
                  stringBuilder.append('+');
                  stringBuilder.append((char)(c - 32));
                } else if (c <= '') {
                  stringBuilder.append('%');
                  stringBuilder.append((char)(c - 43));
                } else {
                  throw new IllegalArgumentException("Requested content contains a non-encodable character: '" + paramString.charAt(b) + "'");
                } 
                continue;
              } 
            } else {
              stringBuilder.append("%W");
              continue;
            } 
          } else {
            stringBuilder.append("%V");
            continue;
          }  
        stringBuilder.append(c);
        continue;
      } 
      stringBuilder.append("%U");
      continue;
    } 
    return stringBuilder.toString();
  }
  
  public boolean[] encode(String paramString) {
    int i = paramString.length();
    if (i <= 80) {
      int j;
      String str;
      int k = 0;
      while (true) {
        j = i;
        str = paramString;
        if (k < i) {
          if ("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%".indexOf(paramString.charAt(k)) < 0) {
            str = tryToConvertToExtendedMode(paramString);
            j = str.length();
            if (j <= 80)
              break; 
            throw new IllegalArgumentException("Requested contents should be less than 80 digits long, but got " + j + " (extended full ASCII mode)");
          } 
          k++;
          continue;
        } 
        break;
      } 
      int[] arrayOfInt1 = new int[9];
      boolean[] arrayOfBoolean = new boolean[j * 13 + 25];
      toIntArray(148, arrayOfInt1);
      k = appendPattern(arrayOfBoolean, 0, arrayOfInt1, true);
      int[] arrayOfInt2 = new int[1];
      arrayOfInt2[0] = 1;
      i = k + appendPattern(arrayOfBoolean, k, arrayOfInt2, false);
      for (k = 0; k < j; k++) {
        int m = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%".indexOf(str.charAt(k));
        toIntArray(Code39Reader.CHARACTER_ENCODINGS[m], arrayOfInt1);
        i += appendPattern(arrayOfBoolean, i, arrayOfInt1, true);
        i += appendPattern(arrayOfBoolean, i, arrayOfInt2, false);
      } 
      toIntArray(148, arrayOfInt1);
      appendPattern(arrayOfBoolean, i, arrayOfInt1, true);
      return arrayOfBoolean;
    } 
    throw new IllegalArgumentException("Requested contents should be less than 80 digits long, but got " + i);
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.CODE_39);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\Code39Writer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */