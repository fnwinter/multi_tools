package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.util.ArrayList;

public final class BizcardResultParser extends AbstractDoCoMoResultParser {
  private static String buildName(String paramString1, String paramString2) {
    if (paramString1 == null)
      return paramString2; 
    if (paramString2 != null)
      paramString1 = paramString1 + ' ' + paramString2; 
    return paramString1;
  }
  
  private static String[] buildPhoneNumbers(String paramString1, String paramString2, String paramString3) {
    ArrayList<String> arrayList = new ArrayList(3);
    if (paramString1 != null)
      arrayList.add(paramString1); 
    if (paramString2 != null)
      arrayList.add(paramString2); 
    if (paramString3 != null)
      arrayList.add(paramString3); 
    int i = arrayList.size();
    return (i == 0) ? null : arrayList.<String>toArray(new String[i]);
  }
  
  public AddressBookParsedResult parse(Result paramResult) {
    String str7 = getMassagedText(paramResult);
    if (!str7.startsWith("BIZCARD:"))
      return null; 
    String str3 = buildName(matchSingleDoCoMoPrefixedField("N:", str7, true), matchSingleDoCoMoPrefixedField("X:", str7, true));
    String str1 = matchSingleDoCoMoPrefixedField("T:", str7, true);
    String str5 = matchSingleDoCoMoPrefixedField("C:", str7, true);
    String[] arrayOfString = matchDoCoMoPrefixedField("A:", str7);
    String str2 = matchSingleDoCoMoPrefixedField("B:", str7, true);
    String str4 = matchSingleDoCoMoPrefixedField("M:", str7, true);
    String str6 = matchSingleDoCoMoPrefixedField("F:", str7, true);
    str7 = matchSingleDoCoMoPrefixedField("E:", str7, true);
    return new AddressBookParsedResult(maybeWrap(str3), null, null, buildPhoneNumbers(str2, str4, str6), null, maybeWrap(str7), null, null, null, arrayOfString, null, str5, null, str1, null, null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\BizcardResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */