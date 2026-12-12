package com.google.zxing.client.result;

import com.google.zxing.Result;

public final class AddressBookDoCoMoResultParser extends AbstractDoCoMoResultParser {
  private static String parseName(String paramString) {
    int i = paramString.indexOf(',');
    String str = paramString;
    if (i >= 0)
      str = paramString.substring(i + 1) + ' ' + paramString.substring(0, i); 
    return str;
  }
  
  public AddressBookParsedResult parse(Result paramResult) {
    String str4 = getMassagedText(paramResult);
    if (!str4.startsWith("MECARD:"))
      return null; 
    String[] arrayOfString1 = matchDoCoMoPrefixedField("N:", str4);
    if (arrayOfString1 == null)
      return null; 
    String str2 = parseName(arrayOfString1[0]);
    String str5 = matchSingleDoCoMoPrefixedField("SOUND:", str4, true);
    String[] arrayOfString3 = matchDoCoMoPrefixedField("TEL:", str4);
    String[] arrayOfString2 = matchDoCoMoPrefixedField("EMAIL:", str4);
    String str3 = matchSingleDoCoMoPrefixedField("NOTE:", str4, false);
    String[] arrayOfString4 = matchDoCoMoPrefixedField("ADR:", str4);
    String str1 = matchSingleDoCoMoPrefixedField("BDAY:", str4, true);
    if (!isStringOfDigits(str1, 8))
      str1 = null; 
    String[] arrayOfString5 = matchDoCoMoPrefixedField("URL:", str4);
    str4 = matchSingleDoCoMoPrefixedField("ORG:", str4, true);
    return new AddressBookParsedResult(maybeWrap(str2), null, str5, arrayOfString3, null, arrayOfString2, null, null, str3, arrayOfString4, null, str4, str1, null, arrayOfString5, null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\AddressBookDoCoMoResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */