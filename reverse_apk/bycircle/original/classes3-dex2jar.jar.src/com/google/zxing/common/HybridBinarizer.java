package com.google.zxing.common;

import com.google.zxing.Binarizer;
import com.google.zxing.LuminanceSource;
import com.google.zxing.NotFoundException;

public final class HybridBinarizer extends GlobalHistogramBinarizer {
  private static final int BLOCK_SIZE = 8;
  
  private static final int BLOCK_SIZE_MASK = 7;
  
  private static final int BLOCK_SIZE_POWER = 3;
  
  private static final int MINIMUM_DIMENSION = 40;
  
  private static final int MIN_DYNAMIC_RANGE = 24;
  
  private BitMatrix matrix;
  
  public HybridBinarizer(LuminanceSource paramLuminanceSource) {
    super(paramLuminanceSource);
  }
  
  private static int[][] calculateBlackPoints(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int i = paramInt4 - 8;
    int j = paramInt3 - 8;
    paramInt4 = 2;
    boolean bool = true;
    int[][] arrayOfInt = new int[paramInt2][paramInt1];
    for (byte b = 0; b < paramInt2; b++) {
      int k = b << 3;
      int m = k;
      if (k > i)
        m = i; 
      byte b1 = 0;
      while (b1 < paramInt1) {
        k = b1 << 3;
        paramInt4 = k;
        if (k > j)
          paramInt4 = j; 
        paramInt4 = m * paramInt3 + paramInt4;
        k = 0;
        int i1 = 0;
        int n = i1;
        int i2 = 255;
        while (k < 8) {
          int i3 = n;
          int i4 = 0;
          n = i1;
          i1 = i4;
          while (i1 < 8) {
            i4 = paramArrayOfbyte[paramInt4 + i1] & 0xFF;
            int i6 = n + i4;
            n = i2;
            if (i4 < i2)
              n = i4; 
            i2 = i3;
            if (i4 > i3)
              i2 = i4; 
            i1++;
            i3 = i2;
            i2 = n;
            n = i6;
          } 
          i4 = paramInt4;
          int i5 = k;
          i1 = n;
          if (i3 - i2 > 24) {
            i4 = k;
            int i6 = paramInt4;
            label52: while (true) {
              k = i4 + 1;
              paramInt4 = i6 + paramInt3;
              i4 = paramInt4;
              i5 = k;
              i1 = n;
              if (k < 8) {
                i5 = 0;
                i1 = n;
                while (true) {
                  i6 = paramInt4;
                  i4 = k;
                  n = i1;
                  if (i5 < 8) {
                    i1 += paramArrayOfbyte[paramInt4 + i5] & 0xFF;
                    i5++;
                    continue;
                  } 
                  continue label52;
                } 
              } 
              break;
            } 
          } 
          k = i5 + 1;
          paramInt4 = i4 + paramInt3;
          n = i3;
          bool = true;
        } 
        paramInt4 = i1 >> 6;
        if (n - i2 <= 24) {
          k = i2 / 2;
          paramInt4 = k;
          if (b > 0) {
            paramInt4 = k;
            if (b1 > 0) {
              int[] arrayOfInt1 = arrayOfInt[b - 1];
              paramInt4 = arrayOfInt1[b1];
              int[] arrayOfInt2 = arrayOfInt[b];
              n = b1 - 1;
              n = (paramInt4 + arrayOfInt2[n] * 2 + arrayOfInt1[n]) / 4;
              paramInt4 = k;
              if (i2 < n)
                paramInt4 = n; 
            } 
          } 
        } 
        arrayOfInt[b][b1] = paramInt4;
        b1++;
        paramInt4 = 2;
      } 
    } 
    return arrayOfInt;
  }
  
  private static void calculateThresholdForBlock(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int[][] paramArrayOfint, BitMatrix paramBitMatrix) {
    int j = paramInt4 - 8;
    int i = paramInt3 - 8;
    for (paramInt4 = 0; paramInt4 < paramInt2; paramInt4++) {
      int k = paramInt4 << 3;
      if (k > j)
        k = j; 
      int m = cap(paramInt4, paramInt2 - 3);
      for (byte b = 0; b < paramInt1; b++) {
        int n = b << 3;
        if (n > i)
          n = i; 
        int i2 = cap(b, paramInt1 - 3);
        byte b1 = -2;
        int i1 = 0;
        while (b1 <= 2) {
          int[] arrayOfInt = paramArrayOfint[m + b1];
          i1 += arrayOfInt[i2 - 2] + arrayOfInt[i2 - 1] + arrayOfInt[i2] + arrayOfInt[i2 + 1] + arrayOfInt[2 + i2];
          b1++;
        } 
        thresholdBlock(paramArrayOfbyte, n, k, i1 / 25, paramInt3, paramBitMatrix);
      } 
    } 
  }
  
  private static int cap(int paramInt1, int paramInt2) {
    byte b = 2;
    if (paramInt1 < 2) {
      paramInt1 = b;
    } else {
      paramInt1 = Math.min(paramInt1, paramInt2);
    } 
    return paramInt1;
  }
  
  private static void thresholdBlock(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4, BitMatrix paramBitMatrix) {
    int i = paramInt2 * paramInt4 + paramInt1;
    byte b = 0;
    while (b < 8) {
      for (byte b1 = 0; b1 < 8; b1++) {
        if ((paramArrayOfbyte[i + b1] & 0xFF) <= paramInt3)
          paramBitMatrix.set(paramInt1 + b1, paramInt2 + b); 
      } 
      b++;
      i += paramInt4;
    } 
  }
  
  public Binarizer createBinarizer(LuminanceSource paramLuminanceSource) {
    return new HybridBinarizer(paramLuminanceSource);
  }
  
  public BitMatrix getBlackMatrix() throws NotFoundException {
    BitMatrix bitMatrix = this.matrix;
    if (bitMatrix != null)
      return bitMatrix; 
    LuminanceSource luminanceSource = getLuminanceSource();
    int j = luminanceSource.getWidth();
    int i = luminanceSource.getHeight();
    if (j >= 40 && i >= 40) {
      byte[] arrayOfByte = luminanceSource.getMatrix();
      int m = j >> 3;
      int k = m;
      if ((j & 0x7) != 0)
        k = m + 1; 
      int n = i >> 3;
      m = n;
      if ((i & 0x7) != 0)
        m = n + 1; 
      int[][] arrayOfInt = calculateBlackPoints(arrayOfByte, k, m, j, i);
      BitMatrix bitMatrix1 = new BitMatrix(j, i);
      calculateThresholdForBlock(arrayOfByte, k, m, j, i, arrayOfInt, bitMatrix1);
      this.matrix = bitMatrix1;
    } else {
      this.matrix = super.getBlackMatrix();
    } 
    return this.matrix;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\HybridBinarizer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */