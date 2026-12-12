package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.util.ArrayList;

public final class AddressBookAUResultParser extends ResultParser {
  private static String[] matchMultipleValuePrefix(String paramString1, String paramString2) {
    ArrayList<String> arrayList = null;
    byte b = 1;
    while (b <= 3) {
      String str = matchSinglePrefixedField(paramString1 + b + ':', paramString2, '\r', true);
      if (str == null)
        break; 
      ArrayList<String> arrayList1 = arrayList;
      if (arrayList == null)
        arrayList1 = new ArrayList(3); 
      arrayList1.add(str);
      b++;
      arrayList = arrayList1;
    } 
    return (arrayList == null) ? null : arrayList.<String>toArray(EMPTY_STR_ARRAY);
  }
  
  public AddressBookParsedResult parse(Result paramResult) {
    String[] arrayOfString1;
    String str4 = getMassagedText(paramResult);
    boolean bool = str4.contains("MEMORY");
    paramResult = null;
    if (!bool || !str4.contains("\r\n"))
      return null; 
    String str1 = matchSinglePrefixedField("NAME1:", str4, '\r', true);
    String str3 = matchSinglePrefixedField("NAME2:", str4, '\r', true);
    String[] arrayOfString2 = matchMultipleValuePrefix("TEL", str4);
    String[] arrayOfString3 = matchMultipleValuePrefix("MAIL", str4);
    String str2 = matchSinglePrefixedField("MEMORY:", str4, '\r', false);
    str4 = matchSinglePrefixedField("ADD:", str4, '\r', true);
    if (str4 != null) {
      arrayOfString1 = new String[1];
      arrayOfString1[0] = str4;
    } 
    return new AddressBookParsedResult(maybeWrap(str1), null, str3, arrayOfString2, null, arrayOfString3, null, null, str2, arrayOfString1, null, null, null, null, null, null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\AddressBookAUResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */