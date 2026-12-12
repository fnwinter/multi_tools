package com.clj.fastble.utils;

import android.util.Log;

public final class BleLog {
  private static final String defaultTag = "FastBle";
  
  public static boolean isPrint = true;
  
  public static void d(String paramString) {
    if (isPrint && paramString != null)
      Log.d("FastBle", paramString); 
  }
  
  public static void e(String paramString) {
    if (isPrint && paramString != null)
      Log.e("FastBle", paramString); 
  }
  
  public static void i(String paramString) {
    if (isPrint && paramString != null)
      Log.i("FastBle", paramString); 
  }
  
  public static void w(String paramString) {
    if (isPrint && paramString != null)
      Log.w("FastBle", paramString); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastbl\\utils\BleLog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */