package com.ltwoo.estep.ble;

public class ByteTransformUtil {
  public static String byteToHex(byte paramByte) {
    String str2 = Integer.toHexString(paramByte & 0xFF);
    String str1 = str2;
    if (str2.length() < 2)
      str1 = "0" + str2; 
    return str1;
  }
  
  public static String bytesToHex(byte[] paramArrayOfbyte) {
    StringBuffer stringBuffer = new StringBuffer();
    for (byte b = 0; b < paramArrayOfbyte.length; b++) {
      String str = Integer.toHexString(paramArrayOfbyte[b] & 0xFF);
      if (str.length() < 2)
        stringBuffer.append(0); 
      stringBuffer.append(str);
    } 
    return stringBuffer.toString();
  }
  
  public static byte hexToByte(String paramString) {
    return (byte)Integer.parseInt(paramString, 16);
  }
  
  public static byte[] hexToByteArray(String paramString) {
    byte[] arrayOfByte;
    int i = paramString.length();
    if (i % 2 == 1) {
      arrayOfByte = new byte[++i / 2];
      paramString = "0" + paramString;
    } else {
      arrayOfByte = new byte[i / 2];
    } 
    int j = 0;
    byte b = 0;
    while (j < i) {
      int k = j + 2;
      arrayOfByte[b] = hexToByte(paramString.substring(j, k));
      b++;
      j = k;
    } 
    return arrayOfByte;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\ble\ByteTransformUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */