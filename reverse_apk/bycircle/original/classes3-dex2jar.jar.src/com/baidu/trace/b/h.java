package com.baidu.trace.b;

import android.os.Build;

public final class h {
  public static final String a;
  
  public static final String b = Build.CPU_ABI;
  
  public static final String c;
  
  static {
    str1 = Build.VERSION.RELEASE;
    c = "android" + str1;
  }
  
  static {
    String str2 = Build.BRAND;
    String str1 = Build.MODEL;
    a = str2 + "-" + str1;
  }
  
  public enum a {
    a, b;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\h.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */