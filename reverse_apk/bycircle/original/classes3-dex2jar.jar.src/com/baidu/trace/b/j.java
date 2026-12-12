package com.baidu.trace.b;

import android.content.Context;
import android.os.Build;
import android.os.Environment;
import android.util.Log;
import java.io.File;
import java.text.SimpleDateFormat;

public final class j {
  private static final SimpleDateFormat a = new SimpleDateFormat("yyyy-MM-dd HH-mm-ss-SSS");
  
  private static a b = null;
  
  private static a c = null;
  
  private static String d = null;
  
  public static void a() {}
  
  public static void a(Context paramContext) {
    String str;
    if (Build.VERSION.SDK_INT >= 29) {
      File file = paramContext.getExternalFilesDir(null);
      if (file != null && file.exists()) {
        str = file.getPath();
      } else {
        d = str.getFilesDir().getPath();
        return;
      } 
    } else {
      str = Environment.getExternalStorageDirectory().getAbsolutePath();
    } 
    d = str;
  }
  
  public static void a(String paramString1, String paramString2) {
    b b = b.b;
    int i = k.a[b.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i == 4)
            Log.e(paramString1, paramString2); 
        } else {
          Log.w(paramString1, paramString2);
        } 
      } else {
        Log.i(paramString1, paramString2);
      } 
    } else {
      Log.d(paramString1, paramString2);
    } 
    "Error".equals(paramString1);
  }
  
  static {
    new SimpleDateFormat("yyyy-MM-dd");
  }
  
  public static final class a {}
  
  public enum b {
    a, b, c, d;
    
    private static final b[] e;
    
    static {
      b b2 = new b("DEBUG", 0, 0);
      a = b2;
      b b3 = new b("INFO", 1, 1);
      b = b3;
      b b1 = new b("WARNING", 2, 2);
      c = b1;
      b b4 = new b("ERROR", 3, 3);
      d = b4;
      e = new b[] { b2, b3, b1, b4 };
    }
    
    public static b[] a() {
      return (b[])e.clone();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\j.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */