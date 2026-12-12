package com.baidu.lbsapi.auth.tracesdk;

import java.io.UnsupportedEncodingException;

public final class b {
  private static final byte[] a = new byte[] { 
      65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 
      75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 
      85, 86, 87, 88, 89, 90, 97, 98, 99, 100, 
      101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 
      111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 
      121, 122, 48, 49, 50, 51, 52, 53, 54, 55, 
      56, 57, 43, 47 };
  
  public static String a(byte[] paramArrayOfbyte, String paramString) throws UnsupportedEncodingException {
    int i = (paramArrayOfbyte.length << 2) / 3;
    byte[] arrayOfByte = new byte[i + i / 76 + 3];
    int k = paramArrayOfbyte.length - paramArrayOfbyte.length % 3;
    int j = 0;
    for (i = 0; j < k; i = m) {
      byte[] arrayOfByte1 = a;
      arrayOfByte[i] = arrayOfByte1[(paramArrayOfbyte[j] & 0xFF) >> 2];
      byte b1 = paramArrayOfbyte[j];
      int m = j + 1;
      arrayOfByte[i + 1] = arrayOfByte1[(b1 & 0x3) << 4 | (paramArrayOfbyte[m] & 0xFF) >> 4];
      m = paramArrayOfbyte[m];
      int n = j + 2;
      arrayOfByte[i + 2] = arrayOfByte1[(m & 0xF) << 2 | (paramArrayOfbyte[n] & 0xFF) >> 6];
      m = i + 4;
      arrayOfByte[i + 3] = arrayOfByte1[paramArrayOfbyte[n] & 0x3F];
      j += 3;
    } 
    j = paramArrayOfbyte.length % 3;
    if (j != 1) {
      if (j == 2) {
        byte[] arrayOfByte1 = a;
        arrayOfByte[i] = arrayOfByte1[(paramArrayOfbyte[k] & 0xFF) >> 2];
        j = paramArrayOfbyte[k];
        int m = k + 1;
        arrayOfByte[i + 1] = arrayOfByte1[(paramArrayOfbyte[m] & 0xFF) >> 4 | (j & 0x3) << 4];
        arrayOfByte[i + 2] = arrayOfByte1[(paramArrayOfbyte[m] & 0xF) << 2];
        j = i + 4;
        arrayOfByte[i + 3] = 61;
        i = j;
      } 
    } else {
      byte[] arrayOfByte1 = a;
      arrayOfByte[i] = arrayOfByte1[(paramArrayOfbyte[k] & 0xFF) >> 2];
      arrayOfByte[i + 1] = arrayOfByte1[(paramArrayOfbyte[k] & 0x3) << 4];
      arrayOfByte[i + 2] = 61;
      j = i + 4;
      arrayOfByte[i + 3] = 61;
      i = j;
    } 
    return new String(arrayOfByte, 0, i, paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */