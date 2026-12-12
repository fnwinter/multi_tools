package com.google.zxing;

public final class RGBLuminanceSource extends LuminanceSource {
  private final int dataHeight;
  
  private final int dataWidth;
  
  private final int left;
  
  private final byte[] luminances;
  
  private final int top;
  
  public RGBLuminanceSource(int paramInt1, int paramInt2, int[] paramArrayOfint) {
    super(paramInt1, paramInt2);
    this.dataWidth = paramInt1;
    this.dataHeight = paramInt2;
    int i = 0;
    this.left = 0;
    this.top = 0;
    paramInt2 = paramInt1 * paramInt2;
    this.luminances = new byte[paramInt2];
    for (paramInt1 = i; paramInt1 < paramInt2; paramInt1++) {
      i = paramArrayOfint[paramInt1];
      this.luminances[paramInt1] = (byte)(((i >> 16 & 0xFF) + (i >> 7 & 0x1FE) + (i & 0xFF)) / 4);
    } 
  }
  
  private RGBLuminanceSource(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    super(paramInt5, paramInt6);
    if (paramInt5 + paramInt3 <= paramInt1 && paramInt6 + paramInt4 <= paramInt2) {
      this.luminances = paramArrayOfbyte;
      this.dataWidth = paramInt1;
      this.dataHeight = paramInt2;
      this.left = paramInt3;
      this.top = paramInt4;
      return;
    } 
    throw new IllegalArgumentException("Crop rectangle does not fit within image data.");
  }
  
  public LuminanceSource crop(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    return new RGBLuminanceSource(this.luminances, this.dataWidth, this.dataHeight, this.left + paramInt1, this.top + paramInt2, paramInt3, paramInt4);
  }
  
  public byte[] getMatrix() {
    int m = getWidth();
    int k = getHeight();
    int n = this.dataWidth;
    if (m == n && k == this.dataHeight)
      return this.luminances; 
    int i1 = m * k;
    byte[] arrayOfByte = new byte[i1];
    int j = this.top * n + this.left;
    byte b = 0;
    int i = j;
    if (m == n) {
      System.arraycopy(this.luminances, j, arrayOfByte, 0, i1);
      return arrayOfByte;
    } 
    while (b < k) {
      System.arraycopy(this.luminances, i, arrayOfByte, b * m, m);
      i += this.dataWidth;
      b++;
    } 
    return arrayOfByte;
  }
  
  public byte[] getRow(int paramInt, byte[] paramArrayOfbyte) {
    int k;
    if (paramInt >= 0 && paramInt < getHeight()) {
      k = getWidth();
      if (paramArrayOfbyte != null) {
        byte[] arrayOfByte1 = paramArrayOfbyte;
        if (paramArrayOfbyte.length < k) {
          arrayOfByte1 = new byte[k];
          int i3 = this.top;
          int i5 = this.dataWidth;
          int i4 = this.left;
          System.arraycopy(this.luminances, (paramInt + i3) * i5 + i4, arrayOfByte1, 0, k);
          return arrayOfByte1;
        } 
        int n = this.top;
        int i2 = this.dataWidth;
        int i1 = this.left;
        System.arraycopy(this.luminances, (paramInt + n) * i2 + i1, arrayOfByte1, 0, k);
        return arrayOfByte1;
      } 
    } else {
      throw new IllegalArgumentException("Requested row is outside the image: " + paramInt);
    } 
    byte[] arrayOfByte = new byte[k];
    int i = this.top;
    int m = this.dataWidth;
    int j = this.left;
    System.arraycopy(this.luminances, (paramInt + i) * m + j, arrayOfByte, 0, k);
    return arrayOfByte;
  }
  
  public boolean isCropSupported() {
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\RGBLuminanceSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */