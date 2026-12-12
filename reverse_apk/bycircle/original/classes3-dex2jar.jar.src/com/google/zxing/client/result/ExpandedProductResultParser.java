package com.google.zxing.client.result;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.Result;
import java.util.HashMap;
import java.util.Map;

public final class ExpandedProductResultParser extends ResultParser {
  private static String findAIvalue(int paramInt, String paramString) {
    if (paramString.charAt(paramInt) != '(')
      return null; 
    String str = paramString.substring(paramInt + 1);
    StringBuilder stringBuilder = new StringBuilder();
    for (paramInt = 0; paramInt < str.length(); paramInt++) {
      char c = str.charAt(paramInt);
      if (c == ')')
        return stringBuilder.toString(); 
      if (c < '0' || c > '9')
        return null; 
      stringBuilder.append(c);
    } 
    return stringBuilder.toString();
  }
  
  private static String findValue(int paramInt, String paramString) {
    StringBuilder stringBuilder = new StringBuilder();
    paramString = paramString.substring(paramInt);
    for (paramInt = 0; paramInt < paramString.length(); paramInt++) {
      char c = paramString.charAt(paramInt);
      if (c == '(') {
        if (findAIvalue(paramInt, paramString) != null)
          break; 
        stringBuilder.append('(');
      } else {
        stringBuilder.append(c);
      } 
    } 
    return stringBuilder.toString();
  }
  
  public ExpandedProductParsedResult parse(Result paramResult) {
    String str1;
    String str2;
    if (paramResult.getBarcodeFormat() != BarcodeFormat.RSS_EXPANDED)
      return null; 
    String str3 = getMassagedText(paramResult);
    HashMap<Object, Object> hashMap = new HashMap<>();
    Result result15 = null;
    Result result14 = null;
    paramResult = result14;
    Result result1 = paramResult;
    Result result2 = result1;
    Result result3 = result2;
    Result result4 = result3;
    Result result5 = result4;
    Result result6 = result5;
    Result result7 = result6;
    Result result8 = result7;
    Result result9 = result8;
    Result result10 = result9;
    int i = 0;
    Result result11 = result6;
    Result result13 = result5;
    result5 = result2;
    result6 = result1;
    Result result12 = paramResult;
    while (i < str3.length()) {
      Result result17;
      String str4;
      Result result16;
      String str7;
      Result result19;
      String str6;
      Result result18;
      Result result22;
      String str9;
      Result result21;
      String str8;
      Result result20;
      String str11;
      String str10 = findAIvalue(i, str3);
      if (str10 == null)
        return null; 
      int j = str10.length();
      byte b = 2;
      j = i + j + 2;
      String str5 = findValue(j, str3);
      int k = str5.length();
      str10.hashCode();
      switch (str10.hashCode()) {
        default:
          i = -1;
          break;
        case 1575750:
          if (str10.equals("3933")) {
            i = 34;
            break;
          } 
        case 1575749:
          if (str10.equals("3932")) {
            i = 33;
            break;
          } 
        case 1575748:
          if (str10.equals("3931")) {
            i = 32;
            break;
          } 
        case 1575747:
          if (str10.equals("3930")) {
            i = 31;
            break;
          } 
        case 1575719:
          if (str10.equals("3923")) {
            i = 30;
            break;
          } 
        case 1575718:
          if (str10.equals("3922")) {
            i = 29;
            break;
          } 
        case 1575717:
          if (str10.equals("3921")) {
            i = 28;
            break;
          } 
        case 1575716:
          if (str10.equals("3920")) {
            i = 27;
            break;
          } 
        case 1568936:
          if (str10.equals("3209")) {
            i = 26;
            break;
          } 
        case 1568935:
          if (str10.equals("3208")) {
            i = 25;
            break;
          } 
        case 1568934:
          if (str10.equals("3207")) {
            i = 24;
            break;
          } 
        case 1568933:
          if (str10.equals("3206")) {
            i = 23;
            break;
          } 
        case 1568932:
          if (str10.equals("3205")) {
            i = 22;
            break;
          } 
        case 1568931:
          if (str10.equals("3204")) {
            i = 21;
            break;
          } 
        case 1568930:
          if (str10.equals("3203")) {
            i = 20;
            break;
          } 
        case 1568929:
          if (str10.equals("3202")) {
            i = 19;
            break;
          } 
        case 1568928:
          if (str10.equals("3201")) {
            i = 18;
            break;
          } 
        case 1568927:
          if (str10.equals("3200")) {
            i = 17;
            break;
          } 
        case 1567975:
          if (str10.equals("3109")) {
            i = 16;
            break;
          } 
        case 1567974:
          if (str10.equals("3108")) {
            i = 15;
            break;
          } 
        case 1567973:
          if (str10.equals("3107")) {
            i = 14;
            break;
          } 
        case 1567972:
          if (str10.equals("3106")) {
            i = 13;
            break;
          } 
        case 1567971:
          if (str10.equals("3105")) {
            i = 12;
            break;
          } 
        case 1567970:
          if (str10.equals("3104")) {
            i = 11;
            break;
          } 
        case 1567969:
          if (str10.equals("3103")) {
            i = 10;
            break;
          } 
        case 1567968:
          if (str10.equals("3102")) {
            i = 9;
            break;
          } 
        case 1567967:
          if (str10.equals("3101")) {
            i = 8;
            break;
          } 
        case 1567966:
          if (str10.equals("3100")) {
            i = 7;
            break;
          } 
        case 1574:
          if (str10.equals("17")) {
            i = 6;
            break;
          } 
        case 1572:
          if (str10.equals("15")) {
            i = 5;
            break;
          } 
        case 1570:
          if (str10.equals("13")) {
            i = 4;
            break;
          } 
        case 1568:
          if (str10.equals("11")) {
            i = 3;
            break;
          } 
        case 1567:
          i = b;
        case 1537:
          if (str10.equals("01")) {
            i = 1;
            break;
          } 
        case 1536:
          if (str10.equals("00")) {
            i = 0;
            break;
          } 
      } 
      switch (i) {
        default:
          hashMap.put(str10, str5);
          result22 = result11;
          result17 = result8;
          result1 = result9;
          break;
        case 31:
        case 32:
        case 33:
        case 34:
          if (result17.length() < 4)
            return null; 
          str7 = result17.substring(3);
          str2 = result17.substring(0, 3);
          str9 = result22.substring(3);
          str4 = str7;
          str7 = str9;
          result21 = result11;
          break;
        case 27:
        case 28:
        case 29:
        case 30:
          str7 = result21.substring(3);
          result21 = result11;
          break;
        case 17:
        case 18:
        case 19:
        case 20:
        case 21:
        case 22:
        case 23:
        case 24:
        case 25:
        case 26:
          str7 = result21.substring(3);
          str8 = "LB";
          str11 = str4;
          str1 = str7;
          result16 = result8;
          result19 = result9;
          break;
        case 7:
        case 8:
        case 9:
        case 10:
        case 11:
        case 12:
        case 13:
        case 14:
        case 15:
        case 16:
          str6 = str8.substring(3);
          str8 = "KG";
          result13 = result16;
          str1 = str6;
          result16 = result8;
          result18 = result9;
          break;
        case 6:
          result4 = result16;
          result20 = result11;
          result16 = result8;
          result18 = result9;
          break;
        case 5:
          result3 = result16;
          result20 = result11;
          result16 = result8;
          result18 = result9;
          break;
        case 4:
          result5 = result16;
          result20 = result11;
          result16 = result8;
          result18 = result9;
          break;
        case 3:
          result6 = result16;
          result20 = result11;
          result16 = result8;
          result18 = result9;
          break;
        case 2:
          result12 = result16;
          result20 = result11;
          result16 = result8;
          result18 = result9;
          break;
        case 1:
          result15 = result16;
          result20 = result11;
          result16 = result8;
          result18 = result9;
          break;
        case 0:
          result14 = result16;
          result18 = result9;
          result16 = result8;
          result20 = result11;
          break;
      } 
      continue;
      i = SYNTHETIC_LOCAL_VARIABLE_4 + SYNTHETIC_LOCAL_VARIABLE_5;
      result11 = result2;
      result8 = paramResult;
      result9 = result1;
    } 
    return new ExpandedProductParsedResult(str3, (String)result15, (String)result14, (String)result12, (String)result6, (String)result5, (String)result3, (String)result4, (String)result13, (String)result11, str1, (String)result8, (String)result9, str2, (Map)hashMap);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\ExpandedProductResultParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */