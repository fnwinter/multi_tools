package com.google.zxing.qrcode.decoder;

final class DataBlock {
  private final byte[] codewords;
  
  private final int numDataCodewords;
  
  private DataBlock(int paramInt, byte[] paramArrayOfbyte) {
    this.numDataCodewords = paramInt;
    this.codewords = paramArrayOfbyte;
  }
  
  static DataBlock[] getDataBlocks(byte[] paramArrayOfbyte, Version paramVersion, ErrorCorrectionLevel paramErrorCorrectionLevel) {
    if (paramArrayOfbyte.length == paramVersion.getTotalCodewords()) {
      Version.ECBlocks eCBlocks = paramVersion.getECBlocksForLevel(paramErrorCorrectionLevel);
      Version.ECB[] arrayOfECB = eCBlocks.getECBlocks();
      int k = arrayOfECB.length;
      int j = 0;
      int i = 0;
      while (j < k) {
        i += arrayOfECB[j].getCount();
        j++;
      } 
      DataBlock[] arrayOfDataBlock = new DataBlock[i];
      int n = arrayOfECB.length;
      j = 0;
      k = 0;
      while (j < n) {
        Version.ECB eCB = arrayOfECB[j];
        byte b = 0;
        while (b < eCB.getCount()) {
          int i3 = eCB.getDataCodewords();
          arrayOfDataBlock[k] = new DataBlock(i3, new byte[eCBlocks.getECCodewordsPerBlock() + i3]);
          b++;
          k++;
        } 
        j++;
      } 
      j = (arrayOfDataBlock[0]).codewords.length;
      while (--i >= 0 && (arrayOfDataBlock[i]).codewords.length != j)
        i--; 
      int i1 = i + 1;
      n = j - eCBlocks.getECCodewordsPerBlock();
      j = 0;
      i = 0;
      while (j < n) {
        byte b = 0;
        while (b < k) {
          (arrayOfDataBlock[b]).codewords[j] = paramArrayOfbyte[i];
          b++;
          i++;
        } 
        j++;
      } 
      int m = i1;
      for (j = i; m < k; j++) {
        (arrayOfDataBlock[m]).codewords[n] = paramArrayOfbyte[j];
        m++;
      } 
      int i2 = (arrayOfDataBlock[0]).codewords.length;
      for (i = n; i < i2; i++) {
        m = 0;
        while (m < k) {
          if (m < i1) {
            n = i;
          } else {
            n = i + 1;
          } 
          (arrayOfDataBlock[m]).codewords[n] = paramArrayOfbyte[j];
          m++;
          j++;
        } 
      } 
      return arrayOfDataBlock;
    } 
    throw new IllegalArgumentException();
  }
  
  byte[] getCodewords() {
    return this.codewords;
  }
  
  int getNumDataCodewords() {
    return this.numDataCodewords;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\decoder\DataBlock.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */