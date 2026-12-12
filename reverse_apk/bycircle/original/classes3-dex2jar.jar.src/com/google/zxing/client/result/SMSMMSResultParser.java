package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Map;

public final class SMSMMSResultParser extends ResultParser {
  private static void addNumberVia(Collection<String> paramCollection1, Collection<String> paramCollection2, String paramString) {
    int i = paramString.indexOf(';');
    Collection collection = null;
    if (i < 0) {
      paramCollection1.add(paramString);
      paramCollection2.add(null);
    } else {
      String str;
      paramCollection1.add(paramString.substring(0, i));
      paramString = paramString.substring(i + 1);
      paramCollection1 = collection;
      if (paramString.startsWith("via="))
        str = paramString.substring(4); 
      paramCollection2.add(str);
    } 
  }
  
  public SMSParsedResult parse(Result paramResult) {
    String str2 = getMassagedText(paramResult);
    boolean bool = str2.startsWith("sms:");
    String str1 = null;
    if (!bool && !str2.startsWith("SMS:") && !str2.startsWith("mms:") && !str2.startsWith("MMS:"))
      return null; 
    Map<String, String> map = parseNameValuePairs(str2);
    if (map != null && !map.isEmpty()) {
      str1 = map.get("subject");
      String str = map.get("body");
      i = 1;
    } else {
      i = 0;
      map = null;
    } 
    int j = str2.indexOf('?', 4);
    if (j < 0 || !i) {
      str2 = str2.substring(4);
    } else {
      str2 = str2.substring(4, j);
    } 
    ArrayList<String> arrayList1 = new ArrayList(1);
    ArrayList<String> arrayList2 = new ArrayList(1);
    int i = -1;
    while (true) {
      int k = i + 1;
      j = str2.indexOf(',', k);
      if (j > i) {
        addNumberVia(arrayList1, arrayList2, str2.substring(k, j));
        i = j;
        continue;
      } 
      addNumberVia(arrayList1, arrayList2, str2.substring(k));
      return new SMSParsedResult(arrayList1.<String>toArray(EMPTY_STR_ARRAY), arrayList2.<String>toArray(EMPTY_STR_ARRAY), str1, (String)map);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\SMSMMSResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */