package com.google.zxing.common;

import com.google.zxing.Binarizer;
import com.google.zxing.LuminanceSource;
import com.google.zxing.NotFoundException;

public class GlobalHistogramBinarizer extends Binarizer {
  private static final byte[] EMPTY = new byte[0];
  
  private static final int LUMINANCE_BITS = 5;
  
  private static final int LUMINANCE_BUCKETS = 32;
  
  private static final int LUMINANCE_SHIFT = 3;
  
  private final int[] buckets = new int[32];
  
  private byte[] luminances = EMPTY;
  
  public GlobalHistogramBinarizer(LuminanceSource paramLuminanceSource) {
    super(paramLuminanceSource);
  }
  
  private static int estimateBlackPoint(int[] paramArrayOfint) throws NotFoundException {
    int i3 = paramArrayOfint.length;
    int i2 = 0;
    int k = 0;
    int i1 = 0;
    int j = i1;
    int i = j;
    int m = j;
    j = k;
    while (j < i3) {
      int i4 = paramArrayOfint[j];
      k = i1;
      if (i4 > i1) {
        i = j;
        k = i4;
      } 
      int i5 = m;
      if (i4 > m)
        i5 = i4; 
      j++;
      i1 = k;
      m = i5;
    } 
    j = 0;
    int n = 0;
    k = i2;
    while (k < i3) {
      i1 = k - i;
      int i4 = paramArrayOfint[k] * i1 * i1;
      i1 = n;
      if (i4 > n) {
        j = k;
        i1 = i4;
      } 
      k++;
      n = i1;
    } 
    if (i > j) {
      k = i;
    } else {
      k = j;
      j = i;
    } 
    if (k - j > i3 / 16) {
      i = k - 1;
      n = -1;
      int i4 = i;
      while (i > j) {
        i1 = i - j;
        i2 = i1 * i1 * (k - i) * (m - paramArrayOfint[i]);
        i1 = n;
        if (i2 > n) {
          i4 = i;
          i1 = i2;
        } 
        i--;
        n = i1;
      } 
      return i4 << 3;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private void initArrays(int paramInt) {
    if (this.luminances.length < paramInt)
      this.luminances = new byte[paramInt]; 
    for (paramInt = 0; paramInt < 32; paramInt++)
      this.buckets[paramInt] = 0; 
  }
  
  public Binarizer createBinarizer(LuminanceSource paramLuminanceSource) {
    return new GlobalHistogramBinarizer(paramLuminanceSource);
  }
  
  public BitMatrix getBlackMatrix() throws NotFoundException {
    LuminanceSource luminanceSource = getLuminanceSource();
    int i = luminanceSource.getWidth();
    int j = luminanceSource.getHeight();
    BitMatrix bitMatrix = new BitMatrix(i, j);
    initArrays(i);
    int[] arrayOfInt = this.buckets;
    byte b;
    for (b = 1; b < 5; b++) {
      byte[] arrayOfByte1 = luminanceSource.getRow(j * b / 5, this.luminances);
      int n = i * 4 / 5;
      for (int m = i / 5; m < n; m++) {
        int i1 = (arrayOfByte1[m] & 0xFF) >> 3;
        arrayOfInt[i1] = arrayOfInt[i1] + 1;
      } 
    } 
    int k = estimateBlackPoint(arrayOfInt);
    byte[] arrayOfByte = luminanceSource.getMatrix();
    for (b = 0; b < j; b++) {
      for (byte b1 = 0; b1 < i; b1++) {
        if ((arrayOfByte[b * i + b1] & 0xFF) < k)
          bitMatrix.set(b1, b); 
      } 
    } 
    return bitMatrix;
  }
  
  public BitArray getBlackRow(int paramInt, BitArray paramBitArray) throws NotFoundException {
    LuminanceSource luminanceSource = getLuminanceSource();
    int j = luminanceSource.getWidth();
    if (paramBitArray == null || paramBitArray.getSize() < j) {
      paramBitArray = new BitArray(j);
    } else {
      paramBitArray.clear();
    } 
    initArrays(j);
    byte[] arrayOfByte = luminanceSource.getRow(paramInt, this.luminances);
    int[] arrayOfInt = this.buckets;
    int i = 0;
    for (paramInt = 0; paramInt < j; paramInt++) {
      int m = (arrayOfByte[paramInt] & 0xFF) >> 3;
      arrayOfInt[m] = arrayOfInt[m] + 1;
    } 
    int k = estimateBlackPoint(arrayOfInt);
    if (j < 3) {
      for (paramInt = i; paramInt < j; paramInt++) {
        if ((arrayOfByte[paramInt] & 0xFF) < k)
          paramBitArray.set(paramInt); 
      } 
    } else {
      i = arrayOfByte[0];
      paramInt = arrayOfByte[1];
      int m = 1;
      i &= 0xFF;
      for (paramInt &= 0xFF; m < j - 1; paramInt = n) {
        int i1 = m + 1;
        int n = arrayOfByte[i1] & 0xFF;
        if ((paramInt * 4 - i - n) / 2 < k)
          paramBitArray.set(m); 
        i = paramInt;
        m = i1;
      } 
    } 
    return paramBitArray;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\GlobalHistogramBinarizer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */