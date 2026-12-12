package com.google.zxing;

public final class PlanarYUVLuminanceSource extends LuminanceSource {
  private static final int THUMBNAIL_SCALE_FACTOR = 2;
  
  private final int dataHeight;
  
  private final int dataWidth;
  
  private final int left;
  
  private final int top;
  
  private final byte[] yuvData;
  
  public PlanarYUVLuminanceSource(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6, boolean paramBoolean) {
    super(paramInt5, paramInt6);
    if (paramInt3 + paramInt5 <= paramInt1 && paramInt4 + paramInt6 <= paramInt2) {
      this.yuvData = paramArrayOfbyte;
      this.dataWidth = paramInt1;
      this.dataHeight = paramInt2;
      this.left = paramInt3;
      this.top = paramInt4;
      if (paramBoolean)
        reverseHorizontal(paramInt5, paramInt6); 
      return;
    } 
    throw new IllegalArgumentException("Crop rectangle does not fit within image data.");
  }
  
  private void reverseHorizontal(int paramInt1, int paramInt2) {
    byte[] arrayOfByte = this.yuvData;
    int i = this.top * this.dataWidth + this.left;
    byte b = 0;
    while (b < paramInt2) {
      int m = paramInt1 / 2;
      int k = i + paramInt1 - 1;
      int j = i;
      while (j < m + i) {
        byte b1 = arrayOfByte[j];
        arrayOfByte[j] = arrayOfByte[k];
        arrayOfByte[k] = b1;
        j++;
        k--;
      } 
      b++;
      i += this.dataWidth;
    } 
  }
  
  public LuminanceSource crop(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    return new PlanarYUVLuminanceSource(this.yuvData, this.dataWidth, this.dataHeight, this.left + paramInt1, this.top + paramInt2, paramInt3, paramInt4, false);
  }
  
  public byte[] getMatrix() {
    int k = getWidth();
    int m = getHeight();
    int n = this.dataWidth;
    if (k == n && m == this.dataHeight)
      return this.yuvData; 
    int i1 = k * m;
    byte[] arrayOfByte = new byte[i1];
    int j = this.top * n + this.left;
    byte b = 0;
    int i = j;
    if (k == n) {
      System.arraycopy(this.yuvData, j, arrayOfByte, 0, i1);
      return arrayOfByte;
    } 
    while (b < m) {
      System.arraycopy(this.yuvData, i, arrayOfByte, b * k, k);
      i += this.dataWidth;
      b++;
    } 
    return arrayOfByte;
  }
  
  public byte[] getRow(int paramInt, byte[] paramArrayOfbyte) {
    int m;
    if (paramInt >= 0 && paramInt < getHeight()) {
      m = getWidth();
      if (paramArrayOfbyte != null) {
        byte[] arrayOfByte1 = paramArrayOfbyte;
        if (paramArrayOfbyte.length < m) {
          arrayOfByte1 = new byte[m];
          int i4 = this.top;
          int i5 = this.dataWidth;
          int i3 = this.left;
          System.arraycopy(this.yuvData, (paramInt + i4) * i5 + i3, arrayOfByte1, 0, m);
          return arrayOfByte1;
        } 
        int i1 = this.top;
        int i2 = this.dataWidth;
        int n = this.left;
        System.arraycopy(this.yuvData, (paramInt + i1) * i2 + n, arrayOfByte1, 0, m);
        return arrayOfByte1;
      } 
    } else {
      throw new IllegalArgumentException("Requested row is outside the image: " + paramInt);
    } 
    byte[] arrayOfByte = new byte[m];
    int j = this.top;
    int k = this.dataWidth;
    int i = this.left;
    System.arraycopy(this.yuvData, (paramInt + j) * k + i, arrayOfByte, 0, m);
    return arrayOfByte;
  }
  
  public int getThumbnailHeight() {
    return getHeight() / 2;
  }
  
  public int getThumbnailWidth() {
    return getWidth() / 2;
  }
  
  public boolean isCropSupported() {
    return true;
  }
  
  public int[] renderThumbnail() {
    int j = getWidth() / 2;
    int k = getHeight() / 2;
    int[] arrayOfInt = new int[j * k];
    byte[] arrayOfByte = this.yuvData;
    int i = this.top * this.dataWidth + this.left;
    for (byte b = 0; b < k; b++) {
      for (byte b1 = 0; b1 < j; b1++)
        arrayOfInt[b * j + b1] = (arrayOfByte[b1 * 2 + i] & 0xFF) * 65793 | 0xFF000000; 
      i += this.dataWidth * 2;
    } 
    return arrayOfInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\PlanarYUVLuminanceSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */