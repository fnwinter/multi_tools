package com.clj.fastble.utils;

public class HexUtil {
  private static final char[] DIGITS_LOWER = new char[] { 
      '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
      'a', 'b', 'c', 'd', 'e', 'f' };
  
  private static final char[] DIGITS_UPPER = new char[] { 
      '0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 
      'A', 'B', 'C', 'D', 'E', 'F' };
  
  public static byte charToByte(char paramChar) {
    return (byte)"0123456789ABCDEF".indexOf(paramChar);
  }
  
  public static byte[] decodeHex(char[] paramArrayOfchar) {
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
    throw new RuntimeException("Odd number of characters.");
  }
  
  public static char[] encodeHex(byte[] paramArrayOfbyte) {
    return encodeHex(paramArrayOfbyte, true);
  }
  
  public static char[] encodeHex(byte[] paramArrayOfbyte, boolean paramBoolean) {
    char[] arrayOfChar;
    if (paramBoolean) {
      arrayOfChar = DIGITS_LOWER;
    } else {
      arrayOfChar = DIGITS_UPPER;
    } 
    return encodeHex(paramArrayOfbyte, arrayOfChar);
  }
  
  protected static char[] encodeHex(byte[] paramArrayOfbyte, char[] paramArrayOfchar) {
    if (paramArrayOfbyte == null)
      return null; 
    int j = paramArrayOfbyte.length;
    char[] arrayOfChar = new char[j << 1];
    byte b = 0;
    int i = 0;
    while (true) {
      int k = i;
      if (b < j) {
        byte b1 = paramArrayOfbyte[b];
        arrayOfChar[k] = paramArrayOfchar[(b1 & 0xF0) >>> 4];
        i = k + 2;
        arrayOfChar[k + 1] = paramArrayOfchar[b1 & 0xF];
        b++;
        continue;
      } 
      return arrayOfChar;
    } 
  }
  
  public static String encodeHexStr(byte[] paramArrayOfbyte) {
    return encodeHexStr(paramArrayOfbyte, true);
  }
  
  public static String encodeHexStr(byte[] paramArrayOfbyte, boolean paramBoolean) {
    char[] arrayOfChar;
    if (paramBoolean) {
      arrayOfChar = DIGITS_LOWER;
    } else {
      arrayOfChar = DIGITS_UPPER;
    } 
    return encodeHexStr(paramArrayOfbyte, arrayOfChar);
  }
  
  protected static String encodeHexStr(byte[] paramArrayOfbyte, char[] paramArrayOfchar) {
    return new String(encodeHex(paramArrayOfbyte, paramArrayOfchar));
  }
  
  public static String extractData(byte[] paramArrayOfbyte, int paramInt) {
    return formatHexString(new byte[] { paramArrayOfbyte[paramInt] });
  }
  
  public static String formatHexString(byte[] paramArrayOfbyte) {
    return formatHexString(paramArrayOfbyte, false);
  }
  
  public static String formatHexString(byte[] paramArrayOfbyte, boolean paramBoolean) {
    if (paramArrayOfbyte == null || paramArrayOfbyte.length < 1)
      return null; 
    StringBuilder stringBuilder = new StringBuilder();
    for (byte b = 0; b < paramArrayOfbyte.length; b++) {
      String str2 = Integer.toHexString(paramArrayOfbyte[b] & 0xFF);
      String str1 = str2;
      if (str2.length() == 1)
        str1 = "0" + str2; 
      stringBuilder.append(str1);
      if (paramBoolean)
        stringBuilder.append(" "); 
    } 
    return stringBuilder.toString().trim();
  }
  
  public static byte[] hexStringToBytes(String paramString) {
    if (paramString == null || paramString.equals(""))
      return null; 
    paramString = paramString.trim().toUpperCase();
    int i = paramString.length() / 2;
    char[] arrayOfChar = paramString.toCharArray();
    byte[] arrayOfByte = new byte[i];
    for (byte b = 0; b < i; b++) {
      int j = b * 2;
      byte b1 = charToByte(arrayOfChar[j]);
      arrayOfByte[b] = (byte)(charToByte(arrayOfChar[j + 1]) | b1 << 4);
    } 
    return arrayOfByte;
  }
  
  protected static int toDigit(char paramChar, int paramInt) {
    int i = Character.digit(paramChar, 16);
    if (i != -1)
      return i; 
    throw new RuntimeException("Illegal hexadecimal character " + paramChar + " at index " + paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastbl\\utils\HexUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */