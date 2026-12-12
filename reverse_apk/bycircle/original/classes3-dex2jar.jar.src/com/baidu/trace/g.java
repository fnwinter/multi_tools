package com.baidu.trace;

import android.text.TextUtils;
import android.util.Log;
import com.baidu.trace.b.j;

public class g {
  public static final void a(String paramString) {
    if ((Thread.currentThread().getStackTrace()).length == 0)
      return; 
    j.a("INFO", paramString);
  }
  
  public static final void a(String paramString1, String paramString2) {
    if (!TextUtils.isEmpty(paramString1) && !TextUtils.isEmpty(paramString2))
      Log.e(paramString1, paramString2); 
  }
  
  public static final void b(String paramString) {
    if ((Thread.currentThread().getStackTrace()).length == 0)
      return; 
    StackTraceElement stackTraceElement = (new Throwable()).getStackTrace()[2];
    String str = stackTraceElement.getFileName();
    int i = stackTraceElement.getLineNumber();
    Log.e(str + "[" + i + "]", paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\g.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */