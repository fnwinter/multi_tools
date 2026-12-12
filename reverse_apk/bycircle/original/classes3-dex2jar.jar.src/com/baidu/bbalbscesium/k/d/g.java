package com.baidu.bbalbscesium.k.d;

import java.security.NoSuchAlgorithmException;
import java.util.Locale;
import java.util.NoSuchElementException;
import java.util.StringTokenizer;
import javax.crypto.NoSuchPaddingException;

public class g {
  final String a;
  
  final String b;
  
  final String c;
  
  final String d;
  
  private g(String paramString1, String paramString2, String paramString3, String paramString4) {
    this.a = paramString1 + paramString2;
    this.b = paramString2.toUpperCase(Locale.ENGLISH);
    this.c = paramString3;
    this.d = paramString4;
  }
  
  public static g a(String paramString) throws NoSuchAlgorithmException {
    String[] arrayOfString = b(paramString);
    String str4 = arrayOfString[0];
    String str2 = arrayOfString[1];
    String str3 = arrayOfString[2];
    String str1 = str2;
    if (str2 != null) {
      str1 = str2;
      if (str2.length() == 0)
        str1 = null; 
    } 
    str2 = str3;
    if (str3 != null) {
      str2 = str3;
      if (str3.length() == 0)
        str2 = null; 
    } 
    return new g(str4, "", str1, str2);
  }
  
  private static String[] b(String paramString) throws NoSuchAlgorithmException {
    if (paramString != null) {
      String[] arrayOfString = new String[3];
      StringTokenizer stringTokenizer = new StringTokenizer(paramString, "/");
      byte b = 0;
      try {
        while (stringTokenizer.hasMoreTokens() && b < 3) {
          arrayOfString[b] = stringTokenizer.nextToken().trim();
          b++;
        } 
        if (b != 0 && b != 2) {
          boolean bool = stringTokenizer.hasMoreTokens();
          if (!bool) {
            String str = arrayOfString[0];
            if (str != null && str.length() != 0)
              return arrayOfString; 
            throw new NoSuchAlgorithmException("Invalid transformation:algorithm not specified-" + paramString);
          } 
        } 
        NoSuchAlgorithmException noSuchAlgorithmException = new NoSuchAlgorithmException();
        StringBuilder stringBuilder = new StringBuilder();
        this();
        this(stringBuilder.append("Invalid transformation format:").append(paramString).toString());
        throw noSuchAlgorithmException;
      } catch (NoSuchElementException noSuchElementException) {
        throw new NoSuchAlgorithmException("Invalid transformation format:" + paramString);
      } 
    } 
    throw new NoSuchAlgorithmException("No transformation given");
  }
  
  public void a(c paramc) throws NoSuchAlgorithmException, NoSuchPaddingException {
    String str = this.c;
    if (str != null)
      paramc.a(str); 
    str = this.d;
    if (str != null)
      paramc.b(str); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\k\d\g.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */