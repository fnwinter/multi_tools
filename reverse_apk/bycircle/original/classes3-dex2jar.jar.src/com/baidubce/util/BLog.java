package com.baidubce.util;

import android.util.Log;

public class BLog {
  private static String LOG_TAG = "BOS";
  
  private static boolean enableLog;
  
  public static void debug(String paramString) {
    if (enableLog)
      Log.d(LOG_TAG, paramString); 
  }
  
  public static void debug(String paramString, Object paramObject) {
    if (enableLog)
      Log.d(LOG_TAG, paramString + paramObject); 
  }
  
  public static void debug(String paramString, Object paramObject1, Object paramObject2) {
    if (enableLog)
      Log.d(LOG_TAG, paramString + paramObject1 + paramObject2); 
  }
  
  public static void debug(String paramString1, String paramString2, Throwable paramThrowable) {
    if (enableLog)
      Log.d(LOG_TAG, paramString1 + paramString2, paramThrowable); 
  }
  
  public static void debug(String paramString, Throwable paramThrowable) {
    if (enableLog)
      Log.d(LOG_TAG, paramString, paramThrowable); 
  }
  
  public static void disableLog() {
    enableLog = false;
  }
  
  public static void enableLog() {
    enableLog = true;
  }
  
  public static void error(String paramString) {
    if (enableLog)
      Log.e(LOG_TAG, String.valueOf(paramString)); 
  }
  
  public static void error(String paramString, Object paramObject) {
    if (enableLog)
      Log.e(LOG_TAG, paramString + paramObject); 
  }
  
  public static void error(String paramString, Object paramObject1, Object paramObject2) {
    if (enableLog)
      Log.e(LOG_TAG, paramString + paramObject1 + paramObject2); 
  }
  
  public static void error(String paramString1, String paramString2, Throwable paramThrowable) {
    if (enableLog)
      Log.e(LOG_TAG, paramString1 + paramString2, paramThrowable); 
  }
  
  public static void error(String paramString, Throwable paramThrowable) {
    if (enableLog)
      Log.e(LOG_TAG, paramString, paramThrowable); 
  }
  
  public static void info(String paramString) {
    if (enableLog)
      Log.i(LOG_TAG, paramString); 
  }
  
  public static void info(String paramString, Object paramObject) {
    if (enableLog)
      Log.i(LOG_TAG, paramString + paramObject); 
  }
  
  public static void info(String paramString, Object paramObject1, Object paramObject2) {
    if (enableLog)
      Log.i(LOG_TAG, paramString + paramObject1 + paramObject2); 
  }
  
  public static void info(String paramString1, String paramString2, Throwable paramThrowable) {
    if (enableLog)
      Log.i(LOG_TAG, paramString1 + paramString2, paramThrowable); 
  }
  
  public static void info(String paramString, Throwable paramThrowable) {
    if (enableLog)
      Log.i(LOG_TAG, paramString, paramThrowable); 
  }
  
  public static boolean isEnableLog() {
    return enableLog;
  }
  
  public static void warn(String paramString) {
    if (enableLog)
      Log.w(LOG_TAG, String.valueOf(paramString)); 
  }
  
  public static void warn(String paramString, Object paramObject) {
    if (enableLog)
      Log.w(LOG_TAG, paramString + paramObject); 
  }
  
  public static void warn(String paramString, Object paramObject1, Object paramObject2) {
    if (enableLog)
      Log.w(LOG_TAG, paramString + paramObject1 + paramObject2); 
  }
  
  public static void warn(String paramString1, String paramString2, Throwable paramThrowable) {
    if (enableLog)
      Log.w(LOG_TAG, paramString1 + paramString2, paramThrowable); 
  }
  
  public static void warn(String paramString, Throwable paramThrowable) {
    if (enableLog)
      Log.w(LOG_TAG, paramString, paramThrowable); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\BLog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */