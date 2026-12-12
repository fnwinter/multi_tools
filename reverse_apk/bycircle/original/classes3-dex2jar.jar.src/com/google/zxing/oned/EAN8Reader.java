package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.NotFoundException;
import com.google.zxing.common.BitArray;

public final class EAN8Reader extends UPCEANReader {
  private final int[] decodeMiddleCounters = new int[4];
  
  protected int decodeMiddle(BitArray paramBitArray, int[] paramArrayOfint, StringBuilder paramStringBuilder) throws NotFoundException {
    int[] arrayOfInt = this.decodeMiddleCounters;
    arrayOfInt[0] = 0;
    arrayOfInt[1] = 0;
    arrayOfInt[2] = 0;
    arrayOfInt[3] = 0;
    int j = paramBitArray.getSize();
    int i = paramArrayOfint[1];
    byte b;
    for (b = 0; b < 4 && i < j; b++) {
      paramStringBuilder.append((char)(decodeDigit(paramBitArray, arrayOfInt, i, L_PATTERNS) + 48));
      int k = arrayOfInt.length;
      for (byte b1 = 0; b1 < k; b1++)
        i += arrayOfInt[b1]; 
    } 
    i = findGuardPattern(paramBitArray, i, true, MIDDLE_PATTERN)[1];
    for (b = 0; b < 4 && i < j; b++) {
      paramStringBuilder.append((char)(decodeDigit(paramBitArray, arrayOfInt, i, L_PATTERNS) + 48));
      int k = arrayOfInt.length;
      for (byte b1 = 0; b1 < k; b1++)
        i += arrayOfInt[b1]; 
    } 
    return i;
  }
  
  BarcodeFormat getBarcodeFormat() {
    return BarcodeFormat.EAN_8;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\EAN8Reader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */