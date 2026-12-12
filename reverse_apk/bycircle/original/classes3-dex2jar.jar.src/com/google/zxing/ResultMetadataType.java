package com.google.zxing;

public enum ResultMetadataType {
  BYTE_SEGMENTS, ERASURES_CORRECTED, ERRORS_CORRECTED, ERROR_CORRECTION_LEVEL, ISSUE_NUMBER, ORIENTATION, OTHER, PDF417_EXTRA_METADATA, POSSIBLE_COUNTRY, STRUCTURED_APPEND_PARITY, STRUCTURED_APPEND_SEQUENCE, SUGGESTED_PRICE, SYMBOLOGY_IDENTIFIER, UPC_EAN_EXTENSION;
  
  private static final ResultMetadataType[] $VALUES;
  
  static {
    ResultMetadataType resultMetadataType3 = new ResultMetadataType("OTHER", 0);
    OTHER = resultMetadataType3;
    ResultMetadataType resultMetadataType4 = new ResultMetadataType("ORIENTATION", 1);
    ORIENTATION = resultMetadataType4;
    ResultMetadataType resultMetadataType7 = new ResultMetadataType("BYTE_SEGMENTS", 2);
    BYTE_SEGMENTS = resultMetadataType7;
    ResultMetadataType resultMetadataType10 = new ResultMetadataType("ERROR_CORRECTION_LEVEL", 3);
    ERROR_CORRECTION_LEVEL = resultMetadataType10;
    ResultMetadataType resultMetadataType8 = new ResultMetadataType("ERRORS_CORRECTED", 4);
    ERRORS_CORRECTED = resultMetadataType8;
    ResultMetadataType resultMetadataType11 = new ResultMetadataType("ERASURES_CORRECTED", 5);
    ERASURES_CORRECTED = resultMetadataType11;
    ResultMetadataType resultMetadataType1 = new ResultMetadataType("ISSUE_NUMBER", 6);
    ISSUE_NUMBER = resultMetadataType1;
    ResultMetadataType resultMetadataType12 = new ResultMetadataType("SUGGESTED_PRICE", 7);
    SUGGESTED_PRICE = resultMetadataType12;
    ResultMetadataType resultMetadataType2 = new ResultMetadataType("POSSIBLE_COUNTRY", 8);
    POSSIBLE_COUNTRY = resultMetadataType2;
    ResultMetadataType resultMetadataType9 = new ResultMetadataType("UPC_EAN_EXTENSION", 9);
    UPC_EAN_EXTENSION = resultMetadataType9;
    ResultMetadataType resultMetadataType13 = new ResultMetadataType("PDF417_EXTRA_METADATA", 10);
    PDF417_EXTRA_METADATA = resultMetadataType13;
    ResultMetadataType resultMetadataType5 = new ResultMetadataType("STRUCTURED_APPEND_SEQUENCE", 11);
    STRUCTURED_APPEND_SEQUENCE = resultMetadataType5;
    ResultMetadataType resultMetadataType14 = new ResultMetadataType("STRUCTURED_APPEND_PARITY", 12);
    STRUCTURED_APPEND_PARITY = resultMetadataType14;
    ResultMetadataType resultMetadataType6 = new ResultMetadataType("SYMBOLOGY_IDENTIFIER", 13);
    SYMBOLOGY_IDENTIFIER = resultMetadataType6;
    $VALUES = new ResultMetadataType[] { 
        resultMetadataType3, resultMetadataType4, resultMetadataType7, resultMetadataType10, resultMetadataType8, resultMetadataType11, resultMetadataType1, resultMetadataType12, resultMetadataType2, resultMetadataType9, 
        resultMetadataType13, resultMetadataType5, resultMetadataType14, resultMetadataType6 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\ResultMetadataType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */