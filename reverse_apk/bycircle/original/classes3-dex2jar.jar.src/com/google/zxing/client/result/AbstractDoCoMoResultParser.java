package com.google.zxing.client.result;

abstract class AbstractDoCoMoResultParser extends ResultParser {
  static String[] matchDoCoMoPrefixedField(String paramString1, String paramString2) {
    return matchPrefixedField(paramString1, paramString2, ';', true);
  }
  
  static String matchSingleDoCoMoPrefixedField(String paramString1, String paramString2, boolean paramBoolean) {
    return matchSinglePrefixedField(paramString1, paramString2, ';', paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\AbstractDoCoMoResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */