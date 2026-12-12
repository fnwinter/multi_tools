package com.baidubce.util;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;

public class ConvertUtils {
  static final byte[] CHUNK_SEPARATOR;
  
  private static final char[] DIGITS_LOWER = new char[] { 
      '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
      'a', 'b', 'c', 'd', 'e', 'f' };
  
  static {
    CHUNK_SEPARATOR = new byte[] { 13, 10 };
  }
  
  public static byte[] decodeHex(char[] paramArrayOfchar) throws IOException {
    int i = paramArrayOfchar.length;
    if ((i & 0x1) == 0) {
      byte[] arrayOfByte = new byte[i >> 1];
      byte b2 = 0;
      for (byte b1 = 0; b2 < i; b1++) {
        int j = toDigit(paramArrayOfchar[b2], b2);
        int k = b2 + 1;
        k = toDigit(paramArrayOfchar[k], k);
        b2 += 2;
        arrayOfByte[b1] = (byte)((j << 4 | k) & 0xFF);
      } 
      return arrayOfByte;
    } 
    throw new IOException("Odd number of characters.");
  }
  
  public static char[] encodeHex(byte[] paramArrayOfbyte) {
    char[] arrayOfChar2 = DIGITS_LOWER;
    int j = paramArrayOfbyte.length;
    char[] arrayOfChar1 = new char[j << 1];
    byte b = 0;
    int i = 0;
    while (true) {
      int k = i;
      if (b < j) {
        byte b1 = paramArrayOfbyte[b];
        arrayOfChar1[k] = arrayOfChar2[(b1 & 0xF0) >>> 4];
        i = k + 2;
        arrayOfChar1[k + 1] = arrayOfChar2[b1 & 0xF];
        b++;
        continue;
      } 
      return arrayOfChar1;
    } 
  }
  
  public static byte[] inputStreamToByte(InputStream paramInputStream) throws IOException {
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    while (true) {
      int i = paramInputStream.read();
      if (i != -1) {
        byteArrayOutputStream.write(i);
        continue;
      } 
      byte[] arrayOfByte = byteArrayOutputStream.toByteArray();
      byteArrayOutputStream.close();
      return arrayOfByte;
    } 
  }
  
  protected static int toDigit(char paramChar, int paramInt) throws IOException {
    int i = Character.digit(paramChar, 16);
    if (i != -1)
      return i; 
    throw new IOException("Illegal hexadecimal character " + paramChar + " at index " + paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\ConvertUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */