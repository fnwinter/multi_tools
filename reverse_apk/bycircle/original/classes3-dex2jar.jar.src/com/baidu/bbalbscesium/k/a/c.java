package com.baidu.bbalbscesium.k.a;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.SecureRandom;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;

public class c {
  public static final SecureRandom b = new SecureRandom();
  
  private e a = null;
  
  public c() {
    this.a = new e(new b(), 16);
  }
  
  public static byte[] a(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, byte[] paramArrayOfbyte3) throws Exception {
    c c1 = new c();
    c1.a(2, paramArrayOfbyte1, paramArrayOfbyte2);
    return c1.a(paramArrayOfbyte3);
  }
  
  public static byte[] b(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, byte[] paramArrayOfbyte3) throws Exception {
    c c1 = new c();
    c1.a(1, paramArrayOfbyte1, paramArrayOfbyte2);
    return c1.a(paramArrayOfbyte3);
  }
  
  public void a(int paramInt, byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) throws InvalidAlgorithmParameterException, InvalidKeyException {
    this.a.a(paramInt, paramArrayOfbyte1, paramArrayOfbyte2, b);
  }
  
  public final byte[] a(byte[] paramArrayOfbyte) throws IllegalBlockSizeException, BadPaddingException {
    if (paramArrayOfbyte != null)
      return this.a.a(paramArrayOfbyte, 0, paramArrayOfbyte.length); 
    throw new IllegalArgumentException("Null input buffer");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\a\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */