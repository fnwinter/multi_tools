package com.baidu.bbalbscesium.m;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public final class d {
  public static byte[] a(byte[] paramArrayOfbyte) {
    try {
      return MessageDigest.getInstance("SHA-1").digest(paramArrayOfbyte);
    } catch (NoSuchAlgorithmException noSuchAlgorithmException) {
      throw new RuntimeException(noSuchAlgorithmException);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\m\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */