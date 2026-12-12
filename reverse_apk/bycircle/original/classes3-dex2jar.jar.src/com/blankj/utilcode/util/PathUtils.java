package com.blankj.utilcode.util;

import android.os.Environment;
import android.text.TextUtils;
import java.io.File;

public final class PathUtils {
  private static final char SEP = File.separatorChar;
  
  private PathUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static String getAbsolutePath(File paramFile) {
    return (paramFile == null) ? "" : paramFile.getAbsolutePath();
  }
  
  public static String getAppDataPathExternalFirst() {
    String str2 = getExternalAppDataPath();
    String str1 = str2;
    if (TextUtils.isEmpty(str2))
      str1 = getInternalAppDataPath(); 
    return str1;
  }
  
  public static String getCachePathExternalFirst() {
    String str2 = getExternalAppCachePath();
    String str1 = str2;
    if (TextUtils.isEmpty(str2))
      str1 = getInternalAppCachePath(); 
    return str1;
  }
  
  public static String getDataPath() {
    return getAbsolutePath(Environment.getDataDirectory());
  }
  
  public static String getDownloadCachePath() {
    return getAbsolutePath(Environment.getDownloadCacheDirectory());
  }
  
  public static String getExternalAlarmsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_ALARMS));
  }
  
  public static String getExternalAppAlarmsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_ALARMS));
  }
  
  public static String getExternalAppCachePath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalCacheDir());
  }
  
  public static String getExternalAppDataPath() {
    if (!UtilsBridge.isSDCardEnableByEnvironment())
      return ""; 
    File file = Utils.getApp().getExternalCacheDir();
    return (file == null) ? "" : getAbsolutePath(file.getParentFile());
  }
  
  public static String getExternalAppDcimPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_DCIM));
  }
  
  public static String getExternalAppDocumentsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_DOCUMENTS));
  }
  
  public static String getExternalAppDownloadPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS));
  }
  
  public static String getExternalAppFilesPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(null));
  }
  
  public static String getExternalAppMoviesPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_MOVIES));
  }
  
  public static String getExternalAppMusicPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_MUSIC));
  }
  
  public static String getExternalAppNotificationsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_NOTIFICATIONS));
  }
  
  public static String getExternalAppObbPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getObbDir());
  }
  
  public static String getExternalAppPicturesPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_PICTURES));
  }
  
  public static String getExternalAppPodcastsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_PODCASTS));
  }
  
  public static String getExternalAppRingtonesPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Utils.getApp().getExternalFilesDir(Environment.DIRECTORY_RINGTONES));
  }
  
  public static String getExternalDcimPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DCIM));
  }
  
  public static String getExternalDocumentsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS));
  }
  
  public static String getExternalDownloadsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS));
  }
  
  public static String getExternalMoviesPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MOVIES));
  }
  
  public static String getExternalMusicPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MUSIC));
  }
  
  public static String getExternalNotificationsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_NOTIFICATIONS));
  }
  
  public static String getExternalPicturesPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES));
  }
  
  public static String getExternalPodcastsPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PODCASTS));
  }
  
  public static String getExternalRingtonesPath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_RINGTONES));
  }
  
  public static String getExternalStoragePath() {
    return !UtilsBridge.isSDCardEnableByEnvironment() ? "" : getAbsolutePath(Environment.getExternalStorageDirectory());
  }
  
  public static String getFilesPathExternalFirst() {
    String str2 = getExternalAppFilesPath();
    String str1 = str2;
    if (TextUtils.isEmpty(str2))
      str1 = getInternalAppFilesPath(); 
    return str1;
  }
  
  public static String getInternalAppCachePath() {
    return getAbsolutePath(Utils.getApp().getCacheDir());
  }
  
  public static String getInternalAppCodeCacheDir() {
    return getAbsolutePath(Utils.getApp().getCodeCacheDir());
  }
  
  public static String getInternalAppDataPath() {
    return getAbsolutePath(Utils.getApp().getDataDir());
  }
  
  public static String getInternalAppDbPath(String paramString) {
    return getAbsolutePath(Utils.getApp().getDatabasePath(paramString));
  }
  
  public static String getInternalAppDbsPath() {
    return (Utils.getApp().getApplicationInfo()).dataDir + "/databases";
  }
  
  public static String getInternalAppFilesPath() {
    return getAbsolutePath(Utils.getApp().getFilesDir());
  }
  
  public static String getInternalAppNoBackupFilesPath() {
    return getAbsolutePath(Utils.getApp().getNoBackupFilesDir());
  }
  
  public static String getInternalAppSpPath() {
    return (Utils.getApp().getApplicationInfo()).dataDir + "/shared_prefs";
  }
  
  private static String getLegalSegment(String paramString) {
    char[] arrayOfChar = paramString.toCharArray();
    byte b = 0;
    byte b1 = -1;
    byte b2;
    for (b2 = -1; b < arrayOfChar.length; b2 = b4) {
      byte b3 = b1;
      byte b4 = b2;
      if (arrayOfChar[b] != SEP) {
        b2 = b1;
        if (b1 == -1)
          b2 = b; 
        b4 = b;
        b3 = b2;
      } 
      b++;
      b1 = b3;
    } 
    if (b1 >= 0 && b2 >= b1)
      return paramString.substring(b1, b2 + 1); 
    throw new IllegalArgumentException("segment of <" + paramString + "> is illegal");
  }
  
  public static String getRootPath() {
    return getAbsolutePath(Environment.getRootDirectory());
  }
  
  public static String getRootPathExternalFirst() {
    String str2 = getExternalStoragePath();
    String str1 = str2;
    if (TextUtils.isEmpty(str2))
      str1 = getRootPath(); 
    return str1;
  }
  
  public static String join(String paramString1, String paramString2) {
    if (TextUtils.isEmpty(paramString2))
      return paramString1; 
    String str = paramString1;
    if (paramString1 == null)
      str = ""; 
    int i = str.length();
    paramString1 = getLegalSegment(paramString2);
    if (i == 0) {
      paramString1 = SEP + paramString1;
    } else {
      i = str.charAt(i - 1);
      char c = SEP;
      if (i == c) {
        paramString1 = str + paramString1;
      } else {
        paramString1 = str + c + paramString1;
      } 
    } 
    return paramString1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\PathUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */