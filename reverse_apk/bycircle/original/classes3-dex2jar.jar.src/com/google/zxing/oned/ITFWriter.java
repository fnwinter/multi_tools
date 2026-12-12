package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import java.util.Collection;
import java.util.Collections;

public final class ITFWriter extends OneDimensionalCodeWriter {
  private static final int[] END_PATTERN;
  
  private static final int N = 1;
  
  private static final int[][] PATTERNS;
  
  private static final int[] START_PATTERN = new int[] { 1, 1, 1, 1 };
  
  private static final int W = 3;
  
  static {
    END_PATTERN = new int[] { 3, 1, 1 };
    PATTERNS = new int[][] { { 1, 1, 3, 3, 1 }, { 3, 1, 1, 1, 3 }, { 1, 3, 1, 1, 3 }, { 3, 3, 1, 1, 1 }, { 1, 1, 3, 1, 3 }, { 3, 1, 3, 1, 1 }, { 1, 3, 3, 1, 1 }, { 1, 1, 1, 3, 3 }, { 3, 1, 1, 3, 1 }, { 1, 3, 1, 3, 1 } };
  }
  
  public boolean[] encode(String paramString) {
    int i = paramString.length();
    if (i % 2 == 0) {
      if (i <= 80) {
        checkNumeric(paramString);
        boolean[] arrayOfBoolean = new boolean[i * 9 + 9];
        int j = appendPattern(arrayOfBoolean, 0, START_PATTERN, true);
        for (byte b = 0; b < i; b += 2) {
          int k = Character.digit(paramString.charAt(b), 10);
          int m = Character.digit(paramString.charAt(b + 1), 10);
          int[] arrayOfInt = new int[10];
          for (byte b1 = 0; b1 < 5; b1++) {
            int n = b1 * 2;
            int[][] arrayOfInt1 = PATTERNS;
            arrayOfInt[n] = arrayOfInt1[k][b1];
            arrayOfInt[n + 1] = arrayOfInt1[m][b1];
          } 
          j += appendPattern(arrayOfBoolean, j, arrayOfInt, true);
        } 
        appendPattern(arrayOfBoolean, j, END_PATTERN, true);
        return arrayOfBoolean;
      } 
      throw new IllegalArgumentException("Requested contents should be less than 80 digits long, but got " + i);
    } 
    throw new IllegalArgumentException("The length of the input should be even");
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.ITF);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\ITFWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */