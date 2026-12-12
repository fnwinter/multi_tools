package com.baidu.bbalbscesium.i;

import java.util.Arrays;

public class a {
  private static final boolean b = false;
  
  private static final boolean c = false;
  
  k[] a = new k[] { new l(8, 0), new m(0, 1), new m(1, 1), new l(7, 1) };
  
  public byte[] a(byte[] paramArrayOfbyte) {
    j j = new j();
    byte[] arrayOfByte = d.a(paramArrayOfbyte, paramArrayOfbyte.length + (this.a.length + 1) * j.e);
    d.a(arrayOfByte, j.b(), paramArrayOfbyte.length);
    byte b = 0;
    while (true) {
      k[] arrayOfK = this.a;
      if (b < arrayOfK.length) {
        k k1 = arrayOfK[b];
        int i = paramArrayOfbyte.length;
        i += j.e * ++b;
        j.a(k1.a(arrayOfByte, 0, i), k1.c(), k1.a(), k1.b());
        d.a(arrayOfByte, j.b(), i);
        continue;
      } 
      return Arrays.copyOf(j.b(), j.e);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\i\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */