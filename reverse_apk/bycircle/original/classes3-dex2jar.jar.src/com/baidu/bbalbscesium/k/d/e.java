package com.baidu.bbalbscesium.k.d;

import java.math.BigInteger;

public class e implements d {
  private BigInteger a;
  
  private BigInteger b;
  
  public e(BigInteger paramBigInteger1, BigInteger paramBigInteger2) {
    this.a = paramBigInteger1;
    this.b = paramBigInteger2;
  }
  
  public e(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    this.a = new BigInteger(paramArrayOfbyte1);
    this.b = new BigInteger(paramArrayOfbyte2);
  }
  
  public BigInteger a() {
    return this.a;
  }
  
  public BigInteger b() {
    return this.b;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\d\e.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */