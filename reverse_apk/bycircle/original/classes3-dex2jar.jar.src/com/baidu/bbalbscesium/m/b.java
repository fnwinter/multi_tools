package com.baidu.bbalbscesium.m;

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
    int i = paramArrayOfbyte.length * 4 / 3;
    byte[] arrayOfByte = new byte[i + i / 76 + 3];
    int m = paramArrayOfbyte.length - paramArrayOfbyte.length % 3;
    int j = 0;
    i = 0;
    int k = i;
    while (j < m) {
      byte[] arrayOfByte1 = a;
      arrayOfByte[i] = arrayOfByte1[(paramArrayOfbyte[j] & 0xFF) >> 2];
      byte b1 = paramArrayOfbyte[j];
      int n = j + 1;
      arrayOfByte[i + 1] = arrayOfByte1[(b1 & 0x3) << 4 | (paramArrayOfbyte[n] & 0xFF) >> 4];
      n = paramArrayOfbyte[n];
      int i1 = j + 2;
      arrayOfByte[i + 2] = arrayOfByte1[(n & 0xF) << 2 | (paramArrayOfbyte[i1] & 0xFF) >> 6];
      n = i + 4;
      arrayOfByte[i + 3] = arrayOfByte1[paramArrayOfbyte[i1] & 0x3F];
      if ((n - k) % 76 == 0 && n != 0) {
        i += 5;
        arrayOfByte[n] = 10;
        k++;
      } else {
        i = n;
      } 
      j += 3;
    } 
    j = paramArrayOfbyte.length % 3;
    if (j != 1) {
      if (j == 2) {
        byte[] arrayOfByte1 = a;
        arrayOfByte[i] = arrayOfByte1[(paramArrayOfbyte[m] & 0xFF) >> 2];
        j = paramArrayOfbyte[m];
        k = m + 1;
        arrayOfByte[i + 1] = arrayOfByte1[(paramArrayOfbyte[k] & 0xFF) >> 4 | (j & 0x3) << 4];
        arrayOfByte[i + 2] = arrayOfByte1[(paramArrayOfbyte[k] & 0xF) << 2];
        j = i + 4;
        arrayOfByte[i + 3] = 61;
        i = j;
      } 
    } else {
      byte[] arrayOfByte1 = a;
      arrayOfByte[i] = arrayOfByte1[(paramArrayOfbyte[m] & 0xFF) >> 2];
      arrayOfByte[i + 1] = arrayOfByte1[(paramArrayOfbyte[m] & 0x3) << 4];
      arrayOfByte[i + 2] = 61;
      j = i + 4;
      arrayOfByte[i + 3] = 61;
      i = j;
    } 
    return new String(arrayOfByte, 0, i, paramString);
  }
  
  public static byte[] a(byte[] paramArrayOfbyte) {
    return a(paramArrayOfbyte, paramArrayOfbyte.length);
  }
  
  public static byte[] a(byte[] paramArrayOfbyte, int paramInt) {
    int i = paramInt / 4 * 3;
    if (i == 0)
      return new byte[0]; 
    byte[] arrayOfByte = new byte[i];
    int j = 0;
    int k = paramInt;
    while (true) {
      i = paramArrayOfbyte[k - 1];
      paramInt = j;
      if (i != 10) {
        paramInt = j;
        if (i != 13) {
          paramInt = j;
          if (i != 32)
            if (i == 9) {
              paramInt = j;
            } else if (i == 61) {
              paramInt = j + 1;
            } else {
              byte b1 = 0;
              i = 0;
              paramInt = i;
              int m = paramInt;
              int n = paramInt;
              while (b1 < k) {
                byte b2 = paramArrayOfbyte[b1];
                paramInt = i;
                int i1 = n;
                int i2 = m;
                if (b2 != 10) {
                  paramInt = i;
                  i1 = n;
                  i2 = m;
                  if (b2 != 13) {
                    paramInt = i;
                    i1 = n;
                    i2 = m;
                    if (b2 != 32)
                      if (b2 == 9) {
                        paramInt = i;
                        i1 = n;
                        i2 = m;
                      } else {
                        if (b2 >= 65 && b2 <= 90) {
                          paramInt = b2 - 65;
                        } else if (b2 >= 97 && b2 <= 122) {
                          paramInt = b2 - 71;
                        } else if (b2 >= 48 && b2 <= 57) {
                          paramInt = b2 + 4;
                        } else if (b2 == 43) {
                          paramInt = 62;
                        } else if (b2 == 47) {
                          paramInt = 63;
                        } else {
                          return null;
                        } 
                        i1 = (byte)paramInt | n << 6;
                        paramInt = i;
                        if (m % 4 == 3) {
                          arrayOfByte[i] = (byte)((0xFF0000 & i1) >> 16);
                          arrayOfByte[i + 1] = (byte)((0xFF00 & i1) >> 8);
                          paramInt = i + 3;
                          arrayOfByte[i + 2] = (byte)(i1 & 0xFF);
                        } 
                        i2 = m + 1;
                      }  
                  } 
                } 
                b1++;
                i = paramInt;
                n = i1;
                m = i2;
              } 
              paramInt = i;
              if (j > 0) {
                k = n << j * 6;
                paramInt = i + 1;
                arrayOfByte[i] = (byte)((k & 0xFF0000) >> 16);
                if (j == 1) {
                  i += 2;
                  arrayOfByte[paramInt] = (byte)((k & 0xFF00) >> 8);
                  paramInt = i;
                } 
              } 
              paramArrayOfbyte = new byte[paramInt];
              System.arraycopy(arrayOfByte, 0, paramArrayOfbyte, 0, paramInt);
              return paramArrayOfbyte;
            }  
        } 
      } 
      k--;
      j = paramInt;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\m\b.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */