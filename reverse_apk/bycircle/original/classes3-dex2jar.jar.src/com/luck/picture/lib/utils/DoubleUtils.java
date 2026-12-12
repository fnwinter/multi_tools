package com.luck.picture.lib.utils;

import android.os.SystemClock;

public class DoubleUtils {
  private static final long TIME = 600L;
  
  private static long lastClickTime;
  
  public static boolean isFastDoubleClick() {
    long l = SystemClock.elapsedRealtime();
    if (l - lastClickTime < 600L)
      return true; 
    lastClickTime = l;
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\DoubleUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */