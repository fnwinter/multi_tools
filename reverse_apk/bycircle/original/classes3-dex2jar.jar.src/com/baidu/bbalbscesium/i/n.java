package com.baidu.bbalbscesium.i;

class n {
  private static final int g = 16;
  
  private static final int h = 13;
  
  private static final int i = -1640531535;
  
  private static final int j = -2048144777;
  
  private static final int k = -1028477379;
  
  private static final int l = 668265263;
  
  private static final int m = 374761393;
  
  private final byte[] a = new byte[1];
  
  private final int[] b = new int[4];
  
  private final byte[] c = new byte[16];
  
  private final int d;
  
  private int e;
  
  private int f;
  
  protected n() {
    this(0);
  }
  
  protected n(int paramInt) {
    this.d = paramInt;
    b();
  }
  
  private static int a(byte[] paramArrayOfbyte, int paramInt) {
    return (int)(b(paramArrayOfbyte, paramInt, 4) & 0xFFFFFFFFL);
  }
  
  private static long b(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    if (paramInt2 <= 8) {
      long l = 0L;
      for (byte b = 0; b < paramInt2; b++)
        l |= (paramArrayOfbyte[paramInt1 + b] & 0xFFL) << b * 8; 
      return l;
    } 
    throw new IllegalArgumentException("can't read more than eight bytes into a long value");
  }
  
  private void b() {
    int[] arrayOfInt = this.b;
    int i = this.d;
    arrayOfInt[0] = 606290984 + i;
    arrayOfInt[1] = -2048144777 + i;
    arrayOfInt[2] = i;
    arrayOfInt[3] = i + 1640531535;
  }
  
  private void b(byte[] paramArrayOfbyte, int paramInt) {
    int[] arrayOfInt2 = this.b;
    int i = arrayOfInt2[0];
    int k = arrayOfInt2[1];
    int m = arrayOfInt2[2];
    int j = arrayOfInt2[3];
    i = Integer.rotateLeft(i + a(paramArrayOfbyte, paramInt) * -2048144777, 13);
    k = Integer.rotateLeft(k + a(paramArrayOfbyte, paramInt + 4) * -2048144777, 13);
    m = Integer.rotateLeft(m + a(paramArrayOfbyte, paramInt + 8) * -2048144777, 13);
    paramInt = Integer.rotateLeft(j + a(paramArrayOfbyte, paramInt + 12) * -2048144777, 13);
    int[] arrayOfInt1 = this.b;
    arrayOfInt1[0] = i * -1640531535;
    arrayOfInt1[1] = k * -1640531535;
    arrayOfInt1[2] = m * -1640531535;
    arrayOfInt1[3] = paramInt * -1640531535;
    this.f = 0;
  }
  
  protected long a() {
    int m;
    int i = this.e;
    int j = 0;
    if (i > 16) {
      i = Integer.rotateLeft(this.b[0], 1) + Integer.rotateLeft(this.b[1], 7) + Integer.rotateLeft(this.b[2], 12) + Integer.rotateLeft(this.b[3], 18);
    } else {
      i = this.b[2] + 374761393;
    } 
    int k = i + this.e;
    int i1 = this.f;
    i = j;
    j = k;
    while (true) {
      k = j;
      m = i;
      if (i <= i1 - 4) {
        j = Integer.rotateLeft(j + a(this.c, i) * -1028477379, 17) * 668265263;
        i += 4;
        continue;
      } 
      break;
    } 
    while (m < this.f) {
      k = Integer.rotateLeft(k + (this.c[m] & 0xFF) * 374761393, 11) * -1640531535;
      m++;
    } 
    i = (k ^ k >>> 15) * -2048144777;
    i = (i ^ i >>> 13) * -1028477379;
    return (i ^ i >>> 16) & 0xFFFFFFFFL;
  }
  
  protected void a(int paramInt) {
    byte[] arrayOfByte = this.a;
    arrayOfByte[0] = (byte)(paramInt & 0xFF);
    a(arrayOfByte, 0, 1);
  }
  
  protected void a(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    if (paramInt2 <= 0)
      return; 
    this.e += paramInt2;
    int i = paramInt1 + paramInt2;
    int j = this.f;
    if (j + paramInt2 < 16) {
      System.arraycopy(paramArrayOfbyte, paramInt1, this.c, j, paramInt2);
      this.f += paramInt2;
      return;
    } 
    paramInt2 = paramInt1;
    if (j > 0) {
      paramInt2 = 16 - j;
      System.arraycopy(paramArrayOfbyte, paramInt1, this.c, j, paramInt2);
      b(this.c, 0);
      paramInt2 = paramInt1 + paramInt2;
    } 
    while (paramInt2 <= i - 16) {
      b(paramArrayOfbyte, paramInt2);
      paramInt2 += 16;
    } 
    if (paramInt2 < i) {
      paramInt1 = i - paramInt2;
      this.f = paramInt1;
      System.arraycopy(paramArrayOfbyte, paramInt2, this.c, 0, paramInt1);
    } 
  }
  
  protected void c() {
    b();
    this.e = 0;
    this.f = 0;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\i\n.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */