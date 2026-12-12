package com.blankj.utilcode.util;

import android.content.res.Resources;
import java.util.IllegalFormatException;

public final class StringUtils {
  private StringUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static boolean equals(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    if (paramCharSequence1 == paramCharSequence2)
      return true; 
    if (paramCharSequence1 != null && paramCharSequence2 != null) {
      int i = paramCharSequence1.length();
      if (i == paramCharSequence2.length()) {
        if (paramCharSequence1 instanceof String && paramCharSequence2 instanceof String)
          return paramCharSequence1.equals(paramCharSequence2); 
        for (byte b = 0; b < i; b++) {
          if (paramCharSequence1.charAt(b) != paramCharSequence2.charAt(b))
            return false; 
        } 
        return true;
      } 
    } 
    return false;
  }
  
  public static boolean equalsIgnoreCase(String paramString1, String paramString2) {
    boolean bool;
    if (paramString1 == null) {
      if (paramString2 == null) {
        bool = true;
      } else {
        bool = false;
      } 
    } else {
      bool = paramString1.equalsIgnoreCase(paramString2);
    } 
    return bool;
  }
  
  public static String format(String paramString, Object... paramVarArgs) {
    String str = paramString;
    if (paramString != null) {
      str = paramString;
      if (paramVarArgs != null) {
        str = paramString;
        if (paramVarArgs.length > 0)
          try {
            str = String.format(paramString, paramVarArgs);
          } catch (IllegalFormatException illegalFormatException) {
            illegalFormatException.printStackTrace();
            str = paramString;
          }  
      } 
    } 
    return str;
  }
  
  public static String getString(int paramInt) {
    Object[] arrayOfObject = (Object[])null;
    return getString(paramInt, null);
  }
  
  public static String getString(int paramInt, Object... paramVarArgs) {
    try {
      return format(Utils.getApp().getString(paramInt), paramVarArgs);
    } catch (android.content.res.Resources.NotFoundException notFoundException) {
      notFoundException.printStackTrace();
      return String.valueOf(paramInt);
    } 
  }
  
  public static String[] getStringArray(int paramInt) {
    try {
      return Utils.getApp().getResources().getStringArray(paramInt);
    } catch (android.content.res.Resources.NotFoundException notFoundException) {
      notFoundException.printStackTrace();
      return new String[] { String.valueOf(paramInt) };
    } 
  }
  
  public static boolean isEmpty(CharSequence paramCharSequence) {
    return (paramCharSequence == null || paramCharSequence.length() == 0);
  }
  
  public static boolean isSpace(String paramString) {
    if (paramString == null)
      return true; 
    int i = paramString.length();
    for (byte b = 0; b < i; b++) {
      if (!Character.isWhitespace(paramString.charAt(b)))
        return false; 
    } 
    return true;
  }
  
  public static boolean isTrimEmpty(String paramString) {
    return (paramString == null || paramString.trim().length() == 0);
  }
  
  public static int length(CharSequence paramCharSequence) {
    int i;
    if (paramCharSequence == null) {
      i = 0;
    } else {
      i = paramCharSequence.length();
    } 
    return i;
  }
  
  public static String lowerFirstLetter(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : (!Character.isUpperCase(paramString.charAt(0)) ? paramString : (String.valueOf((char)(paramString.charAt(0) + 32)) + paramString.substring(1)));
  }
  
  public static String null2Length0(String paramString) {
    String str = paramString;
    if (paramString == null)
      str = ""; 
    return str;
  }
  
  public static String reverse(String paramString) {
    if (paramString == null)
      return ""; 
    int i = paramString.length();
    if (i <= 1)
      return paramString; 
    char[] arrayOfChar = paramString.toCharArray();
    for (byte b = 0; b < i >> 1; b++) {
      char c = arrayOfChar[b];
      int j = i - b - 1;
      arrayOfChar[b] = arrayOfChar[j];
      arrayOfChar[j] = c;
    } 
    return new String(arrayOfChar);
  }
  
  public static String toDBC(String paramString) {
    if (paramString == null || paramString.length() == 0)
      return ""; 
    for (char c : paramString.toCharArray()) {
      if (c == '　') {
        null[null] = ' ';
      } else if ('！' <= c && c <= '～') {
        null[null] = (char)(c - 65248);
      } else {
        null[null] = c;
      } 
    } 
    return new String((char[])paramString);
  }
  
  public static String toSBC(String paramString) {
    if (paramString == null || paramString.length() == 0)
      return ""; 
    for (char c : paramString.toCharArray()) {
      if (c == ' ') {
        null[null] = '　';
      } else if ('!' <= c && c <= '~') {
        null[null] = (char)(c + 65248);
      } else {
        null[null] = c;
      } 
    } 
    return new String((char[])paramString);
  }
  
  public static String upperFirstLetter(String paramString) {
    return (paramString == null || paramString.length() == 0) ? "" : (!Character.isLowerCase(paramString.charAt(0)) ? paramString : ((char)(paramString.charAt(0) - 32) + paramString.substring(1)));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\StringUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */