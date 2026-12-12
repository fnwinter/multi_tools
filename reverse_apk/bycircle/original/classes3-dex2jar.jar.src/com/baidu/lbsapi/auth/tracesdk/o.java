package com.baidu.lbsapi.auth.tracesdk;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public final class o {
  public static String a(byte[] paramArrayOfbyte, String paramString, boolean paramBoolean) {
    StringBuilder stringBuilder = new StringBuilder();
    int i = paramArrayOfbyte.length;
    for (byte b = 0; b < i; b++) {
      String str2 = Integer.toHexString(paramArrayOfbyte[b] & 0xFF);
      String str1 = str2;
      if (paramBoolean)
        str1 = str2.toUpperCase(); 
      if (str1.length() == 1)
        stringBuilder.append("0"); 
      stringBuilder.append(str1).append(paramString);
    } 
    return stringBuilder.toString();
  }
  
  public static String a(byte[] paramArrayOfbyte, boolean paramBoolean) {
    try {
      MessageDigest messageDigest = MessageDigest.getInstance("MD5");
      messageDigest.reset();
      messageDigest.update(paramArrayOfbyte);
      return a(messageDigest.digest(), "", paramBoolean);
    } catch (NoSuchAlgorithmException noSuchAlgorithmException) {
      throw new RuntimeException(noSuchAlgorithmException);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\o.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */