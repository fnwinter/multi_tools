package com.blankj.utilcode.util;

import android.app.ActivityManager;
import android.os.Environment;
import java.io.File;

public final class CleanUtils {
  private CleanUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void cleanAppUserData() {
    ((ActivityManager)Utils.getApp().getSystemService("activity")).clearApplicationUserData();
  }
  
  public static boolean cleanCustomDir(String paramString) {
    return UtilsBridge.deleteAllInDir(UtilsBridge.getFileByPath(paramString));
  }
  
  public static boolean cleanExternalCache() {
    boolean bool;
    if ("mounted".equals(Environment.getExternalStorageState()) && UtilsBridge.deleteAllInDir(Utils.getApp().getExternalCacheDir())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean cleanInternalCache() {
    return UtilsBridge.deleteAllInDir(Utils.getApp().getCacheDir());
  }
  
  public static boolean cleanInternalDbByName(String paramString) {
    return Utils.getApp().deleteDatabase(paramString);
  }
  
  public static boolean cleanInternalDbs() {
    return UtilsBridge.deleteAllInDir(new File(Utils.getApp().getFilesDir().getParent(), "databases"));
  }
  
  public static boolean cleanInternalFiles() {
    return UtilsBridge.deleteAllInDir(Utils.getApp().getFilesDir());
  }
  
  public static boolean cleanInternalSp() {
    return UtilsBridge.deleteAllInDir(new File(Utils.getApp().getFilesDir().getParent(), "shared_prefs"));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CleanUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */