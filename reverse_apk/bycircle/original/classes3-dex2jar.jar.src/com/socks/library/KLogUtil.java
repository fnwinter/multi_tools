package com.socks.library;

import android.text.TextUtils;
import android.util.Log;

public class KLogUtil {
  public static boolean isEmpty(String paramString) {
    return (TextUtils.isEmpty(paramString) || paramString.equals("\n") || paramString.equals("\t") || TextUtils.isEmpty(paramString.trim()));
  }
  
  public static void printLine(String paramString, boolean paramBoolean) {
    if (paramBoolean) {
      Log.d(paramString, "╔═══════════════════════════════════════════════════════════════════════════════════════");
    } else {
      Log.d(paramString, "╚═══════════════════════════════════════════════════════════════════════════════════════");
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\socks\library\KLogUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */