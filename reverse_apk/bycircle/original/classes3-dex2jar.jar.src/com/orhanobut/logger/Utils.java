package com.orhanobut.logger;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.Arrays;

final class Utils {
  static boolean equals(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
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
  
  static String getStackTraceString(Throwable paramThrowable) {
    if (paramThrowable == null)
      return ""; 
    for (Throwable throwable = paramThrowable; throwable != null; throwable = throwable.getCause()) {
      if (throwable instanceof java.net.UnknownHostException)
        return ""; 
    } 
    StringWriter stringWriter = new StringWriter();
    PrintWriter printWriter = new PrintWriter(stringWriter);
    paramThrowable.printStackTrace(printWriter);
    printWriter.flush();
    return stringWriter.toString();
  }
  
  static boolean isEmpty(CharSequence paramCharSequence) {
    return (paramCharSequence == null || paramCharSequence.length() == 0);
  }
  
  static String logLevel(int paramInt) {
    switch (paramInt) {
      default:
        return "UNKNOWN";
      case 7:
        return "ASSERT";
      case 6:
        return "ERROR";
      case 5:
        return "WARN";
      case 4:
        return "INFO";
      case 3:
        return "DEBUG";
      case 2:
        break;
    } 
    return "VERBOSE";
  }
  
  public static String toString(Object paramObject) {
    return (paramObject == null) ? "null" : (!paramObject.getClass().isArray() ? paramObject.toString() : ((paramObject instanceof boolean[]) ? Arrays.toString((boolean[])paramObject) : ((paramObject instanceof byte[]) ? Arrays.toString((byte[])paramObject) : ((paramObject instanceof char[]) ? Arrays.toString((char[])paramObject) : ((paramObject instanceof short[]) ? Arrays.toString((short[])paramObject) : ((paramObject instanceof int[]) ? Arrays.toString((int[])paramObject) : ((paramObject instanceof long[]) ? Arrays.toString((long[])paramObject) : ((paramObject instanceof float[]) ? Arrays.toString((float[])paramObject) : ((paramObject instanceof double[]) ? Arrays.toString((double[])paramObject) : ((paramObject instanceof Object[]) ? Arrays.deepToString((Object[])paramObject) : "Couldn't find a correct type for the object"))))))))));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\Utils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */