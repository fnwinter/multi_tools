package com.socks.library.klog;

import android.util.Log;

public class BaseLog {
  private static final int MAX_LENGTH = 4000;
  
  public static void printDefault(int paramInt, String paramString1, String paramString2) {
    int i = paramString2.length();
    int j = i / 4000;
    if (j > 0) {
      byte b = 0;
      int k;
      for (k = 0; b < j; k = m) {
        int m = k + 4000;
        printSub(paramInt, paramString1, paramString2.substring(k, m));
        b++;
      } 
      printSub(paramInt, paramString1, paramString2.substring(k, i));
    } else {
      printSub(paramInt, paramString1, paramString2);
    } 
  }
  
  private static void printSub(int paramInt, String paramString1, String paramString2) {
    switch (paramInt) {
      default:
        return;
      case 6:
        Log.wtf(paramString1, paramString2);
      case 5:
        Log.e(paramString1, paramString2);
      case 4:
        Log.w(paramString1, paramString2);
      case 3:
        Log.i(paramString1, paramString2);
      case 2:
        Log.d(paramString1, paramString2);
      case 1:
        break;
    } 
    Log.v(paramString1, paramString2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\socks\library\klog\BaseLog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */