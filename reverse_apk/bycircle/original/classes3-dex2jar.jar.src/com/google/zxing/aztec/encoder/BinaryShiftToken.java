package com.google.zxing.aztec.encoder;

import com.google.zxing.common.BitArray;

final class BinaryShiftToken extends Token {
  private final int binaryShiftByteCount;
  
  private final int binaryShiftStart;
  
  BinaryShiftToken(Token paramToken, int paramInt1, int paramInt2) {
    super(paramToken);
    this.binaryShiftStart = paramInt1;
    this.binaryShiftByteCount = paramInt2;
  }
  
  public void appendTo(BitArray paramBitArray, byte[] paramArrayOfbyte) {
    int i = this.binaryShiftByteCount;
    for (byte b = 0; b < i; b++) {
      if (b == 0 || (b == 31 && i <= 62)) {
        paramBitArray.appendBits(31, 5);
        if (i > 62) {
          paramBitArray.appendBits(i - 31, 16);
        } else if (b == 0) {
          paramBitArray.appendBits(Math.min(i, 31), 5);
        } else {
          paramBitArray.appendBits(i - 31, 5);
        } 
      } 
      paramBitArray.appendBits(paramArrayOfbyte[this.binaryShiftStart + b], 8);
    } 
  }
  
  public String toString() {
    return "<" + this.binaryShiftStart + "::" + (this.binaryShiftStart + this.binaryShiftByteCount - 1) + '>';
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\encoder\BinaryShiftToken.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */