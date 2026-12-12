package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.util.Map;
import java.util.regex.Pattern;

public final class EmailAddressResultParser extends ResultParser {
  private static final Pattern COMMA = Pattern.compile(",");
  
  public EmailAddressParsedResult parse(Result paramResult) {
    Map<String, String> map;
    String str = getMassagedText(paramResult);
    boolean bool = str.startsWith("mailto:");
    String[] arrayOfString = null;
    if (bool || str.startsWith("MAILTO:")) {
      String str2 = str.substring(7);
      int i = str2.indexOf('?');
      String str1 = str2;
      if (i >= 0)
        str1 = str2.substring(0, i); 
      try {
        Map<String, String> map1;
        Map<String, String> map2;
        String str3;
        Map<String, String> map3;
        str1 = urlDecode(str1);
        if (!str1.isEmpty()) {
          String[] arrayOfString1 = COMMA.split(str1);
        } else {
          str1 = null;
        } 
        map = parseNameValuePairs(str);
        if (map != null) {
          String[] arrayOfString1;
          str2 = str1;
          if (str1 == null) {
            str3 = map.get("to");
            str2 = str1;
            if (str3 != null)
              arrayOfString1 = COMMA.split(str3); 
          } 
          str1 = map.get("cc");
          if (str1 != null) {
            String[] arrayOfString4 = COMMA.split(str1);
          } else {
            str1 = null;
          } 
          String str5 = map.get("bcc");
          if (str5 != null)
            arrayOfString = COMMA.split(str5); 
          String str6 = map.get("subject");
          String str7 = map.get("body");
          String[] arrayOfString3 = arrayOfString1;
          String[] arrayOfString2 = arrayOfString;
          String str4 = str7;
        } else {
          String str4 = str1;
          Map map4 = null;
          map = null;
          map1 = map;
          map2 = map1;
          map3 = map1;
          map1 = map4;
          str3 = str4;
        } 
        return new EmailAddressParsedResult((String[])str3, (String[])map1, (String[])map, (String)map3, (String)map2);
      } catch (IllegalArgumentException illegalArgumentException) {
        return null;
      } 
    } 
    return !EmailDoCoMoResultParser.isBasicallyValidEmailAddress((String)map) ? null : new EmailAddressParsedResult((String)map);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\EmailAddressResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */