package com.blankj.utilcode.util;

import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

public final class CrashUtils {
  private static final Thread.UncaughtExceptionHandler DEFAULT_UNCAUGHT_EXCEPTION_HANDLER;
  
  private static final String FILE_SEP = System.getProperty("file.separator");
  
  static {
    DEFAULT_UNCAUGHT_EXCEPTION_HANDLER = Thread.getDefaultUncaughtExceptionHandler();
  }
  
  private CrashUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static Thread.UncaughtExceptionHandler getUncaughtExceptionHandler(final String dirPath, final OnCrashListener onCrashListener) {
    return new Thread.UncaughtExceptionHandler() {
        final String val$dirPath;
        
        final CrashUtils.OnCrashListener val$onCrashListener;
        
        public void uncaughtException(Thread param1Thread, Throwable param1Throwable) {
          String str = (new SimpleDateFormat("yyyy_MM_dd-HH_mm_ss")).format(new Date());
          CrashUtils.CrashInfo crashInfo = new CrashUtils.CrashInfo(str, param1Throwable);
          UtilsBridge.writeFileFromString(dirPath + str + ".txt", crashInfo.toString(), true);
          if (CrashUtils.DEFAULT_UNCAUGHT_EXCEPTION_HANDLER != null)
            CrashUtils.DEFAULT_UNCAUGHT_EXCEPTION_HANDLER.uncaughtException(param1Thread, param1Throwable); 
          CrashUtils.OnCrashListener onCrashListener = onCrashListener;
          if (onCrashListener != null)
            onCrashListener.onCrash(crashInfo); 
        }
      };
  }
  
  public static void init() {
    init("");
  }
  
  public static void init(OnCrashListener paramOnCrashListener) {
    init("", paramOnCrashListener);
  }
  
  public static void init(File paramFile) {
    init(paramFile.getAbsolutePath(), (OnCrashListener)null);
  }
  
  public static void init(File paramFile, OnCrashListener paramOnCrashListener) {
    init(paramFile.getAbsolutePath(), paramOnCrashListener);
  }
  
  public static void init(String paramString) {
    init(paramString, (OnCrashListener)null);
  }
  
  public static void init(String paramString, OnCrashListener paramOnCrashListener) {
    String str;
    if (UtilsBridge.isSpace(paramString)) {
      if (UtilsBridge.isSDCardEnableByEnvironment() && Utils.getApp().getExternalFilesDir(null) != null) {
        StringBuilder stringBuilder = (new StringBuilder()).append(Utils.getApp().getExternalFilesDir(null));
        String str1 = FILE_SEP;
        str = stringBuilder.append(str1).append("crash").append(str1).toString();
      } else {
        StringBuilder stringBuilder = (new StringBuilder()).append(Utils.getApp().getFilesDir());
        String str1 = FILE_SEP;
        str = stringBuilder.append(str1).append("crash").append(str1).toString();
      } 
    } else {
      String str1 = FILE_SEP;
      if (!str.endsWith(str1))
        str = str + str1; 
    } 
    Thread.setDefaultUncaughtExceptionHandler(getUncaughtExceptionHandler(str, paramOnCrashListener));
  }
  
  public static final class CrashInfo {
    private UtilsBridge.FileHead mFileHeadProvider;
    
    private Throwable mThrowable;
    
    private CrashInfo(String param1String, Throwable param1Throwable) {
      this.mThrowable = param1Throwable;
      UtilsBridge.FileHead fileHead = new UtilsBridge.FileHead("Crash");
      this.mFileHeadProvider = fileHead;
      fileHead.addFirst("Time Of Crash", param1String);
    }
    
    public final void addExtraHead(String param1String1, String param1String2) {
      this.mFileHeadProvider.append(param1String1, param1String2);
    }
    
    public final void addExtraHead(Map<String, String> param1Map) {
      this.mFileHeadProvider.append(param1Map);
    }
    
    public final Throwable getThrowable() {
      return this.mThrowable;
    }
    
    public String toString() {
      return this.mFileHeadProvider.toString() + UtilsBridge.getFullStackTrace(this.mThrowable);
    }
  }
  
  public static interface OnCrashListener {
    void onCrash(CrashUtils.CrashInfo param1CrashInfo);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CrashUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */