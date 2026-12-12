package com.google.zxing.pdf417.encoder;

public final class BarcodeMatrix {
  private int currentRow;
  
  private final int height;
  
  private final BarcodeRow[] matrix;
  
  private final int width;
  
  BarcodeMatrix(int paramInt1, int paramInt2) {
    BarcodeRow[] arrayOfBarcodeRow = new BarcodeRow[paramInt1];
    this.matrix = arrayOfBarcodeRow;
    int i = arrayOfBarcodeRow.length;
    for (byte b = 0; b < i; b++)
      this.matrix[b] = new BarcodeRow((paramInt2 + 4) * 17 + 1); 
    this.width = paramInt2 * 17;
    this.height = paramInt1;
    this.currentRow = -1;
  }
  
  BarcodeRow getCurrentRow() {
    return this.matrix[this.currentRow];
  }
  
  public byte[][] getMatrix() {
    return getScaledMatrix(1, 1);
  }
  
  public byte[][] getScaledMatrix(int paramInt1, int paramInt2) {
    int j = this.height;
    int i = this.width;
    byte b = 0;
    byte[][] arrayOfByte = new byte[j * paramInt2][i * paramInt1];
    i = this.height * paramInt2;
    while (b < i) {
      arrayOfByte[i - b - 1] = this.matrix[b / paramInt2].getScaledRow(paramInt1);
      b++;
    } 
    return arrayOfByte;
  }
  
  void set(int paramInt1, int paramInt2, byte paramByte) {
    this.matrix[paramInt2].set(paramInt1, paramByte);
  }
  
  void startRow() {
    this.currentRow++;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\encoder\BarcodeMatrix.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */