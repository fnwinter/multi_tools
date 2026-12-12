package com.google.zxing.client.result;

import com.google.zxing.Result;

public final class WifiResultParser extends ResultParser {
  public WifiParsedResult parse(Result paramResult) {
    String str1 = getMassagedText(paramResult);
    if (!str1.startsWith("WIFI:"))
      return null; 
    String str5 = str1.substring("WIFI:".length());
    String str6 = matchSinglePrefixedField("S:", str5, ';', false);
    if (str6 == null || str6.isEmpty())
      return null; 
    String str4 = matchSinglePrefixedField("P:", str5, ';', false);
    str1 = matchSinglePrefixedField("T:", str5, ';', false);
    String str2 = str1;
    if (str1 == null)
      str2 = "nopass"; 
    str1 = matchSinglePrefixedField("PH2:", str5, ';', false);
    String str3 = matchSinglePrefixedField("H:", str5, ';', false);
    if (str3 != null) {
      if (str1 != null || "true".equalsIgnoreCase(str3) || "false".equalsIgnoreCase(str3)) {
        boolean bool1 = Boolean.parseBoolean(str3);
        return new WifiParsedResult(str2, str6, str4, bool1, matchSinglePrefixedField("I:", str5, ';', false), matchSinglePrefixedField("A:", str5, ';', false), matchSinglePrefixedField("E:", str5, ';', false), str1);
      } 
      str1 = str3;
    } 
    boolean bool = false;
    return new WifiParsedResult(str2, str6, str4, bool, matchSinglePrefixedField("I:", str5, ';', false), matchSinglePrefixedField("A:", str5, ';', false), matchSinglePrefixedField("E:", str5, ';', false), str1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\WifiResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */