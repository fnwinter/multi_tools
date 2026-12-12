package com.blankj.utilcode.util;

import android.text.Html;
import android.util.Base64;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;

public final class EncodeUtils {
  private EncodeUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static byte[] base64Decode(String paramString) {
    return (paramString == null || paramString.length() == 0) ? new byte[0] : Base64.decode(paramString, 2);
  }
  
  public static byte[] base64Decode(byte[] paramArrayOfbyte) {
    return (paramArrayOfbyte == null || paramArrayOfbyte.length == 0) ? new byte[0] : Base64.decode(paramArrayOfbyte, 2);
  }
  
  public static byte[] base64Encode(String paramString) {
    return base64Encode(paramString.getBytes());
  }
  
  public static byte[] base64Encode(byte[] paramArrayOfbyte) {
    return (paramArrayOfbyte == null || paramArrayOfbyte.length == 0) ? new byte[0] : Base64.encode(paramArrayOfbyte, 2);
  }
  
  public static String base64Encode2String(byte[] paramArrayOfbyte) {
    return (paramArrayOfbyte == null || paramArrayOfbyte.length == 0) ? "" : Base64.encodeToString(paramArrayOfbyte, 2);
  }
  
  public static String binaryDecode(String paramString) {
    if (paramString == null || paramString.length() == 0)
      return ""; 
    String[] arrayOfString = paramString.split(" ");
    StringBuilder stringBuilder = new StringBuilder();
    int i = arrayOfString.length;
    for (byte b = 0; b < i; b++)
      stringBuilder.append((char)Integer.parseInt(arrayOfString[b], 2)); 
    return stringBuilder.toString();
  }
  
  public static String binaryEncode(String paramString) {
    if (paramString == null || paramString.length() == 0)
      return ""; 
    StringBuilder stringBuilder = new StringBuilder();
    char[] arrayOfChar = paramString.toCharArray();
    int i = arrayOfChar.length;
    for (byte b = 0; b < i; b++)
      stringBuilder.append(Integer.toBinaryString(arrayOfChar[b])).append(" "); 
    return stringBuilder.deleteCharAt(stringBuilder.length() - 1).toString();
  }
  
  public static CharSequence htmlDecode(String paramString) {
    return (CharSequence)((paramString == null || paramString.length() == 0) ? "" : Html.fromHtml(paramString, 0));
  }
  
  public static String htmlEncode(CharSequence paramCharSequence) {
    if (paramCharSequence == null || paramCharSequence.length() == 0)
      return ""; 
    StringBuilder stringBuilder = new StringBuilder();
    int i = paramCharSequence.length();
    for (byte b = 0; b < i; b++) {
      char c = paramCharSequence.charAt(b);
      if (c != '"') {
        if (c != '<') {
          if (c != '>') {
            if (c != '&') {
              if (c != '\'') {
                stringBuilder.append(c);
              } else {
                stringBuilder.append("&#39;");
              } 
            } else {
              stringBuilder.append("&amp;");
            } 
          } else {
            stringBuilder.append("&gt;");
          } 
        } else {
          stringBuilder.append("&lt;");
        } 
      } else {
        stringBuilder.append("&quot;");
      } 
    } 
    return stringBuilder.toString();
  }
  
  public static String urlDecode(String paramString) {
    return urlDecode(paramString, "UTF-8");
  }
  
  public static String urlDecode(String paramString1, String paramString2) {
    if (paramString1 == null || paramString1.length() == 0)
      return ""; 
    try {
      return URLDecoder.decode(paramString1.replaceAll("%(?![0-9a-fA-F]{2})", "%25").replaceAll("\\+", "%2B"), paramString2);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new AssertionError(unsupportedEncodingException);
    } 
  }
  
  public static String urlEncode(String paramString) {
    return urlEncode(paramString, "UTF-8");
  }
  
  public static String urlEncode(String paramString1, String paramString2) {
    if (paramString1 == null || paramString1.length() == 0)
      return ""; 
    try {
      return URLEncoder.encode(paramString1, paramString2);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new AssertionError(unsupportedEncodingException);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\EncodeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */