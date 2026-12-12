package com.tencent.mmkv;

import android.app.ActivityManager;
import android.app.Application;
import android.content.Context;
import android.os.Build;
import android.os.Process;
import android.text.TextUtils;
import java.lang.reflect.Method;
import java.util.List;

class MMKVProcessUtil {
  private static String currentProcessName = "";
  
  public static String getCurrentProcessName(Context paramContext) {
    if (!TextUtils.isEmpty(currentProcessName))
      return currentProcessName; 
    String str2 = getCurrentProcessNameByApplication();
    currentProcessName = str2;
    if (!TextUtils.isEmpty(str2))
      return currentProcessName; 
    str2 = getCurrentProcessNameByActivityThread();
    currentProcessName = str2;
    if (!TextUtils.isEmpty(str2))
      return currentProcessName; 
    String str1 = getCurrentProcessNameByActivityManager(paramContext);
    currentProcessName = str1;
    return str1;
  }
  
  private static String getCurrentProcessNameByActivityManager(Context paramContext) {
    int i = Process.myPid();
    ActivityManager activityManager = (ActivityManager)paramContext.getSystemService("activity");
    if (activityManager != null) {
      List list = activityManager.getRunningAppProcesses();
      if (list != null)
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : list) {
          if (runningAppProcessInfo.pid == i)
            return runningAppProcessInfo.processName; 
        }  
    } 
    return "";
  }
  
  private static String getCurrentProcessNameByActivityThread() {
    String str1;
    String str2 = "";
    try {
      Method method = Class.forName("android.app.ActivityThread").getDeclaredMethod("currentProcessName", new Class[0]);
      method.setAccessible(true);
      Object object = method.invoke(null, new Object[0]);
    } finally {
      Exception exception = null;
      exception.printStackTrace();
    } 
    return str1;
  }
  
  private static String getCurrentProcessNameByApplication() {
    return (Build.VERSION.SDK_INT >= 28) ? Application.getProcessName() : "";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\MMKVProcessUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */