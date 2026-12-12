package com.baidu.lbsapi.auth.tracesdk;

import android.util.Log;

class a {
  public static boolean a = false;
  
  public static String a() {
    StackTraceElement stackTraceElement = (new Throwable()).getStackTrace()[2];
    return stackTraceElement.getFileName() + "[" + stackTraceElement.getLineNumber() + "]";
  }
  
  public static void a(String paramString) {
    if (a) {
      if ((Thread.currentThread().getStackTrace()).length == 0)
        return; 
      Log.d("BaiduApiAuth", a() + ";" + paramString);
    } 
  }
  
  public static void b(String paramString) {
    if ((Thread.currentThread().getStackTrace()).length == 0)
      return; 
    Log.i("BaiduApiAuth", paramString);
  }
  
  public static void c(String paramString) {
    if (a) {
      if ((Thread.currentThread().getStackTrace()).length == 0)
        return; 
      Log.e("BaiduApiAuth", a() + ";" + paramString);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */