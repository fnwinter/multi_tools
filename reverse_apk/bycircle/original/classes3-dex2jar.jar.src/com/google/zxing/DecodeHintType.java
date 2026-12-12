package com.google.zxing;

import java.util.List;

public enum DecodeHintType {
  ALLOWED_EAN_EXTENSIONS, ALLOWED_LENGTHS, ALSO_INVERTED, ASSUME_CODE_39_CHECK_DIGIT, ASSUME_GS1, CHARACTER_SET, NEED_RESULT_POINT_CALLBACK, OTHER, POSSIBLE_FORMATS, PURE_BARCODE, RETURN_CODABAR_START_END, TRY_HARDER;
  
  private static final DecodeHintType[] $VALUES;
  
  private final Class<?> valueType;
  
  static {
    DecodeHintType decodeHintType5 = new DecodeHintType("OTHER", 0, Object.class);
    OTHER = decodeHintType5;
    DecodeHintType decodeHintType6 = new DecodeHintType("PURE_BARCODE", 1, Void.class);
    PURE_BARCODE = decodeHintType6;
    DecodeHintType decodeHintType2 = new DecodeHintType("POSSIBLE_FORMATS", 2, List.class);
    POSSIBLE_FORMATS = decodeHintType2;
    DecodeHintType decodeHintType8 = new DecodeHintType("TRY_HARDER", 3, Void.class);
    TRY_HARDER = decodeHintType8;
    DecodeHintType decodeHintType7 = new DecodeHintType("CHARACTER_SET", 4, String.class);
    CHARACTER_SET = decodeHintType7;
    DecodeHintType decodeHintType10 = new DecodeHintType("ALLOWED_LENGTHS", 5, int[].class);
    ALLOWED_LENGTHS = decodeHintType10;
    DecodeHintType decodeHintType4 = new DecodeHintType("ASSUME_CODE_39_CHECK_DIGIT", 6, Void.class);
    ASSUME_CODE_39_CHECK_DIGIT = decodeHintType4;
    DecodeHintType decodeHintType12 = new DecodeHintType("ASSUME_GS1", 7, Void.class);
    ASSUME_GS1 = decodeHintType12;
    DecodeHintType decodeHintType3 = new DecodeHintType("RETURN_CODABAR_START_END", 8, Void.class);
    RETURN_CODABAR_START_END = decodeHintType3;
    DecodeHintType decodeHintType11 = new DecodeHintType("NEED_RESULT_POINT_CALLBACK", 9, ResultPointCallback.class);
    NEED_RESULT_POINT_CALLBACK = decodeHintType11;
    DecodeHintType decodeHintType9 = new DecodeHintType("ALLOWED_EAN_EXTENSIONS", 10, int[].class);
    ALLOWED_EAN_EXTENSIONS = decodeHintType9;
    DecodeHintType decodeHintType1 = new DecodeHintType("ALSO_INVERTED", 11, Void.class);
    ALSO_INVERTED = decodeHintType1;
    $VALUES = new DecodeHintType[] { 
        decodeHintType5, decodeHintType6, decodeHintType2, decodeHintType8, decodeHintType7, decodeHintType10, decodeHintType4, decodeHintType12, decodeHintType3, decodeHintType11, 
        decodeHintType9, decodeHintType1 };
  }
  
  DecodeHintType(Class<?> paramClass) {
    this.valueType = paramClass;
  }
  
  public Class<?> getValueType() {
    return this.valueType;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\DecodeHintType.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */