package com.google.zxing.pdf417.decoder;

import com.google.zxing.common.detector.MathUtils;
import com.google.zxing.pdf417.PDF417Common;

final class PDF417CodewordDecoder {
  private static final float[][] RATIOS_TABLE;
  
  static {
    int i = PDF417Common.SYMBOL_TABLE.length;
    RATIOS_TABLE = new float[i][8];
    for (i = 0; i < PDF417Common.SYMBOL_TABLE.length; i++) {
      int k = PDF417Common.SYMBOL_TABLE[i];
      int j = k & 0x1;
      byte b = 0;
      while (b < 8) {
        float f = 0.0F;
        while (true) {
          int m = k & 0x1;
          if (m == j) {
            f++;
            k >>= 1;
            continue;
          } 
          RATIOS_TABLE[i][7 - b] = f / 17.0F;
          b++;
          j = m;
        } 
      } 
    } 
  }
  
  private static int getBitValue(int[] paramArrayOfint) {
    long l = 0L;
    for (byte b = 0; b < paramArrayOfint.length; b++) {
      for (byte b1 = 0; b1 < paramArrayOfint[b]; b1++) {
        boolean bool = true;
        if (b % 2 != 0)
          bool = false; 
        l = l << 1L | bool;
      } 
    } 
    return (int)l;
  }
  
  private static int getClosestDecodedValue(int[] paramArrayOfint) {
    int i = MathUtils.sum(paramArrayOfint);
    float[] arrayOfFloat = new float[8];
    if (i > 1)
      for (byte b1 = 0; b1 < 8; b1++)
        arrayOfFloat[b1] = paramArrayOfint[b1] / i;  
    float f = Float.MAX_VALUE;
    i = -1;
    byte b = 0;
    while (true) {
      float[][] arrayOfFloat1 = RATIOS_TABLE;
      if (b < arrayOfFloat1.length) {
        float f1;
        float[] arrayOfFloat2 = arrayOfFloat1[b];
        float f2 = 0.0F;
        byte b1 = 0;
        while (true) {
          f1 = f2;
          if (b1 < 8) {
            f1 = arrayOfFloat2[b1] - arrayOfFloat[b1];
            f1 = f2 + f1 * f1;
            if (f1 >= f)
              break; 
            b1++;
            f2 = f1;
            continue;
          } 
          break;
        } 
        f2 = f;
        if (f1 < f) {
          i = PDF417Common.SYMBOL_TABLE[b];
          f2 = f1;
        } 
        b++;
        f = f2;
        continue;
      } 
      return i;
    } 
  }
  
  private static int getDecodedCodewordValue(int[] paramArrayOfint) {
    int j = getBitValue(paramArrayOfint);
    int i = j;
    if (PDF417Common.getCodeword(j) == -1)
      i = -1; 
    return i;
  }
  
  static int getDecodedValue(int[] paramArrayOfint) {
    int i = getDecodedCodewordValue(sampleBitCounts(paramArrayOfint));
    return (i != -1) ? i : getClosestDecodedValue(paramArrayOfint);
  }
  
  private static int[] sampleBitCounts(int[] paramArrayOfint) {
    float f = MathUtils.sum(paramArrayOfint);
    int[] arrayOfInt = new int[8];
    byte b = 0;
    int j = 0;
    int i;
    for (i = 0; b < 17; i = k) {
      float f2 = f / 34.0F;
      float f1 = b * f / 17.0F;
      int n = paramArrayOfint[i];
      int m = j;
      int k = i;
      if ((j + n) <= f2 + f1) {
        m = j + n;
        k = i + 1;
      } 
      arrayOfInt[k] = arrayOfInt[k] + 1;
      b++;
      j = m;
    } 
    return arrayOfInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\PDF417CodewordDecoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */