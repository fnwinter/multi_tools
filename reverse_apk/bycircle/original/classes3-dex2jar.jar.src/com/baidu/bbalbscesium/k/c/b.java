package com.baidu.bbalbscesium.k.c;

import java.math.BigInteger;

public class b {
  private static byte[] a;
  
  private static byte[] b;
  
  public static byte[] a() {
    byte[] arrayOfByte = b;
    if (arrayOfByte != null)
      return arrayOfByte; 
    arrayOfByte = (new BigInteger(a.c)).modPow(new BigInteger(a.d), new BigInteger(a.e)).toByteArray();
    b = arrayOfByte;
    return arrayOfByte;
  }
  
  public static byte[] b() {
    byte[] arrayOfByte = a;
    if (arrayOfByte != null)
      return arrayOfByte; 
    arrayOfByte = (new BigInteger(a.a)).modPow(new BigInteger(a.b), new BigInteger(a.e)).toByteArray();
    a = arrayOfByte;
    return arrayOfByte;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\c\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */