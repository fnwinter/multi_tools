package com.luck.picture.lib.utils;

import android.content.Context;
import android.content.SharedPreferences;

public class SpUtils {
  private static SharedPreferences pictureSpUtils;
  
  public static boolean contains(Context paramContext, String paramString) {
    return getSp(paramContext).contains(paramString);
  }
  
  public static boolean getBoolean(Context paramContext, String paramString, boolean paramBoolean) {
    return getSp(paramContext).getBoolean(paramString, paramBoolean);
  }
  
  private static SharedPreferences getSp(Context paramContext) {
    if (pictureSpUtils == null)
      pictureSpUtils = paramContext.getSharedPreferences("PictureSpUtils", 0); 
    return pictureSpUtils;
  }
  
  public static void putBoolean(Context paramContext, String paramString, boolean paramBoolean) {
    getSp(paramContext).edit().putBoolean(paramString, paramBoolean).apply();
  }
  
  public static void putString(Context paramContext, String paramString1, String paramString2) {
    getSp(paramContext).edit().putString(paramString1, paramString2).apply();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\SpUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */