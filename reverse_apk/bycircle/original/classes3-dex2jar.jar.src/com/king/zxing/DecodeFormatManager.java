package com.king.zxing;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.DecodeHintType;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.EnumMap;
import java.util.List;
import java.util.Map;

public final class DecodeFormatManager {
  public static final Map<DecodeHintType, Object> ALL_HINTS;
  
  public static final Map<DecodeHintType, Object> CODE_128_HINTS = createDecodeHint(BarcodeFormat.CODE_128);
  
  public static final Map<DecodeHintType, Object> DEFAULT_HINTS;
  
  public static final Map<DecodeHintType, Object> ONE_DIMENSIONAL_HINTS;
  
  public static final Map<DecodeHintType, Object> QR_CODE_HINTS = createDecodeHint(BarcodeFormat.QR_CODE);
  
  public static final Map<DecodeHintType, Object> TWO_DIMENSIONAL_HINTS;
  
  static {
    EnumMap<DecodeHintType, Object> enumMap1 = new EnumMap<>(DecodeHintType.class);
    ONE_DIMENSIONAL_HINTS = enumMap1;
    EnumMap<DecodeHintType, Object> enumMap3 = new EnumMap<>(DecodeHintType.class);
    TWO_DIMENSIONAL_HINTS = enumMap3;
    EnumMap<DecodeHintType, Object> enumMap2 = new EnumMap<>(DecodeHintType.class);
    DEFAULT_HINTS = enumMap2;
    addDecodeHintTypes(enumMap4, getAllFormats());
    addDecodeHintTypes(enumMap1, getOneDimensionalFormats());
    addDecodeHintTypes(enumMap3, getTwoDimensionalFormats());
    addDecodeHintTypes(enumMap2, getDefaultFormats());
  }
  
  private DecodeFormatManager() {
    throw new AssertionError();
  }
  
  private static void addDecodeHintTypes(Map<DecodeHintType, Object> paramMap, List<BarcodeFormat> paramList) {
    paramMap.put(DecodeHintType.POSSIBLE_FORMATS, paramList);
    paramMap.put(DecodeHintType.TRY_HARDER, Boolean.TRUE);
    paramMap.put(DecodeHintType.CHARACTER_SET, "UTF-8");
  }
  
  public static Map<DecodeHintType, Object> createDecodeHint(BarcodeFormat paramBarcodeFormat) {
    EnumMap<DecodeHintType, Object> enumMap = new EnumMap<>(DecodeHintType.class);
    addDecodeHintTypes(enumMap, Collections.singletonList(paramBarcodeFormat));
    return enumMap;
  }
  
  public static Map<DecodeHintType, Object> createDecodeHints(BarcodeFormat... paramVarArgs) {
    EnumMap<DecodeHintType, Object> enumMap = new EnumMap<>(DecodeHintType.class);
    addDecodeHintTypes(enumMap, Arrays.asList(paramVarArgs));
    return enumMap;
  }
  
  private static List<BarcodeFormat> getAllFormats() {
    ArrayList<BarcodeFormat> arrayList = new ArrayList();
    arrayList.add(BarcodeFormat.AZTEC);
    arrayList.add(BarcodeFormat.CODABAR);
    arrayList.add(BarcodeFormat.CODE_39);
    arrayList.add(BarcodeFormat.CODE_93);
    arrayList.add(BarcodeFormat.CODE_128);
    arrayList.add(BarcodeFormat.DATA_MATRIX);
    arrayList.add(BarcodeFormat.EAN_8);
    arrayList.add(BarcodeFormat.EAN_13);
    arrayList.add(BarcodeFormat.ITF);
    arrayList.add(BarcodeFormat.MAXICODE);
    arrayList.add(BarcodeFormat.PDF_417);
    arrayList.add(BarcodeFormat.QR_CODE);
    arrayList.add(BarcodeFormat.RSS_14);
    arrayList.add(BarcodeFormat.RSS_EXPANDED);
    arrayList.add(BarcodeFormat.UPC_A);
    arrayList.add(BarcodeFormat.UPC_E);
    arrayList.add(BarcodeFormat.UPC_EAN_EXTENSION);
    return arrayList;
  }
  
  private static List<BarcodeFormat> getDefaultFormats() {
    ArrayList<BarcodeFormat> arrayList = new ArrayList();
    arrayList.add(BarcodeFormat.QR_CODE);
    arrayList.add(BarcodeFormat.UPC_A);
    arrayList.add(BarcodeFormat.EAN_13);
    arrayList.add(BarcodeFormat.CODE_128);
    return arrayList;
  }
  
  private static List<BarcodeFormat> getOneDimensionalFormats() {
    ArrayList<BarcodeFormat> arrayList = new ArrayList();
    arrayList.add(BarcodeFormat.CODABAR);
    arrayList.add(BarcodeFormat.CODE_39);
    arrayList.add(BarcodeFormat.CODE_93);
    arrayList.add(BarcodeFormat.CODE_128);
    arrayList.add(BarcodeFormat.EAN_8);
    arrayList.add(BarcodeFormat.EAN_13);
    arrayList.add(BarcodeFormat.ITF);
    arrayList.add(BarcodeFormat.RSS_14);
    arrayList.add(BarcodeFormat.RSS_EXPANDED);
    arrayList.add(BarcodeFormat.UPC_A);
    arrayList.add(BarcodeFormat.UPC_E);
    arrayList.add(BarcodeFormat.UPC_EAN_EXTENSION);
    return arrayList;
  }
  
  private static List<BarcodeFormat> getTwoDimensionalFormats() {
    ArrayList<BarcodeFormat> arrayList = new ArrayList();
    arrayList.add(BarcodeFormat.AZTEC);
    arrayList.add(BarcodeFormat.DATA_MATRIX);
    arrayList.add(BarcodeFormat.MAXICODE);
    arrayList.add(BarcodeFormat.PDF_417);
    arrayList.add(BarcodeFormat.QR_CODE);
    return arrayList;
  }
  
  static {
    EnumMap<DecodeHintType, Object> enumMap4 = new EnumMap<>(DecodeHintType.class);
    ALL_HINTS = enumMap4;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\zxing\DecodeFormatManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */