package com.google.gson.internal;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Locale;

public class PreJava9DateFormatProvider {
  private static String getDatePartOfDateTimePattern(int paramInt) {
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt != 2) {
          if (paramInt == 3)
            return "M/d/yy"; 
          throw new IllegalArgumentException("Unknown DateFormat style: " + paramInt);
        } 
        return "MMM d, yyyy";
      } 
      return "MMMM d, yyyy";
    } 
    return "EEEE, MMMM d, yyyy";
  }
  
  private static String getTimePartOfDateTimePattern(int paramInt) {
    if (paramInt != 0 && paramInt != 1) {
      if (paramInt != 2) {
        if (paramInt == 3)
          return "h:mm a"; 
        throw new IllegalArgumentException("Unknown DateFormat style: " + paramInt);
      } 
      return "h:mm:ss a";
    } 
    return "h:mm:ss a z";
  }
  
  public static DateFormat getUsDateTimeFormat(int paramInt1, int paramInt2) {
    return new SimpleDateFormat(getDatePartOfDateTimePattern(paramInt1) + " " + getTimePartOfDateTimePattern(paramInt2), Locale.US);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\PreJava9DateFormatProvider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */