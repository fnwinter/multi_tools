package com.baidu.bbalbscesium.m;

import javax.crypto.Cipher;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

public final class a {
  private static final String a = "AES/CBC/PKCS5Padding";
  
  private static final String b = "AES";
  
  public static byte[] a(String paramString1, String paramString2, byte[] paramArrayOfbyte) throws Exception {
    SecretKeySpec secretKeySpec = new SecretKeySpec(paramString2.getBytes(), "AES");
    Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
    cipher.init(2, secretKeySpec, new IvParameterSpec(paramString1.getBytes()));
    return cipher.doFinal(paramArrayOfbyte);
  }
  
  public static byte[] b(String paramString1, String paramString2, byte[] paramArrayOfbyte) throws Exception {
    SecretKeySpec secretKeySpec = new SecretKeySpec(paramString2.getBytes(), "AES");
    Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
    cipher.init(1, secretKeySpec, new IvParameterSpec(paramString1.getBytes()));
    return cipher.doFinal(paramArrayOfbyte);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\m\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */