package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.NotFoundException;
import com.google.zxing.common.BitArray;

public final class EAN13Reader extends UPCEANReader {
  static final int[] FIRST_DIGIT_ENCODINGS = new int[] { 0, 11, 13, 14, 19, 25, 28, 21, 22, 26 };
  
  private final int[] decodeMiddleCounters = new int[4];
  
  private static void determineFirstDigit(StringBuilder paramStringBuilder, int paramInt) throws NotFoundException {
    for (byte b = 0; b < 10; b++) {
      if (paramInt == FIRST_DIGIT_ENCODINGS[b]) {
        paramStringBuilder.insert(0, (char)(b + 48));
        return;
      } 
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  protected int decodeMiddle(BitArray paramBitArray, int[] paramArrayOfint, StringBuilder paramStringBuilder) throws NotFoundException {
    int[] arrayOfInt = this.decodeMiddleCounters;
    arrayOfInt[0] = 0;
    arrayOfInt[1] = 0;
    arrayOfInt[2] = 0;
    arrayOfInt[3] = 0;
    int m = paramBitArray.getSize();
    int k = paramArrayOfint[1];
    int j = 0;
    int i;
    for (i = 0; j < 6 && k < m; i = n) {
      int i1 = decodeDigit(paramBitArray, arrayOfInt, k, L_AND_G_PATTERNS);
      paramStringBuilder.append((char)(i1 % 10 + 48));
      int i2 = arrayOfInt.length;
      int n;
      for (n = 0; n < i2; n++)
        k += arrayOfInt[n]; 
      n = i;
      if (i1 >= 10)
        n = i | 1 << 5 - j; 
      j++;
    } 
    determineFirstDigit(paramStringBuilder, i);
    j = findGuardPattern(paramBitArray, k, true, MIDDLE_PATTERN)[1];
    for (i = 0; i < 6 && j < m; i++) {
      paramStringBuilder.append((char)(decodeDigit(paramBitArray, arrayOfInt, j, L_PATTERNS) + 48));
      int n = arrayOfInt.length;
      for (k = 0; k < n; k++)
        j += arrayOfInt[k]; 
    } 
    return j;
  }
  
  BarcodeFormat getBarcodeFormat() {
    return BarcodeFormat.EAN_13;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\EAN13Reader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */