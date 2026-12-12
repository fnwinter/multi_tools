package com.baidu.bbalbscesium.k.a;

import javax.crypto.ShortBufferException;

final class h implements i {
  private int a;
  
  h(int paramInt) {
    this.a = paramInt;
  }
  
  public int a(int paramInt) {
    int j = this.a;
    return j - paramInt % j;
  }
  
  public int a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    boolean bool = false;
    if (paramArrayOfbyte == null || paramInt2 == 0)
      return 0; 
    paramInt2 += paramInt1;
    byte b = paramArrayOfbyte[paramInt2 - 1];
    int j = b & 0xFF;
    if (j < 1 || j > this.a)
      return -1; 
    int k = paramInt2 - j;
    paramInt2 = bool;
    if (k < paramInt1)
      return -1; 
    while (paramInt2 < j) {
      if (paramArrayOfbyte[k + paramInt2] != b)
        return -1; 
      paramInt2++;
    } 
    return k;
  }
  
  public void b(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) throws ShortBufferException {
    if (paramArrayOfbyte == null)
      return; 
    if (paramInt1 + paramInt2 <= paramArrayOfbyte.length) {
      byte b = (byte)(paramInt2 & 0xFF);
      for (byte b1 = 0; b1 < paramInt2; b1++)
        paramArrayOfbyte[b1 + paramInt1] = b; 
      return;
    } 
    throw new ShortBufferException("Buffer too small to hold padding");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\a\h.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */