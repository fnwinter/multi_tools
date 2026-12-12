package com.baidu.bbalbscesium.i;

import java.util.Arrays;

class d {
  private static final boolean a = false;
  
  public static void a(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2, int paramInt) {
    if (paramInt >= 0) {
      if (paramArrayOfbyte1 != null && paramArrayOfbyte1.length != 0) {
        if (paramArrayOfbyte2 != null && paramArrayOfbyte2.length != 0) {
          if (paramArrayOfbyte1.length >= paramArrayOfbyte2.length) {
            int i = paramArrayOfbyte2.length;
            if (paramArrayOfbyte1.length >= i + paramInt) {
              System.arraycopy(paramArrayOfbyte2, 0, paramArrayOfbyte1, paramInt, paramArrayOfbyte2.length);
              return;
            } 
            throw new IllegalArgumentException("start should be less than:" + (paramArrayOfbyte1.length - paramArrayOfbyte2.length));
          } 
          throw new IllegalArgumentException("dst array length should be longer than:" + paramArrayOfbyte2.length);
        } 
        throw new IllegalArgumentException("src array should not be null or empty");
      } 
      throw new IllegalArgumentException("dst array should not be null or empty");
    } 
    throw new IllegalArgumentException("start should be more than zero!");
  }
  
  public static byte[] a(byte[] paramArrayOfbyte, int paramInt) {
    if (paramArrayOfbyte != null && paramArrayOfbyte.length != 0) {
      if (paramInt >= 0)
        return Arrays.copyOf(paramArrayOfbyte, paramInt); 
      throw new IllegalArgumentException("length should be more than zero!");
    } 
    throw new IllegalArgumentException("original array should not be null or empty");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\i\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */