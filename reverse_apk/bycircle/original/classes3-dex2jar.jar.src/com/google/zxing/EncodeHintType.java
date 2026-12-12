package com.google.zxing;

public enum EncodeHintType {
  AZTEC_LAYERS, CHARACTER_SET, CODE128_COMPACT, DATA_MATRIX_COMPACT, DATA_MATRIX_SHAPE, ERROR_CORRECTION, FORCE_C40, FORCE_CODE_SET, GS1_FORMAT, MARGIN, MAX_SIZE, MIN_SIZE, PDF417_AUTO_ECI, PDF417_COMPACT, PDF417_COMPACTION, PDF417_DIMENSIONS, QR_COMPACT, QR_MASK_PATTERN, QR_VERSION;
  
  private static final EncodeHintType[] $VALUES;
  
  static {
    EncodeHintType encodeHintType19 = new EncodeHintType("ERROR_CORRECTION", 0);
    ERROR_CORRECTION = encodeHintType19;
    EncodeHintType encodeHintType16 = new EncodeHintType("CHARACTER_SET", 1);
    CHARACTER_SET = encodeHintType16;
    EncodeHintType encodeHintType11 = new EncodeHintType("DATA_MATRIX_SHAPE", 2);
    DATA_MATRIX_SHAPE = encodeHintType11;
    EncodeHintType encodeHintType17 = new EncodeHintType("DATA_MATRIX_COMPACT", 3);
    DATA_MATRIX_COMPACT = encodeHintType17;
    EncodeHintType encodeHintType10 = new EncodeHintType("MIN_SIZE", 4);
    MIN_SIZE = encodeHintType10;
    EncodeHintType encodeHintType7 = new EncodeHintType("MAX_SIZE", 5);
    MAX_SIZE = encodeHintType7;
    EncodeHintType encodeHintType8 = new EncodeHintType("MARGIN", 6);
    MARGIN = encodeHintType8;
    EncodeHintType encodeHintType9 = new EncodeHintType("PDF417_COMPACT", 7);
    PDF417_COMPACT = encodeHintType9;
    EncodeHintType encodeHintType12 = new EncodeHintType("PDF417_COMPACTION", 8);
    PDF417_COMPACTION = encodeHintType12;
    EncodeHintType encodeHintType5 = new EncodeHintType("PDF417_DIMENSIONS", 9);
    PDF417_DIMENSIONS = encodeHintType5;
    EncodeHintType encodeHintType6 = new EncodeHintType("PDF417_AUTO_ECI", 10);
    PDF417_AUTO_ECI = encodeHintType6;
    EncodeHintType encodeHintType14 = new EncodeHintType("AZTEC_LAYERS", 11);
    AZTEC_LAYERS = encodeHintType14;
    EncodeHintType encodeHintType18 = new EncodeHintType("QR_VERSION", 12);
    QR_VERSION = encodeHintType18;
    EncodeHintType encodeHintType4 = new EncodeHintType("QR_MASK_PATTERN", 13);
    QR_MASK_PATTERN = encodeHintType4;
    EncodeHintType encodeHintType2 = new EncodeHintType("QR_COMPACT", 14);
    QR_COMPACT = encodeHintType2;
    EncodeHintType encodeHintType1 = new EncodeHintType("GS1_FORMAT", 15);
    GS1_FORMAT = encodeHintType1;
    EncodeHintType encodeHintType13 = new EncodeHintType("FORCE_CODE_SET", 16);
    FORCE_CODE_SET = encodeHintType13;
    EncodeHintType encodeHintType15 = new EncodeHintType("FORCE_C40", 17);
    FORCE_C40 = encodeHintType15;
    EncodeHintType encodeHintType3 = new EncodeHintType("CODE128_COMPACT", 18);
    CODE128_COMPACT = encodeHintType3;
    $VALUES = new EncodeHintType[] { 
        encodeHintType19, encodeHintType16, encodeHintType11, encodeHintType17, encodeHintType10, encodeHintType7, encodeHintType8, encodeHintType9, encodeHintType12, encodeHintType5, 
        encodeHintType6, encodeHintType14, encodeHintType18, encodeHintType4, encodeHintType2, encodeHintType1, encodeHintType13, encodeHintType15, encodeHintType3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\EncodeHintType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */