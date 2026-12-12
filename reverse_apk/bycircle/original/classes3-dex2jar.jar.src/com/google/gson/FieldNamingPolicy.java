package com.google.gson;

import java.lang.reflect.Field;
import java.util.Locale;

public enum FieldNamingPolicy implements FieldNamingStrategy {
  IDENTITY, LOWER_CASE_WITH_DASHES, LOWER_CASE_WITH_DOTS, LOWER_CASE_WITH_UNDERSCORES, UPPER_CAMEL_CASE, UPPER_CAMEL_CASE_WITH_SPACES, UPPER_CASE_WITH_UNDERSCORES;
  
  private static final FieldNamingPolicy[] $VALUES;
  
  static {
    null 4 = new null("IDENTITY", 0);
    IDENTITY = 4;
    null 5 = new null("UPPER_CAMEL_CASE", 1);
    UPPER_CAMEL_CASE = 5;
    null 2 = new null("UPPER_CAMEL_CASE_WITH_SPACES", 2);
    UPPER_CAMEL_CASE_WITH_SPACES = 2;
    null 6 = new null("UPPER_CASE_WITH_UNDERSCORES", 3);
    UPPER_CASE_WITH_UNDERSCORES = 6;
    null 1 = new null("LOWER_CASE_WITH_UNDERSCORES", 4);
    LOWER_CASE_WITH_UNDERSCORES = 1;
    null 3 = new null("LOWER_CASE_WITH_DASHES", 5);
    LOWER_CASE_WITH_DASHES = 3;
    null  = new null("LOWER_CASE_WITH_DOTS", 6);
    LOWER_CASE_WITH_DOTS = ;
    $VALUES = new FieldNamingPolicy[] { 4, 5, 2, 6, 1, 3,  };
  }
  
  static String separateCamelCase(String paramString, char paramChar) {
    StringBuilder stringBuilder = new StringBuilder();
    int i = paramString.length();
    for (byte b = 0; b < i; b++) {
      char c = paramString.charAt(b);
      if (Character.isUpperCase(c) && stringBuilder.length() != 0)
        stringBuilder.append(paramChar); 
      stringBuilder.append(c);
    } 
    return stringBuilder.toString();
  }
  
  static String upperCaseFirstLetter(String paramString) {
    int i = paramString.length();
    for (byte b = 0; b < i; b++) {
      char c = paramString.charAt(b);
      if (Character.isLetter(c)) {
        if (Character.isUpperCase(c))
          return paramString; 
        c = Character.toUpperCase(c);
        return (b == 0) ? (c + paramString.substring(1)) : (paramString.substring(0, b) + c + paramString.substring(b + 1));
      } 
    } 
    return paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\FieldNamingPolicy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */