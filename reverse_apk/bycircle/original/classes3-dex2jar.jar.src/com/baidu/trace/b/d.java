package com.baidu.trace.b;

public final class d {
  private static int a;
  
  private static String a(byte[] paramArrayOfbyte, int paramInt) {
    StringBuilder stringBuilder = new StringBuilder();
    int j = f.a(a(paramArrayOfbyte, 1, paramInt));
    int i = paramInt + 1;
    stringBuilder.append(j).append("\n");
    for (byte b = 0; b < j; b++) {
      String str2 = f.c(a(paramArrayOfbyte, 6, i));
      int m = f.a(a(paramArrayOfbyte, 1, i + 6));
      int k = f.a(a(paramArrayOfbyte, 1, i + 7));
      i += 8;
      String str1 = f.b(a(paramArrayOfbyte, k, i));
      i += k;
      int n = f.a(a(paramArrayOfbyte, 1, i));
      i++;
      stringBuilder.append(str2).append(" ").append(m).append(" ").append(k).append(" ").append(str1).append(" ").append(n).append("\n");
    } 
    a = i - paramInt;
    return stringBuilder.toString();
  }
  
  protected static void a(byte[] paramArrayOfbyte) {
    if (paramArrayOfbyte != null && paramArrayOfbyte.length > 0) {
      String str = f.a(paramArrayOfbyte[0]);
      if (str.substring(3, 4).equals("1")) {
        StringBuilder stringBuilder = new StringBuilder();
        int k = f.a(a(paramArrayOfbyte, 1, 1));
        stringBuilder.append(k).append("\n");
        byte b = 0;
        i = 2;
        while (b < k) {
          int m = f.a(a(paramArrayOfbyte, 1, i));
          String str1 = f.b(a(paramArrayOfbyte, m, ++i));
          m = i + m;
          i = f.a(a(paramArrayOfbyte, 2, m), 0);
          m += 2;
          String str2 = f.b(a(paramArrayOfbyte, i, m));
          i = m + i;
          stringBuilder.append(str1).append(" ").append(str2).append("\n");
          b++;
        } 
        a = i - 1;
      } else {
        i = 2;
      } 
      int j = i;
      if (str.substring(4, 5).equals("1")) {
        int k = f.a(a(paramArrayOfbyte, 1, i));
        short s1 = f.a(a(paramArrayOfbyte, 2, i + 1), 0);
        j = f.a(a(paramArrayOfbyte, 1, i + 3), 0);
        short s3 = f.a(a(paramArrayOfbyte, 2, i + 4), 0);
        short s2 = f.a(a(paramArrayOfbyte, 2, i + 6), 0);
        double d1 = (f.b(a(paramArrayOfbyte, 4, i + 8), 4) / 600000L);
        double d2 = (f.b(a(paramArrayOfbyte, 4, i + 12), 4) / 600000L);
        int m = s3 / 360;
        k + " " + s1 + " " + j + " " + m + " " + s2 + " " + d2 + " " + d1;
        j = i + 16;
      } 
      int i = j;
      if (str.substring(5, 6).equals("1")) {
        a(paramArrayOfbyte, j);
        i = j + a;
      } 
      j = i;
      if (str.substring(6, 7).equals("1")) {
        int i2 = f.a(a(paramArrayOfbyte, 1, i));
        int n = f.a(a(paramArrayOfbyte, 1, i + 1));
        j = f.a(a(paramArrayOfbyte, 2, i + 2));
        int i1 = f.a(a(paramArrayOfbyte, 2, i + 4));
        int k = f.a(a(paramArrayOfbyte, 2, i + 6));
        int i5 = f.a(a(paramArrayOfbyte, 2, i + 8));
        int i3 = f.a(a(paramArrayOfbyte, 2, i + 10));
        int i6 = f.a(a(paramArrayOfbyte, 2, i + 12));
        int m = f.a(a(paramArrayOfbyte, 2, i + 14));
        int i4 = f.a(a(paramArrayOfbyte, 2, i + 16));
        i2 + " " + n + " " + j + " " + i1 + " " + k + " " + i5 + " " + i3 + " " + i6 + " " + m + " " + i4;
        j = i + 18;
      } 
      if (str.substring(7, 8).equals("1"))
        b(paramArrayOfbyte, j); 
    } 
  }
  
  private static byte[] a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    byte b = 0;
    if (paramArrayOfbyte == null || paramArrayOfbyte.length <= 0 || paramInt1 <= 0 || paramInt2 < 0)
      return new byte[0]; 
    byte[] arrayOfByte = new byte[paramInt1];
    while (b < paramInt1 && paramInt2 < paramArrayOfbyte.length) {
      arrayOfByte[b] = paramArrayOfbyte[paramInt2];
      b++;
      paramInt2++;
    } 
    return arrayOfByte;
  }
  
  private static String b(byte[] paramArrayOfbyte, int paramInt) {
    StringBuilder stringBuilder = new StringBuilder();
    int j = f.a(a(paramArrayOfbyte, 1, paramInt));
    int i = paramInt + 1;
    stringBuilder.append(j).append("\n");
    for (byte b = 0; b < j; b++) {
      String str = f.c(a(paramArrayOfbyte, 6, i));
      int k = f.a(a(paramArrayOfbyte, 1, i + 6));
      i += 7;
      stringBuilder.append(str).append(" ").append(k).append("\n");
    } 
    a = i - paramInt;
    return stringBuilder.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */