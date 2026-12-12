package com.google.zxing.client.result;

import com.google.zxing.Result;
import java.util.List;

public final class VEventResultParser extends ResultParser {
  private static String matchSingleVCardPrefixedField(CharSequence paramCharSequence, String paramString) {
    List<String> list = VCardResultParser.matchSingleVCardPrefixedField(paramCharSequence, paramString, true, false);
    return (list == null || list.isEmpty()) ? null : list.get(0);
  }
  
  private static String[] matchVCardPrefixedField(CharSequence paramCharSequence, String paramString) {
    List<List<String>> list = VCardResultParser.matchVCardPrefixedField(paramCharSequence, paramString, true, false);
    if (list == null || list.isEmpty())
      return null; 
    int i = list.size();
    String[] arrayOfString = new String[i];
    for (byte b = 0; b < i; b++)
      arrayOfString[b] = ((List<String>)list.get(b)).get(0); 
    return arrayOfString;
  }
  
  private static String stripMailto(String paramString) {
    null = paramString;
    if (paramString != null) {
      if (!paramString.startsWith("mailto:")) {
        null = paramString;
        return paramString.startsWith("MAILTO:") ? paramString.substring(7) : null;
      } 
    } else {
      return null;
    } 
    return paramString.substring(7);
  }
  
  public CalendarParsedResult parse(Result paramResult) {
    double d1;
    double d2;
    String str8 = getMassagedText(paramResult);
    if (str8.indexOf("BEGIN:VEVENT") < 0)
      return null; 
    String str4 = matchSingleVCardPrefixedField("SUMMARY", str8);
    String str2 = matchSingleVCardPrefixedField("DTSTART", str8);
    if (str2 == null)
      return null; 
    String str5 = matchSingleVCardPrefixedField("DTEND", str8);
    String str3 = matchSingleVCardPrefixedField("DURATION", str8);
    String str6 = matchSingleVCardPrefixedField("LOCATION", str8);
    String str7 = stripMailto(matchSingleVCardPrefixedField("ORGANIZER", str8));
    String[] arrayOfString = matchVCardPrefixedField("ATTENDEE", str8);
    if (arrayOfString != null)
      for (byte b = 0; b < arrayOfString.length; b++)
        arrayOfString[b] = stripMailto(arrayOfString[b]);  
    String str1 = matchSingleVCardPrefixedField("DESCRIPTION", str8);
    str8 = matchSingleVCardPrefixedField("GEO", str8);
    if (str8 == null) {
      d2 = Double.NaN;
      d1 = Double.NaN;
    } else {
      int i = str8.indexOf(';');
      if (i < 0)
        return null; 
      try {
        d2 = Double.parseDouble(str8.substring(0, i));
        d1 = Double.parseDouble(str8.substring(i + 1));
        return new CalendarParsedResult(str4, str2, str5, str3, str6, str7, arrayOfString, str1, d2, d1);
      } catch (NumberFormatException numberFormatException) {
        return null;
      } 
    } 
    return new CalendarParsedResult(str4, str2, str5, str3, str6, str7, arrayOfString, (String)numberFormatException, d2, d1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\VEventResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */