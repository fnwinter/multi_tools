package com.google.zxing.common;

public final class BitSource {
  private int bitOffset;
  
  private int byteOffset;
  
  private final byte[] bytes;
  
  public BitSource(byte[] paramArrayOfbyte) {
    this.bytes = paramArrayOfbyte;
  }
  
  public int available() {
    return (this.bytes.length - this.byteOffset) * 8 - this.bitOffset;
  }
  
  public int getBitOffset() {
    return this.bitOffset;
  }
  
  public int getByteOffset() {
    return this.byteOffset;
  }
  
  public int readBits(int paramInt) {
    if (paramInt >= 1 && paramInt <= 32 && paramInt <= available()) {
      int k = this.bitOffset;
      int i = 0;
      int j = paramInt;
      if (k > 0) {
        j = 8 - k;
        i = Math.min(paramInt, j);
        int m = j - i;
        byte[] arrayOfByte = this.bytes;
        int n = this.byteOffset;
        k = arrayOfByte[n];
        j = paramInt - i;
        paramInt = this.bitOffset + i;
        this.bitOffset = paramInt;
        if (paramInt == 8) {
          this.bitOffset = 0;
          this.byteOffset = n + 1;
        } 
        i = (255 >> 8 - i << m & k) >> m;
      } 
      paramInt = i;
      if (j > 0) {
        while (j >= 8) {
          byte[] arrayOfByte = this.bytes;
          paramInt = this.byteOffset;
          i = arrayOfByte[paramInt] & 0xFF | i << 8;
          this.byteOffset = paramInt + 1;
          j -= 8;
        } 
        paramInt = i;
        if (j > 0) {
          paramInt = 8 - j;
          paramInt = i << j | (255 >> paramInt << paramInt & this.bytes[this.byteOffset]) >> paramInt;
          this.bitOffset += j;
        } 
      } 
      return paramInt;
    } 
    throw new IllegalArgumentException(String.valueOf(paramInt));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\BitSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */