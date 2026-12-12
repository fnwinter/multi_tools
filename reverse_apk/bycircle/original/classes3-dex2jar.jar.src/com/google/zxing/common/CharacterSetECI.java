package com.google.zxing.common;

import com.google.zxing.FormatException;
import java.nio.charset.Charset;
import java.util.HashMap;
import java.util.Map;

public enum CharacterSetECI {
  ASCII, Big5, Cp1250, Cp1251, Cp1252, Cp1256, Cp437, EUC_KR, GB18030, ISO8859_1, ISO8859_10, ISO8859_11, ISO8859_13, ISO8859_14, ISO8859_15, ISO8859_16, ISO8859_2, ISO8859_3, ISO8859_4, ISO8859_5, ISO8859_6, ISO8859_7, ISO8859_8, ISO8859_9, SJIS, UTF8, UnicodeBigUnmarked;
  
  private static final CharacterSetECI[] $VALUES;
  
  private static final Map<String, CharacterSetECI> NAME_TO_ECI;
  
  private static final Map<Integer, CharacterSetECI> VALUE_TO_ECI;
  
  private final String[] otherEncodingNames;
  
  private final int[] values;
  
  static {
    CharacterSetECI characterSetECI17 = new CharacterSetECI("Cp437", 0, new int[] { 0, 2 }, new String[0]);
    Cp437 = characterSetECI17;
    CharacterSetECI characterSetECI16 = new CharacterSetECI("ISO8859_1", 1, new int[] { 1, 3 }, new String[] { "ISO-8859-1" });
    ISO8859_1 = characterSetECI16;
    CharacterSetECI characterSetECI14 = new CharacterSetECI("ISO8859_2", 2, 4, new String[] { "ISO-8859-2" });
    ISO8859_2 = characterSetECI14;
    CharacterSetECI characterSetECI2 = new CharacterSetECI("ISO8859_3", 3, 5, new String[] { "ISO-8859-3" });
    ISO8859_3 = characterSetECI2;
    CharacterSetECI characterSetECI25 = new CharacterSetECI("ISO8859_4", 4, 6, new String[] { "ISO-8859-4" });
    ISO8859_4 = characterSetECI25;
    CharacterSetECI characterSetECI6 = new CharacterSetECI("ISO8859_5", 5, 7, new String[] { "ISO-8859-5" });
    ISO8859_5 = characterSetECI6;
    CharacterSetECI characterSetECI26 = new CharacterSetECI("ISO8859_6", 6, 8, new String[] { "ISO-8859-6" });
    ISO8859_6 = characterSetECI26;
    CharacterSetECI characterSetECI18 = new CharacterSetECI("ISO8859_7", 7, 9, new String[] { "ISO-8859-7" });
    ISO8859_7 = characterSetECI18;
    CharacterSetECI characterSetECI15 = new CharacterSetECI("ISO8859_8", 8, 10, new String[] { "ISO-8859-8" });
    ISO8859_8 = characterSetECI15;
    CharacterSetECI characterSetECI22 = new CharacterSetECI("ISO8859_9", 9, 11, new String[] { "ISO-8859-9" });
    ISO8859_9 = characterSetECI22;
    CharacterSetECI characterSetECI4 = new CharacterSetECI("ISO8859_10", 10, 12, new String[] { "ISO-8859-10" });
    ISO8859_10 = characterSetECI4;
    CharacterSetECI characterSetECI3 = new CharacterSetECI("ISO8859_11", 11, 13, new String[] { "ISO-8859-11" });
    ISO8859_11 = characterSetECI3;
    CharacterSetECI characterSetECI20 = new CharacterSetECI("ISO8859_13", 12, 15, new String[] { "ISO-8859-13" });
    ISO8859_13 = characterSetECI20;
    CharacterSetECI characterSetECI21 = new CharacterSetECI("ISO8859_14", 13, 16, new String[] { "ISO-8859-14" });
    ISO8859_14 = characterSetECI21;
    CharacterSetECI characterSetECI10 = new CharacterSetECI("ISO8859_15", 14, 17, new String[] { "ISO-8859-15" });
    ISO8859_15 = characterSetECI10;
    CharacterSetECI characterSetECI7 = new CharacterSetECI("ISO8859_16", 15, 18, new String[] { "ISO-8859-16" });
    ISO8859_16 = characterSetECI7;
    CharacterSetECI characterSetECI8 = new CharacterSetECI("SJIS", 16, 20, new String[] { "Shift_JIS" });
    SJIS = characterSetECI8;
    CharacterSetECI characterSetECI12 = new CharacterSetECI("Cp1250", 17, 21, new String[] { "windows-1250" });
    Cp1250 = characterSetECI12;
    CharacterSetECI characterSetECI23 = new CharacterSetECI("Cp1251", 18, 22, new String[] { "windows-1251" });
    Cp1251 = characterSetECI23;
    CharacterSetECI characterSetECI9 = new CharacterSetECI("Cp1252", 19, 23, new String[] { "windows-1252" });
    Cp1252 = characterSetECI9;
    CharacterSetECI characterSetECI13 = new CharacterSetECI("Cp1256", 20, 24, new String[] { "windows-1256" });
    Cp1256 = characterSetECI13;
    CharacterSetECI characterSetECI11 = new CharacterSetECI("UnicodeBigUnmarked", 21, 25, new String[] { "UTF-16BE", "UnicodeBig" });
    UnicodeBigUnmarked = characterSetECI11;
    CharacterSetECI characterSetECI19 = new CharacterSetECI("UTF8", 22, 26, new String[] { "UTF-8" });
    UTF8 = characterSetECI19;
    CharacterSetECI characterSetECI5 = new CharacterSetECI("ASCII", 23, new int[] { 27, 170 }, new String[] { "US-ASCII" });
    ASCII = characterSetECI5;
    characterSetECI1 = new CharacterSetECI("Big5", 24, 28);
    Big5 = characterSetECI1;
    CharacterSetECI characterSetECI24 = new CharacterSetECI("GB18030", 25, 29, new String[] { "GB2312", "EUC_CN", "GBK" });
    GB18030 = characterSetECI24;
    CharacterSetECI characterSetECI27 = new CharacterSetECI("EUC_KR", 26, 30, new String[] { "EUC-KR" });
    EUC_KR = characterSetECI27;
    $VALUES = new CharacterSetECI[] { 
        characterSetECI17, characterSetECI16, characterSetECI14, characterSetECI2, characterSetECI25, characterSetECI6, characterSetECI26, characterSetECI18, characterSetECI15, characterSetECI22, 
        characterSetECI4, characterSetECI3, characterSetECI20, characterSetECI21, characterSetECI10, characterSetECI7, characterSetECI8, characterSetECI12, characterSetECI23, characterSetECI9, 
        characterSetECI13, characterSetECI11, characterSetECI19, characterSetECI5, characterSetECI1, characterSetECI24, characterSetECI27 };
    VALUE_TO_ECI = new HashMap<>();
    NAME_TO_ECI = new HashMap<>();
    for (CharacterSetECI characterSetECI1 : values()) {
      if (Charset.isSupported(characterSetECI1.name())) {
        for (int i : characterSetECI1.values)
          VALUE_TO_ECI.put(Integer.valueOf(i), characterSetECI1); 
        NAME_TO_ECI.put(characterSetECI1.name(), characterSetECI1);
        for (String str : characterSetECI1.otherEncodingNames)
          NAME_TO_ECI.put(str, characterSetECI1); 
      } 
    } 
  }
  
  CharacterSetECI(int paramInt1, String... paramVarArgs) {
    this.values = new int[] { paramInt1 };
    this.otherEncodingNames = paramVarArgs;
  }
  
  CharacterSetECI(int[] paramArrayOfint, String... paramVarArgs) {
    this.values = paramArrayOfint;
    this.otherEncodingNames = paramVarArgs;
  }
  
  public static CharacterSetECI getCharacterSetECI(Charset paramCharset) {
    return NAME_TO_ECI.get(paramCharset.name());
  }
  
  public static CharacterSetECI getCharacterSetECIByName(String paramString) {
    return NAME_TO_ECI.get(paramString);
  }
  
  public static CharacterSetECI getCharacterSetECIByValue(int paramInt) throws FormatException {
    if (paramInt >= 0 && paramInt < 900)
      return VALUE_TO_ECI.get(Integer.valueOf(paramInt)); 
    throw FormatException.getFormatInstance();
  }
  
  public Charset getCharset() {
    return Charset.forName(name());
  }
  
  public int getValue() {
    return this.values[0];
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\CharacterSetECI.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */