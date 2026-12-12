package com.google.zxing.aztec.encoder;

import com.google.zxing.common.BitArray;

final class SimpleToken extends Token {
  private final short bitCount;
  
  private final short value;
  
  SimpleToken(Token paramToken, int paramInt1, int paramInt2) {
    super(paramToken);
    this.value = (short)paramInt1;
    this.bitCount = (short)paramInt2;
  }
  
  void appendTo(BitArray paramBitArray, byte[] paramArrayOfbyte) {
    paramBitArray.appendBits(this.value, this.bitCount);
  }
  
  public String toString() {
    short s1 = this.value;
    short s2 = this.bitCount;
    return "<" + Integer.toBinaryString(s1 & (1 << s2) - 1 | 1 << s2 | 1 << this.bitCount).substring(1) + '>';
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\encoder\SimpleToken.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */