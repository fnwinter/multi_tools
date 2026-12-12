package com.baidu.bbalbscesium.k.d;

import java.security.InvalidKeyException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

public class a {
  private c a;
  
  public static a a() throws NoSuchPaddingException {
    a a1 = new a();
    c c1 = new c();
    a1.a = c1;
    c1.b("PKCS1Padding");
    return a1;
  }
  
  public void a(int paramInt, d paramd) throws InvalidKeyException {
    this.a.a(paramInt, paramd, b.a);
  }
  
  public final byte[] a(byte[] paramArrayOfbyte) throws IllegalBlockSizeException, BadPaddingException {
    if (paramArrayOfbyte != null)
      return this.a.a(paramArrayOfbyte, 0, paramArrayOfbyte.length); 
    throw new IllegalArgumentException("Null input buffer");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\d\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */