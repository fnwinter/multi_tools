package com.baidubce.util;

import java.util.Iterator;
import java.util.List;

public class JoinerUtils {
  public static String cut(String paramString1, String paramString2) {
    return paramString2.replace(paramString1, "");
  }
  
  public static String on(String paramString, List<String> paramList) {
    Iterator<String> iterator = paramList.iterator();
    String str;
    for (str = ""; iterator.hasNext(); str = str + str1 + paramString)
      String str1 = iterator.next(); 
    return str.substring(0, str.length() - 1);
  }
  
  public static String on(String paramString, Object... paramVarArgs) {
    int i = paramVarArgs.length;
    String str = "";
    for (byte b = 0; b < i; b++) {
      Object object = paramVarArgs[b];
      str = str + object + paramString;
    } 
    return str.substring(0, str.length() - 1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\JoinerUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */