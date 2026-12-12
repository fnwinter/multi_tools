package com.google.zxing.datamatrix.encoder;

final class DataMatrixSymbolInfo144 extends SymbolInfo {
  DataMatrixSymbolInfo144() {
    super(false, 1558, 620, 22, 22, 36, -1, 62);
  }
  
  public int getDataLengthForInterleavedBlock(int paramInt) {
    if (paramInt <= 8) {
      paramInt = 156;
    } else {
      paramInt = 155;
    } 
    return paramInt;
  }
  
  public int getInterleavedBlockCount() {
    return 10;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\DataMatrixSymbolInfo144.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */