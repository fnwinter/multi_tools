package com.baidu.bbalbscesium.k.b;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.IntBuffer;
import java.security.GeneralSecurityException;
import java.util.Random;

public class b implements d {
  public static final int b = 16;
  
  public static final int c = 64;
  
  public static final int d = 8;
  
  public static final int e = 32;
  
  private static final int[] f = c(new byte[] { 
        101, 120, 112, 97, 110, 100, 32, 51, 50, 45, 
        98, 121, 116, 101, 32, 107 });
  
  public static final int g = 32;
  
  private final int a;
  
  public b(int paramInt) {
    this.a = paramInt;
  }
  
  private static int a(int paramInt1, int paramInt2) {
    return paramInt1 >>> -paramInt2 | paramInt1 << paramInt2;
  }
  
  private void a(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, ByteBuffer paramByteBuffer1, ByteBuffer paramByteBuffer2) throws GeneralSecurityException {
    int i = paramByteBuffer2.remaining();
    int j = i / 64;
    for (byte b1 = 0; b1 < j + 1; b1++) {
      ByteBuffer byteBuffer = a(paramArrayOfbyte1, paramArrayOfbyte2, this.a + b1);
      int k = 64;
      if (b1 == j)
        k = i % 64; 
      a.a(paramByteBuffer1, paramByteBuffer2, byteBuffer, k);
    } 
  }
  
  static void a(int[] paramArrayOfint) {
    for (byte b1 = 0; b1 < 10; b1++) {
      a(paramArrayOfint, 0, 4, 8, 12);
      a(paramArrayOfint, 1, 5, 9, 13);
      a(paramArrayOfint, 2, 6, 10, 14);
      a(paramArrayOfint, 3, 7, 11, 15);
      a(paramArrayOfint, 0, 5, 10, 15);
      a(paramArrayOfint, 1, 6, 11, 12);
      a(paramArrayOfint, 2, 7, 8, 13);
      a(paramArrayOfint, 3, 4, 9, 14);
    } 
  }
  
  static void a(int[] paramArrayOfint, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int i = paramArrayOfint[paramInt1] + paramArrayOfint[paramInt2];
    paramArrayOfint[paramInt1] = i;
    i = a(i ^ paramArrayOfint[paramInt4], 16);
    paramArrayOfint[paramInt4] = i;
    i = paramArrayOfint[paramInt3] + i;
    paramArrayOfint[paramInt3] = i;
    i = a(paramArrayOfint[paramInt2] ^ i, 12);
    paramArrayOfint[paramInt2] = i;
    i = paramArrayOfint[paramInt1] + i;
    paramArrayOfint[paramInt1] = i;
    paramInt1 = a(paramArrayOfint[paramInt4] ^ i, 8);
    paramArrayOfint[paramInt4] = paramInt1;
    paramInt1 = paramArrayOfint[paramInt3] + paramInt1;
    paramArrayOfint[paramInt3] = paramInt1;
    paramArrayOfint[paramInt2] = a(paramArrayOfint[paramInt2] ^ paramInt1, 7);
  }
  
  static void a(int[] paramArrayOfint1, int[] paramArrayOfint2) {
    int[] arrayOfInt = f;
    System.arraycopy(arrayOfInt, 0, paramArrayOfint1, 0, arrayOfInt.length);
    System.arraycopy(paramArrayOfint2, 0, paramArrayOfint1, arrayOfInt.length, 8);
  }
  
  static int[] c(byte[] paramArrayOfbyte) {
    IntBuffer intBuffer = ByteBuffer.wrap(paramArrayOfbyte).order(ByteOrder.LITTLE_ENDIAN).asIntBuffer();
    int[] arrayOfInt = new int[intBuffer.remaining()];
    intBuffer.get(arrayOfInt);
    return arrayOfInt;
  }
  
  int a() {
    return 12;
  }
  
  ByteBuffer a(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt) {
    int[] arrayOfInt1 = a(c(paramArrayOfbyte1), c(paramArrayOfbyte2), paramInt);
    int[] arrayOfInt2 = (int[])arrayOfInt1.clone();
    a(arrayOfInt2);
    for (paramInt = 0; paramInt < arrayOfInt1.length; paramInt++)
      arrayOfInt1[paramInt] = arrayOfInt1[paramInt] + arrayOfInt2[paramInt]; 
    ByteBuffer byteBuffer = ByteBuffer.allocate(64).order(ByteOrder.LITTLE_ENDIAN);
    byteBuffer.asIntBuffer().put(arrayOfInt1, 0, 16);
    return byteBuffer;
  }
  
  void a(ByteBuffer paramByteBuffer, byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws GeneralSecurityException {
    if (paramByteBuffer.remaining() - a() >= paramArrayOfbyte1.length) {
      byte[] arrayOfByte = paramArrayOfbyte2;
      if (paramArrayOfbyte2 == null) {
        arrayOfByte = new byte[a()];
        (new Random()).nextBytes(arrayOfByte);
      } 
      paramByteBuffer.put(arrayOfByte);
      a(arrayOfByte, com.baidu.bbalbscesium.k.c.b.b(), paramByteBuffer, ByteBuffer.wrap(paramArrayOfbyte1));
      return;
    } 
    throw new IllegalArgumentException("data output is too small");
  }
  
  byte[] a(ByteBuffer paramByteBuffer) throws GeneralSecurityException {
    if (paramByteBuffer.remaining() >= a()) {
      byte[] arrayOfByte = new byte[a()];
      paramByteBuffer.get(arrayOfByte);
      ByteBuffer byteBuffer = ByteBuffer.allocate(paramByteBuffer.remaining());
      a(arrayOfByte, com.baidu.bbalbscesium.k.c.b.a(), byteBuffer, paramByteBuffer);
      return byteBuffer.array();
    } 
    throw new GeneralSecurityException("data too short");
  }
  
  public byte[] a(byte[] paramArrayOfbyte) throws GeneralSecurityException {
    return a(ByteBuffer.wrap(paramArrayOfbyte));
  }
  
  public byte[] a(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws GeneralSecurityException {
    if (paramArrayOfbyte1.length <= Integer.MAX_VALUE - a()) {
      ByteBuffer byteBuffer = ByteBuffer.allocate(a() + paramArrayOfbyte1.length);
      a(byteBuffer, paramArrayOfbyte1, paramArrayOfbyte2);
      return byteBuffer.array();
    } 
    throw new GeneralSecurityException("data too long");
  }
  
  int[] a(int[] paramArrayOfint1, int[] paramArrayOfint2, int paramInt) {
    if (paramArrayOfint1.length == a() / 4) {
      int[] arrayOfInt = new int[16];
      a(arrayOfInt, paramArrayOfint2);
      arrayOfInt[12] = paramInt;
      System.arraycopy(paramArrayOfint1, 0, arrayOfInt, 13, paramArrayOfint1.length);
      return arrayOfInt;
    } 
    throw new IllegalArgumentException(String.format("need 96-bit param, but got a %d-bit param", new Object[] { Integer.valueOf(paramArrayOfint1.length * 32) }));
  }
  
  public byte[] b(byte[] paramArrayOfbyte) throws GeneralSecurityException {
    return a(paramArrayOfbyte, (byte[])null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\b\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */