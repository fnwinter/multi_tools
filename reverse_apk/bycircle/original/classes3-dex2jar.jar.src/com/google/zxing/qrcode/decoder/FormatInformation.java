package com.google.zxing.qrcode.decoder;

final class FormatInformation {
  private static final int[][] FORMAT_INFO_DECODE_LOOKUP;
  
  private static final int FORMAT_INFO_MASK_QR = 21522;
  
  private final byte dataMask;
  
  private final ErrorCorrectionLevel errorCorrectionLevel;
  
  static {
    int[] arrayOfInt10 = { 21522, 0 };
    int[] arrayOfInt11 = { 20773, 1 };
    int[] arrayOfInt14 = { 24188, 2 };
    int[] arrayOfInt1 = { 16590, 5 };
    int[] arrayOfInt4 = { 19104, 7 };
    int[] arrayOfInt12 = { 30877, 11 };
    int[] arrayOfInt13 = { 26159, 12 };
    int[] arrayOfInt7 = { 5054, 17 };
    int[] arrayOfInt2 = { 6608, 19 };
    int[] arrayOfInt8 = { 3340, 22 };
    int[] arrayOfInt3 = { 13663, 24 };
    int[] arrayOfInt6 = { 14854, 27 };
    int[] arrayOfInt5 = { 11994, 30 };
    int[] arrayOfInt9 = { 11245, 31 };
    FORMAT_INFO_DECODE_LOOKUP = new int[][] { 
        arrayOfInt10, arrayOfInt11, arrayOfInt14, { 23371, 3 }, { 17913, 4 }, arrayOfInt1, { 20375, 6 }, arrayOfInt4, { 30660, 8 }, { 29427, 9 }, 
        { 32170, 10 }, arrayOfInt12, arrayOfInt13, { 25368, 13 }, { 27713, 14 }, { 26998, 15 }, { 5769, 16 }, arrayOfInt7, { 7399, 18 }, arrayOfInt2, 
        { 1890, 20 }, { 597, 21 }, arrayOfInt8, { 2107, 23 }, arrayOfInt3, { 12392, 25 }, { 16177, 26 }, arrayOfInt6, { 9396, 28 }, { 8579, 29 }, 
        arrayOfInt5, arrayOfInt9 };
  }
  
  private FormatInformation(int paramInt) {
    this.errorCorrectionLevel = ErrorCorrectionLevel.forBits(paramInt >> 3 & 0x3);
    this.dataMask = (byte)(paramInt & 0x7);
  }
  
  static FormatInformation decodeFormatInformation(int paramInt1, int paramInt2) {
    FormatInformation formatInformation = doDecodeFormatInformation(paramInt1, paramInt2);
    return (formatInformation != null) ? formatInformation : doDecodeFormatInformation(paramInt1 ^ 0x5412, paramInt2 ^ 0x5412);
  }
  
  private static FormatInformation doDecodeFormatInformation(int paramInt1, int paramInt2) {
    int[][] arrayOfInt = FORMAT_INFO_DECODE_LOOKUP;
    int k = arrayOfInt.length;
    int j = Integer.MAX_VALUE;
    byte b = 0;
    int i;
    for (i = 0; b < k; i = n) {
      int[] arrayOfInt1 = arrayOfInt[b];
      int i1 = arrayOfInt1[0];
      if (i1 == paramInt1 || i1 == paramInt2)
        return new FormatInformation(arrayOfInt1[1]); 
      int n = numBitsDiffering(paramInt1, i1);
      int m = j;
      if (n < j) {
        i = arrayOfInt1[1];
        m = n;
      } 
      j = m;
      n = i;
      if (paramInt1 != paramInt2) {
        i1 = numBitsDiffering(paramInt2, i1);
        j = m;
        n = i;
        if (i1 < m) {
          n = arrayOfInt1[1];
          j = i1;
        } 
      } 
      b++;
    } 
    return (j <= 3) ? new FormatInformation(i) : null;
  }
  
  static int numBitsDiffering(int paramInt1, int paramInt2) {
    return Integer.bitCount(paramInt1 ^ paramInt2);
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof FormatInformation;
    boolean bool1 = false;
    if (!bool)
      return false; 
    paramObject = paramObject;
    bool = bool1;
    if (this.errorCorrectionLevel == ((FormatInformation)paramObject).errorCorrectionLevel) {
      bool = bool1;
      if (this.dataMask == ((FormatInformation)paramObject).dataMask)
        bool = true; 
    } 
    return bool;
  }
  
  byte getDataMask() {
    return this.dataMask;
  }
  
  ErrorCorrectionLevel getErrorCorrectionLevel() {
    return this.errorCorrectionLevel;
  }
  
  public int hashCode() {
    return this.errorCorrectionLevel.ordinal() << 3 | this.dataMask;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\FormatInformation.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */