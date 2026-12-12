package com.google.zxing.pdf417.encoder;

final class BarcodeRow {
  private int currentLocation;
  
  private final byte[] row;
  
  BarcodeRow(int paramInt) {
    this.row = new byte[paramInt];
    this.currentLocation = 0;
  }
  
  private void set(int paramInt, boolean paramBoolean) {
    this.row[paramInt] = (byte)paramBoolean;
  }
  
  void addBar(boolean paramBoolean, int paramInt) {
    for (byte b = 0; b < paramInt; b++) {
      int i = this.currentLocation;
      this.currentLocation = i + 1;
      set(i, paramBoolean);
    } 
  }
  
  byte[] getScaledRow(int paramInt) {
    int i = this.row.length * paramInt;
    byte[] arrayOfByte = new byte[i];
    for (byte b = 0; b < i; b++)
      arrayOfByte[b] = this.row[b / paramInt]; 
    return arrayOfByte;
  }
  
  void set(int paramInt, byte paramByte) {
    this.row[paramInt] = paramByte;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\encoder\BarcodeRow.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */