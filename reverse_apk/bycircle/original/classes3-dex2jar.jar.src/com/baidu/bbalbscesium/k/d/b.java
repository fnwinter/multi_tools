package com.baidu.bbalbscesium.k.d;

import java.math.BigInteger;
import java.security.SecureRandom;
import javax.crypto.BadPaddingException;

public final class b {
  public static final SecureRandom a = new SecureRandom();
  
  public static int a(BigInteger paramBigInteger) {
    return paramBigInteger.bitLength() + 7 >> 3;
  }
  
  private static BigInteger a(byte[] paramArrayOfbyte, BigInteger paramBigInteger) throws BadPaddingException {
    BigInteger bigInteger = new BigInteger(1, paramArrayOfbyte);
    if (bigInteger.compareTo(paramBigInteger) < 0)
      return bigInteger; 
    throw new BadPaddingException("Message is larger than modulus");
  }
  
  private static byte[] a(BigInteger paramBigInteger, int paramInt) {
    byte[] arrayOfByte1 = paramBigInteger.toByteArray();
    int i = arrayOfByte1.length;
    if (i == paramInt)
      return arrayOfByte1; 
    if (i == paramInt + 1 && arrayOfByte1[0] == 0) {
      byte[] arrayOfByte = new byte[paramInt];
      System.arraycopy(arrayOfByte1, 1, arrayOfByte, 0, paramInt);
      return arrayOfByte;
    } 
    if (i >= paramInt)
      return null; 
    byte[] arrayOfByte2 = new byte[paramInt];
    System.arraycopy(arrayOfByte1, 0, arrayOfByte2, paramInt - i, i);
    return arrayOfByte2;
  }
  
  public static byte[] a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    if (paramInt1 == 0 && paramInt2 == paramArrayOfbyte.length)
      return paramArrayOfbyte; 
    byte[] arrayOfByte = new byte[paramInt2];
    System.arraycopy(paramArrayOfbyte, paramInt1, arrayOfByte, 0, paramInt2);
    return arrayOfByte;
  }
  
  public static byte[] a(byte[] paramArrayOfbyte, d paramd) throws BadPaddingException {
    return a(paramArrayOfbyte, paramd.a(), paramd.b());
  }
  
  private static byte[] a(byte[] paramArrayOfbyte, BigInteger paramBigInteger1, BigInteger paramBigInteger2) throws BadPaddingException {
    return a(a(paramArrayOfbyte, paramBigInteger1).modPow(paramBigInteger2, paramBigInteger1), a(paramBigInteger1));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\d\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */