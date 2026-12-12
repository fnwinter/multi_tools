package com.google.zxing;

public enum BarcodeFormat {
  AZTEC, CODABAR, CODE_128, CODE_39, CODE_93, DATA_MATRIX, EAN_13, EAN_8, ITF, MAXICODE, PDF_417, QR_CODE, RSS_14, RSS_EXPANDED, UPC_A, UPC_E, UPC_EAN_EXTENSION;
  
  private static final BarcodeFormat[] $VALUES;
  
  static {
    BarcodeFormat barcodeFormat14 = new BarcodeFormat("AZTEC", 0);
    AZTEC = barcodeFormat14;
    BarcodeFormat barcodeFormat17 = new BarcodeFormat("CODABAR", 1);
    CODABAR = barcodeFormat17;
    BarcodeFormat barcodeFormat13 = new BarcodeFormat("CODE_39", 2);
    CODE_39 = barcodeFormat13;
    BarcodeFormat barcodeFormat11 = new BarcodeFormat("CODE_93", 3);
    CODE_93 = barcodeFormat11;
    BarcodeFormat barcodeFormat1 = new BarcodeFormat("CODE_128", 4);
    CODE_128 = barcodeFormat1;
    BarcodeFormat barcodeFormat4 = new BarcodeFormat("DATA_MATRIX", 5);
    DATA_MATRIX = barcodeFormat4;
    BarcodeFormat barcodeFormat12 = new BarcodeFormat("EAN_8", 6);
    EAN_8 = barcodeFormat12;
    BarcodeFormat barcodeFormat7 = new BarcodeFormat("EAN_13", 7);
    EAN_13 = barcodeFormat7;
    BarcodeFormat barcodeFormat5 = new BarcodeFormat("ITF", 8);
    ITF = barcodeFormat5;
    BarcodeFormat barcodeFormat3 = new BarcodeFormat("MAXICODE", 9);
    MAXICODE = barcodeFormat3;
    BarcodeFormat barcodeFormat9 = new BarcodeFormat("PDF_417", 10);
    PDF_417 = barcodeFormat9;
    BarcodeFormat barcodeFormat16 = new BarcodeFormat("QR_CODE", 11);
    QR_CODE = barcodeFormat16;
    BarcodeFormat barcodeFormat10 = new BarcodeFormat("RSS_14", 12);
    RSS_14 = barcodeFormat10;
    BarcodeFormat barcodeFormat15 = new BarcodeFormat("RSS_EXPANDED", 13);
    RSS_EXPANDED = barcodeFormat15;
    BarcodeFormat barcodeFormat2 = new BarcodeFormat("UPC_A", 14);
    UPC_A = barcodeFormat2;
    BarcodeFormat barcodeFormat6 = new BarcodeFormat("UPC_E", 15);
    UPC_E = barcodeFormat6;
    BarcodeFormat barcodeFormat8 = new BarcodeFormat("UPC_EAN_EXTENSION", 16);
    UPC_EAN_EXTENSION = barcodeFormat8;
    $VALUES = new BarcodeFormat[] { 
        barcodeFormat14, barcodeFormat17, barcodeFormat13, barcodeFormat11, barcodeFormat1, barcodeFormat4, barcodeFormat12, barcodeFormat7, barcodeFormat5, barcodeFormat3, 
        barcodeFormat9, barcodeFormat16, barcodeFormat10, barcodeFormat15, barcodeFormat2, barcodeFormat6, barcodeFormat8 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\BarcodeFormat.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */