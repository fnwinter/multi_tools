package com.google.zxing.qrcode.decoder;

import com.google.zxing.common.BitMatrix;

enum DataMask {
  DATA_MASK_000, DATA_MASK_001, DATA_MASK_010, DATA_MASK_011, DATA_MASK_100, DATA_MASK_101, DATA_MASK_110, DATA_MASK_111;
  
  private static final DataMask[] $VALUES;
  
  static {
    null 3 = new null("DATA_MASK_000", 0);
    DATA_MASK_000 = 3;
    null 4 = new null("DATA_MASK_001", 1);
    DATA_MASK_001 = 4;
    null  = new null("DATA_MASK_010", 2);
    DATA_MASK_010 = ;
    null 5 = new null("DATA_MASK_011", 3);
    DATA_MASK_011 = 5;
    null 7 = new null("DATA_MASK_100", 4);
    DATA_MASK_100 = 7;
    null 2 = new null("DATA_MASK_101", 5);
    DATA_MASK_101 = 2;
    null 1 = new null("DATA_MASK_110", 6);
    DATA_MASK_110 = 1;
    null 6 = new null("DATA_MASK_111", 7);
    DATA_MASK_111 = 6;
    $VALUES = new DataMask[] { 3, 4, , 5, 7, 2, 1, 6 };
  }
  
  abstract boolean isMasked(int paramInt1, int paramInt2);
  
  final void unmaskBitMatrix(BitMatrix paramBitMatrix, int paramInt) {
    for (byte b = 0; b < paramInt; b++) {
      for (byte b1 = 0; b1 < paramInt; b1++) {
        if (isMasked(b, b1))
          paramBitMatrix.flip(b1, b); 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\DataMask.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */