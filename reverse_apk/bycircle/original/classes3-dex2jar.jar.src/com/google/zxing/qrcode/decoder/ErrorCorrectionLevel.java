package com.google.zxing.qrcode.decoder;

public enum ErrorCorrectionLevel {
  H, L, M, Q;
  
  private static final ErrorCorrectionLevel[] $VALUES;
  
  private static final ErrorCorrectionLevel[] FOR_BITS;
  
  private final int bits;
  
  static {
    ErrorCorrectionLevel errorCorrectionLevel2 = new ErrorCorrectionLevel("L", 0, 1);
    L = errorCorrectionLevel2;
    ErrorCorrectionLevel errorCorrectionLevel4 = new ErrorCorrectionLevel("M", 1, 0);
    M = errorCorrectionLevel4;
    ErrorCorrectionLevel errorCorrectionLevel3 = new ErrorCorrectionLevel("Q", 2, 3);
    Q = errorCorrectionLevel3;
    ErrorCorrectionLevel errorCorrectionLevel1 = new ErrorCorrectionLevel("H", 3, 2);
    H = errorCorrectionLevel1;
    $VALUES = new ErrorCorrectionLevel[] { errorCorrectionLevel2, errorCorrectionLevel4, errorCorrectionLevel3, errorCorrectionLevel1 };
    FOR_BITS = new ErrorCorrectionLevel[] { errorCorrectionLevel4, errorCorrectionLevel2, errorCorrectionLevel1, errorCorrectionLevel3 };
  }
  
  ErrorCorrectionLevel(int paramInt1) {
    this.bits = paramInt1;
  }
  
  public static ErrorCorrectionLevel forBits(int paramInt) {
    if (paramInt >= 0) {
      ErrorCorrectionLevel[] arrayOfErrorCorrectionLevel = FOR_BITS;
      if (paramInt < arrayOfErrorCorrectionLevel.length)
        return arrayOfErrorCorrectionLevel[paramInt]; 
    } 
    throw new IllegalArgumentException();
  }
  
  public int getBits() {
    return this.bits;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\ErrorCorrectionLevel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */