package com.baidu.trace.b;

import android.text.TextUtils;

public final class f {
  private static final byte[] a = "0123456789abcdef".getBytes();
  
  private static int a(char paramChar) {
    if (paramChar >= 'a') {
      paramChar -= 'W';
      return paramChar & 0xF;
    } 
    if (paramChar >= 'A') {
      paramChar -= '7';
      return paramChar & 0xF;
    } 
    paramChar -= '0';
    return paramChar & 0xF;
  }
  
  public static int a(byte[] paramArrayOfbyte) {
    byte b = 0;
    if (paramArrayOfbyte == null)
      return 0; 
    int i = 0;
    while (b < paramArrayOfbyte.length) {
      i += (paramArrayOfbyte[paramArrayOfbyte.length - 1 - b] & 0xFF) << (paramArrayOfbyte.length - 1 - b) * 8;
      b++;
    } 
    return i;
  }
  
  public static String a(byte paramByte) {
    byte b6 = (byte)(paramByte >> 7 & 0x1);
    byte b3 = (byte)(paramByte >> 6 & 0x1);
    byte b4 = (byte)(paramByte >> 5 & 0x1);
    byte b2 = (byte)(paramByte >> 4 & 0x1);
    byte b7 = (byte)(paramByte >> 3 & 0x1);
    byte b5 = (byte)(paramByte >> 2 & 0x1);
    byte b1 = (byte)(paramByte >> 1 & 0x1);
    paramByte = (byte)(paramByte & 0x1);
    return b6 + b3 + b4 + b2 + b7 + b5 + b1 + paramByte;
  }
  
  public static short a(byte[] paramArrayOfbyte, int paramInt) {
    if (paramArrayOfbyte == null || 2 > paramArrayOfbyte.length)
      return 0; 
    paramInt = paramArrayOfbyte[0];
    return (short)(paramArrayOfbyte[1] & 0xFF | paramInt << 8);
  }
  
  public static byte[] a(String paramString) {
    return (paramString == null) ? new byte[0] : paramString.getBytes();
  }
  
  public static long b(byte[] paramArrayOfbyte, int paramInt) {
    long l1 = 0L;
    long l2 = l1;
    if (paramArrayOfbyte != null)
      if (4 > paramArrayOfbyte.length) {
        l2 = l1;
      } else {
        paramInt = 0;
        while (true) {
          l2 = l1;
          if (paramInt < 4) {
            l1 = l1 << 8L | (paramArrayOfbyte[paramInt] & 0xFF);
            paramInt++;
            continue;
          } 
          break;
        } 
      }  
    return l2;
  }
  
  public static String b(byte[] paramArrayOfbyte) {
    return (paramArrayOfbyte == null) ? "" : new String(paramArrayOfbyte);
  }
  
  public static byte[] b(String paramString) {
    int i = 6;
    byte[] arrayOfByte = new byte[6];
    if (TextUtils.isEmpty(paramString))
      return arrayOfByte; 
    try {
      String[] arrayOfString = paramString.split(":");
      if (6 > arrayOfString.length)
        i = arrayOfString.length; 
      for (byte b = 0; b < i; b++)
        arrayOfByte[b] = (byte)Integer.parseInt(arrayOfString[b], 16); 
    } catch (Exception exception) {}
    return arrayOfByte;
  }
  
  public static String c(byte[] paramArrayOfbyte) {
    String str2 = "";
    if (paramArrayOfbyte == null)
      return ""; 
    for (byte b = 0; b < paramArrayOfbyte.length; b++) {
      String str = Integer.toHexString(paramArrayOfbyte[b] & 0xFF);
      str2 = str2 + str + ":";
    } 
    String str1 = str2;
    if (str2.length() > 0)
      try {
        str1 = str2.substring(0, str2.lastIndexOf(":"));
      } catch (Exception exception) {
        str1 = str2;
      }  
    return str1;
  }
  
  public static byte[] c(String paramString) {
    boolean bool = TextUtils.isEmpty(paramString);
    byte b = 0;
    if (bool)
      return new byte[0]; 
    int j = paramString.length() / 2;
    byte[] arrayOfByte = new byte[j];
    int i = 0;
    while (true) {
      int k = i;
      if (b < j) {
        char c2 = paramString.charAt(k);
        i = k + 2;
        char c1 = paramString.charAt(k + 1);
        k = a(c2);
        arrayOfByte[b] = (byte)(a(c1) | k << 4);
        b++;
        continue;
      } 
      return arrayOfByte;
    } 
  }
  
  public static String d(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte == null)
      return ""; 
    byte[] arrayOfByte = new byte[paramArrayOfbyte.length * 2];
    for (byte b = 0; b < paramArrayOfbyte.length; b++) {
      int i = b * 2;
      byte[] arrayOfByte1 = a;
      arrayOfByte[i] = arrayOfByte1[paramArrayOfbyte[b] >> 4 & 0xF];
      arrayOfByte[i + 1] = arrayOfByte1[paramArrayOfbyte[b] & 0xF];
    } 
    return new String(arrayOfByte);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\f.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */