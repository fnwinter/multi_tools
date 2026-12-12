package com.blankj.utilcode.util;

import androidx.collection.SimpleArrayMap;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class RegexUtils {
  private static final SimpleArrayMap<String, String> CITY_MAP = new SimpleArrayMap();
  
  private RegexUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static String extractEmailProvider(String paramString) {
    return paramString.substring(paramString.lastIndexOf("@") + 1);
  }
  
  public static String extractEmailUsername(String paramString) {
    return paramString.substring(0, paramString.lastIndexOf("@"));
  }
  
  public static List<String> getMatches(String paramString, CharSequence paramCharSequence) {
    if (paramCharSequence == null)
      return Collections.emptyList(); 
    ArrayList<String> arrayList = new ArrayList();
    Matcher matcher = Pattern.compile(paramString).matcher(paramCharSequence);
    while (matcher.find())
      arrayList.add(matcher.group()); 
    return arrayList;
  }
  
  public static String getReplaceAll(String paramString1, String paramString2, String paramString3) {
    return (paramString1 == null) ? "" : Pattern.compile(paramString2).matcher(paramString1).replaceAll(paramString3);
  }
  
  public static String getReplaceFirst(String paramString1, String paramString2, String paramString3) {
    return (paramString1 == null) ? "" : Pattern.compile(paramString2).matcher(paramString1).replaceFirst(paramString3);
  }
  
  public static String[] getSplits(String paramString1, String paramString2) {
    return (paramString1 == null) ? new String[0] : paramString1.split(paramString2);
  }
  
  public static boolean isDate(CharSequence paramCharSequence) {
    return isMatch("^(?:(?!0000)[0-9]{4}-(?:(?:0[1-9]|1[0-2])-(?:0[1-9]|1[0-9]|2[0-8])|(?:0[13-9]|1[0-2])-(?:29|30)|(?:0[13578]|1[02])-31)|(?:[0-9]{2}(?:0[48]|[2468][048]|[13579][26])|(?:0[48]|[2468][048]|[13579][26])00)-02-29)$", paramCharSequence);
  }
  
  public static boolean isEmail(CharSequence paramCharSequence) {
    return isMatch("^\\w+([-+.]\\w+)*@\\w+([-.]\\w+)*\\.\\w+([-.]\\w+)*$", paramCharSequence);
  }
  
  public static boolean isFromAnyOfEmailProviders(String paramString, String[] paramArrayOfString) {
    return ArrayUtils.contains((Object[])paramArrayOfString, extractEmailProvider(paramString));
  }
  
  public static boolean isFromEmailProvider(String paramString1, String paramString2) {
    return extractEmailProvider(paramString1).equalsIgnoreCase(paramString2);
  }
  
  public static boolean isIDCard15(CharSequence paramCharSequence) {
    return isMatch("^[1-9]\\d{7}((0\\d)|(1[0-2]))(([0|1|2]\\d)|3[0-1])\\d{3}$", paramCharSequence);
  }
  
  public static boolean isIDCard18(CharSequence paramCharSequence) {
    return isMatch("^[1-9]\\d{5}[1-9]\\d{3}((0\\d)|(1[0-2]))(([0|1|2]\\d)|3[0-1])\\d{3}([0-9Xx])$", paramCharSequence);
  }
  
  public static boolean isIDCard18Exact(CharSequence paramCharSequence) {
    boolean bool = isIDCard18(paramCharSequence);
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (bool) {
      SimpleArrayMap<String, String> simpleArrayMap = CITY_MAP;
      if (simpleArrayMap.isEmpty()) {
        simpleArrayMap.put("11", "北京");
        simpleArrayMap.put("12", "天津");
        simpleArrayMap.put("13", "河北");
        simpleArrayMap.put("14", "山西");
        simpleArrayMap.put("15", "内蒙古");
        simpleArrayMap.put("21", "辽宁");
        simpleArrayMap.put("22", "吉林");
        simpleArrayMap.put("23", "黑龙江");
        simpleArrayMap.put("31", "上海");
        simpleArrayMap.put("32", "江苏");
        simpleArrayMap.put("33", "浙江");
        simpleArrayMap.put("34", "安徽");
        simpleArrayMap.put("35", "福建");
        simpleArrayMap.put("36", "江西");
        simpleArrayMap.put("37", "山东");
        simpleArrayMap.put("41", "河南");
        simpleArrayMap.put("42", "湖北");
        simpleArrayMap.put("43", "湖南");
        simpleArrayMap.put("44", "广东");
        simpleArrayMap.put("45", "广西");
        simpleArrayMap.put("46", "海南");
        simpleArrayMap.put("50", "重庆");
        simpleArrayMap.put("51", "四川");
        simpleArrayMap.put("52", "贵州");
        simpleArrayMap.put("53", "云南");
        simpleArrayMap.put("54", "西藏");
        simpleArrayMap.put("61", "陕西");
        simpleArrayMap.put("62", "甘肃");
        simpleArrayMap.put("63", "青海");
        simpleArrayMap.put("64", "宁夏");
        simpleArrayMap.put("65", "新疆");
        simpleArrayMap.put("71", "台湾老");
        simpleArrayMap.put("81", "香港");
        simpleArrayMap.put("82", "澳门");
        simpleArrayMap.put("83", "台湾新");
        simpleArrayMap.put("91", "国外");
      } 
      bool1 = bool2;
      if (simpleArrayMap.get(paramCharSequence.subSequence(0, 2).toString()) != null) {
        byte b = 0;
        int i = 0;
        while (b < 17) {
          (new int[17])[0] = 7;
          (new int[17])[1] = 9;
          (new int[17])[2] = 10;
          (new int[17])[3] = 5;
          (new int[17])[4] = 8;
          (new int[17])[5] = 4;
          (new int[17])[6] = 2;
          (new int[17])[7] = 1;
          (new int[17])[8] = 6;
          (new int[17])[9] = 3;
          (new int[17])[10] = 7;
          (new int[17])[11] = 9;
          (new int[17])[12] = 10;
          (new int[17])[13] = 5;
          (new int[17])[14] = 8;
          (new int[17])[15] = 4;
          (new int[17])[16] = 2;
          i += (paramCharSequence.charAt(b) - 48) * (new int[17])[b];
          b++;
        } 
        bool1 = bool2;
        (new char[11])[0] = '1';
        (new char[11])[1] = '0';
        (new char[11])[2] = 'X';
        (new char[11])[3] = '9';
        (new char[11])[4] = '8';
        (new char[11])[5] = '7';
        (new char[11])[6] = '6';
        (new char[11])[7] = '5';
        (new char[11])[8] = '4';
        (new char[11])[9] = '3';
        (new char[11])[10] = '2';
        if (paramCharSequence.charAt(17) == (new char[11])[i % 11])
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  public static boolean isIP(CharSequence paramCharSequence) {
    return isMatch("((2[0-4]\\d|25[0-5]|[01]?\\d\\d?)\\.){3}(2[0-4]\\d|25[0-5]|[01]?\\d\\d?)", paramCharSequence);
  }
  
  public static boolean isMatch(String paramString, CharSequence paramCharSequence) {
    boolean bool;
    if (paramCharSequence != null && paramCharSequence.length() > 0 && Pattern.matches(paramString, paramCharSequence)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isMobileExact(CharSequence paramCharSequence) {
    return isMobileExact(paramCharSequence, null);
  }
  
  public static boolean isMobileExact(CharSequence paramCharSequence, List<String> paramList) {
    if (isMatch("^((13[0-9])|(14[579])|(15[0-35-9])|(16[2567])|(17[0-35-8])|(18[0-9])|(19[0-35-9]))\\d{8}$", paramCharSequence))
      return true; 
    if (paramList == null)
      return false; 
    if (paramCharSequence != null && paramCharSequence.length() == 11) {
      paramCharSequence = paramCharSequence.toString();
      char[] arrayOfChar = paramCharSequence.toCharArray();
      int i = arrayOfChar.length;
      for (byte b = 0; b < i; b++) {
        if (!Character.isDigit(arrayOfChar[b]))
          return false; 
      } 
      Iterator<String> iterator = paramList.iterator();
      while (iterator.hasNext()) {
        if (paramCharSequence.startsWith(iterator.next()))
          return true; 
      } 
    } 
    return false;
  }
  
  public static boolean isMobileSimple(CharSequence paramCharSequence) {
    return isMatch("^[1]\\d{10}$", paramCharSequence);
  }
  
  public static boolean isTel(CharSequence paramCharSequence) {
    return isMatch("^0\\d{2,3}[- ]?\\d{7,8}$", paramCharSequence);
  }
  
  public static boolean isURL(CharSequence paramCharSequence) {
    return isMatch("[a-zA-z]+://[^\\s]*", paramCharSequence);
  }
  
  public static boolean isUsername(CharSequence paramCharSequence) {
    return isMatch("^[\\w\\u4e00-\\u9fa5]{6,20}(?<!_)$", paramCharSequence);
  }
  
  public static boolean isZh(CharSequence paramCharSequence) {
    return isMatch("^[\\u4e00-\\u9fa5]+$", paramCharSequence);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\RegexUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */