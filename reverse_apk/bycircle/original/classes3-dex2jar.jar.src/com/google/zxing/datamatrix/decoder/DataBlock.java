package com.google.zxing.datamatrix.decoder;

final class DataBlock {
  private final byte[] codewords;
  
  private final int numDataCodewords;
  
  private DataBlock(int paramInt, byte[] paramArrayOfbyte) {
    this.numDataCodewords = paramInt;
    this.codewords = paramArrayOfbyte;
  }
  
  static DataBlock[] getDataBlocks(byte[] paramArrayOfbyte, Version paramVersion) {
    Version.ECBlocks eCBlocks = paramVersion.getECBlocks();
    Version.ECB[] arrayOfECB = eCBlocks.getECBlocks();
    int j = arrayOfECB.length;
    byte b = 0;
    int i = 0;
    while (b < j) {
      i += arrayOfECB[b].getCount();
      b++;
    } 
    DataBlock[] arrayOfDataBlock = new DataBlock[i];
    int k = arrayOfECB.length;
    i = 0;
    b = 0;
    while (i < k) {
      Version.ECB eCB = arrayOfECB[i];
      j = 0;
      while (j < eCB.getCount()) {
        int i3 = eCB.getDataCodewords();
        arrayOfDataBlock[b] = new DataBlock(i3, new byte[eCBlocks.getECCodewords() + i3]);
        j++;
        b++;
      } 
      i++;
    } 
    int n = (arrayOfDataBlock[0]).codewords.length - eCBlocks.getECCodewords();
    int i1 = n - 1;
    j = 0;
    i = 0;
    while (j < i1) {
      k = 0;
      while (k < b) {
        (arrayOfDataBlock[k]).codewords[j] = paramArrayOfbyte[i];
        k++;
        i++;
      } 
      j++;
    } 
    if (paramVersion.getVersionNumber() == 24) {
      k = 1;
    } else {
      k = 0;
    } 
    if (k != 0) {
      j = 8;
    } else {
      j = b;
    } 
    int m = 0;
    while (m < j) {
      (arrayOfDataBlock[m]).codewords[i1] = paramArrayOfbyte[i];
      m++;
      i++;
    } 
    int i2 = (arrayOfDataBlock[0]).codewords.length;
    m = i;
    for (i = n; i < i2; i++) {
      j = 0;
      while (j < b) {
        if (k != 0) {
          n = (j + 8) % b;
        } else {
          n = j;
        } 
        if (k != 0 && n > 7) {
          i1 = i - 1;
        } else {
          i1 = i;
        } 
        (arrayOfDataBlock[n]).codewords[i1] = paramArrayOfbyte[m];
        j++;
        m++;
      } 
    } 
    if (m == paramArrayOfbyte.length)
      return arrayOfDataBlock; 
    throw new IllegalArgumentException();
  }
  
  byte[] getCodewords() {
    return this.codewords;
  }
  
  int getNumDataCodewords() {
    return this.numDataCodewords;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\decoder\DataBlock.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */