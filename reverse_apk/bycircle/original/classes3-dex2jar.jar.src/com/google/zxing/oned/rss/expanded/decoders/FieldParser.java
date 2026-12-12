package com.google.zxing.oned.rss.expanded.decoders;

import com.google.zxing.NotFoundException;
import java.util.HashMap;
import java.util.Map;

final class FieldParser {
  private static final Map<String, DataLength> FOUR_DIGIT_DATA_LENGTH;
  
  private static final Map<String, DataLength> THREE_DIGIT_DATA_LENGTH;
  
  private static final Map<String, DataLength> THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH;
  
  private static final Map<String, DataLength> TWO_DIGIT_DATA_LENGTH;
  
  static {
    HashMap<Object, Object> hashMap = new HashMap<>();
    TWO_DIGIT_DATA_LENGTH = (Map)hashMap;
    hashMap.put("00", DataLength.fixed(18));
    hashMap.put("01", DataLength.fixed(14));
    hashMap.put("02", DataLength.fixed(14));
    hashMap.put("10", DataLength.variable(20));
    hashMap.put("11", DataLength.fixed(6));
    hashMap.put("12", DataLength.fixed(6));
    hashMap.put("13", DataLength.fixed(6));
    hashMap.put("15", DataLength.fixed(6));
    hashMap.put("16", DataLength.fixed(6));
    hashMap.put("17", DataLength.fixed(6));
    hashMap.put("20", DataLength.fixed(2));
    hashMap.put("21", DataLength.variable(20));
    hashMap.put("22", DataLength.variable(29));
    hashMap.put("30", DataLength.variable(8));
    hashMap.put("37", DataLength.variable(8));
    char c;
    for (c = 'Z'; c <= 'c'; c++)
      TWO_DIGIT_DATA_LENGTH.put(String.valueOf(c), DataLength.variable(30)); 
    hashMap = new HashMap<>();
    THREE_DIGIT_DATA_LENGTH = (Map)hashMap;
    hashMap.put("235", DataLength.variable(28));
    hashMap.put("240", DataLength.variable(30));
    hashMap.put("241", DataLength.variable(30));
    hashMap.put("242", DataLength.variable(6));
    hashMap.put("243", DataLength.variable(20));
    hashMap.put("250", DataLength.variable(30));
    hashMap.put("251", DataLength.variable(30));
    hashMap.put("253", DataLength.variable(30));
    hashMap.put("254", DataLength.variable(20));
    hashMap.put("255", DataLength.variable(25));
    hashMap.put("400", DataLength.variable(30));
    hashMap.put("401", DataLength.variable(30));
    hashMap.put("402", DataLength.fixed(17));
    hashMap.put("403", DataLength.variable(30));
    hashMap.put("410", DataLength.fixed(13));
    hashMap.put("411", DataLength.fixed(13));
    hashMap.put("412", DataLength.fixed(13));
    hashMap.put("413", DataLength.fixed(13));
    hashMap.put("414", DataLength.fixed(13));
    hashMap.put("415", DataLength.fixed(13));
    hashMap.put("416", DataLength.fixed(13));
    hashMap.put("417", DataLength.fixed(13));
    hashMap.put("420", DataLength.variable(20));
    hashMap.put("421", DataLength.variable(15));
    hashMap.put("422", DataLength.fixed(3));
    hashMap.put("423", DataLength.variable(15));
    hashMap.put("424", DataLength.fixed(3));
    hashMap.put("425", DataLength.variable(15));
    hashMap.put("426", DataLength.fixed(3));
    hashMap.put("427", DataLength.variable(3));
    hashMap.put("710", DataLength.variable(20));
    hashMap.put("711", DataLength.variable(20));
    hashMap.put("712", DataLength.variable(20));
    hashMap.put("713", DataLength.variable(20));
    hashMap.put("714", DataLength.variable(20));
    hashMap.put("715", DataLength.variable(20));
    THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH = new HashMap<>();
    for (c = 'Ķ'; c <= 'ļ'; c++)
      THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH.put(String.valueOf(c), DataLength.fixed(6)); 
    for (c = 'ŀ'; c <= 'ő'; c++)
      THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH.put(String.valueOf(c), DataLength.fixed(6)); 
    for (c = 'Ŕ'; c <= 'ť'; c++)
      THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH.put(String.valueOf(c), DataLength.fixed(6)); 
    for (c = 'Ũ'; c <= 'ű'; c++)
      THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH.put(String.valueOf(c), DataLength.fixed(6)); 
    Map<String, DataLength> map = THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH;
    map.put("390", DataLength.variable(15));
    map.put("391", DataLength.variable(18));
    map.put("392", DataLength.variable(15));
    map.put("393", DataLength.variable(18));
    map.put("394", DataLength.fixed(4));
    map.put("395", DataLength.fixed(6));
    map.put("703", DataLength.variable(30));
    map.put("723", DataLength.variable(30));
    map = new HashMap<>();
    FOUR_DIGIT_DATA_LENGTH = map;
    map.put("4300", DataLength.variable(35));
    map.put("4301", DataLength.variable(35));
    map.put("4302", DataLength.variable(70));
    map.put("4303", DataLength.variable(70));
    map.put("4304", DataLength.variable(70));
    map.put("4305", DataLength.variable(70));
    map.put("4306", DataLength.variable(70));
    map.put("4307", DataLength.fixed(2));
    map.put("4308", DataLength.variable(30));
    map.put("4309", DataLength.fixed(20));
    map.put("4310", DataLength.variable(35));
    map.put("4311", DataLength.variable(35));
    map.put("4312", DataLength.variable(70));
    map.put("4313", DataLength.variable(70));
    map.put("4314", DataLength.variable(70));
    map.put("4315", DataLength.variable(70));
    map.put("4316", DataLength.variable(70));
    map.put("4317", DataLength.fixed(2));
    map.put("4318", DataLength.variable(20));
    map.put("4319", DataLength.variable(30));
    map.put("4320", DataLength.variable(35));
    map.put("4321", DataLength.fixed(1));
    map.put("4322", DataLength.fixed(1));
    map.put("4323", DataLength.fixed(1));
    map.put("4324", DataLength.fixed(10));
    map.put("4325", DataLength.fixed(10));
    map.put("4326", DataLength.fixed(6));
    map.put("7001", DataLength.fixed(13));
    map.put("7002", DataLength.variable(30));
    map.put("7003", DataLength.fixed(10));
    map.put("7004", DataLength.variable(4));
    map.put("7005", DataLength.variable(12));
    map.put("7006", DataLength.fixed(6));
    map.put("7007", DataLength.variable(12));
    map.put("7008", DataLength.variable(3));
    map.put("7009", DataLength.variable(10));
    map.put("7010", DataLength.variable(2));
    map.put("7011", DataLength.variable(10));
    map.put("7020", DataLength.variable(20));
    map.put("7021", DataLength.variable(20));
    map.put("7022", DataLength.variable(20));
    map.put("7023", DataLength.variable(30));
    map.put("7040", DataLength.fixed(4));
    map.put("7240", DataLength.variable(20));
    map.put("8001", DataLength.fixed(14));
    map.put("8002", DataLength.variable(20));
    map.put("8003", DataLength.variable(30));
    map.put("8004", DataLength.variable(30));
    map.put("8005", DataLength.fixed(6));
    map.put("8006", DataLength.fixed(18));
    map.put("8007", DataLength.variable(34));
    map.put("8008", DataLength.variable(12));
    map.put("8009", DataLength.variable(50));
    map.put("8010", DataLength.variable(30));
    map.put("8011", DataLength.variable(12));
    map.put("8012", DataLength.variable(20));
    map.put("8013", DataLength.variable(25));
    map.put("8017", DataLength.fixed(18));
    map.put("8018", DataLength.fixed(18));
    map.put("8019", DataLength.variable(10));
    map.put("8020", DataLength.variable(25));
    map.put("8026", DataLength.fixed(18));
    map.put("8100", DataLength.fixed(6));
    map.put("8101", DataLength.fixed(10));
    map.put("8102", DataLength.fixed(2));
    map.put("8110", DataLength.variable(70));
    map.put("8111", DataLength.fixed(4));
    map.put("8112", DataLength.variable(70));
    map.put("8200", DataLength.variable(70));
  }
  
  static String parseFieldsInGeneralPurpose(String paramString) throws NotFoundException {
    if (paramString.isEmpty())
      return null; 
    if (paramString.length() >= 2) {
      DataLength dataLength = TWO_DIGIT_DATA_LENGTH.get(paramString.substring(0, 2));
      if (dataLength != null)
        return dataLength.variable ? processVariableAI(2, dataLength.length, paramString) : processFixedAI(2, dataLength.length, paramString); 
      if (paramString.length() >= 3) {
        String str = paramString.substring(0, 3);
        DataLength dataLength1 = THREE_DIGIT_DATA_LENGTH.get(str);
        if (dataLength1 != null)
          return dataLength1.variable ? processVariableAI(3, dataLength1.length, paramString) : processFixedAI(3, dataLength1.length, paramString); 
        if (paramString.length() >= 4) {
          DataLength dataLength2 = THREE_DIGIT_PLUS_DIGIT_DATA_LENGTH.get(str);
          if (dataLength2 != null)
            return dataLength2.variable ? processVariableAI(4, dataLength2.length, paramString) : processFixedAI(4, dataLength2.length, paramString); 
          dataLength2 = FOUR_DIGIT_DATA_LENGTH.get(paramString.substring(0, 4));
          if (dataLength2 != null)
            return dataLength2.variable ? processVariableAI(4, dataLength2.length, paramString) : processFixedAI(4, dataLength2.length, paramString); 
          throw NotFoundException.getNotFoundInstance();
        } 
        throw NotFoundException.getNotFoundInstance();
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static String processFixedAI(int paramInt1, int paramInt2, String paramString) throws NotFoundException {
    if (paramString.length() >= paramInt1) {
      String str = paramString.substring(0, paramInt1);
      int i = paramString.length();
      paramInt2 += paramInt1;
      if (i >= paramInt2) {
        String str1 = paramString.substring(paramInt1, paramInt2);
        String str2 = paramString.substring(paramInt2);
        paramString = "(" + str + ')' + str1;
        str1 = parseFieldsInGeneralPurpose(str2);
        if (str1 != null)
          paramString = paramString + str1; 
        return paramString;
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static String processVariableAI(int paramInt1, int paramInt2, String paramString) throws NotFoundException {
    String str3 = paramString.substring(0, paramInt1);
    paramInt2 = Math.min(paramString.length(), paramInt2 + paramInt1);
    String str2 = paramString.substring(paramInt1, paramInt2);
    String str1 = paramString.substring(paramInt2);
    paramString = "(" + str3 + ')' + str2;
    str1 = parseFieldsInGeneralPurpose(str1);
    if (str1 != null)
      paramString = paramString + str1; 
    return paramString;
  }
  
  private static final class DataLength {
    final int length;
    
    final boolean variable;
    
    private DataLength(boolean param1Boolean, int param1Int) {
      this.variable = param1Boolean;
      this.length = param1Int;
    }
    
    static DataLength fixed(int param1Int) {
      return new DataLength(false, param1Int);
    }
    
    static DataLength variable(int param1Int) {
      return new DataLength(true, param1Int);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\decoders\FieldParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */