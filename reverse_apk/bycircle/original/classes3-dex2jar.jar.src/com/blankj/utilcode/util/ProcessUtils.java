package com.blankj.utilcode.util;

import android.app.ActivityManager;
import android.app.AppOpsManager;
import android.app.Application;
import android.app.usage.UsageStats;
import android.app.usage.UsageStatsManager;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.lang.reflect.Field;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

public final class ProcessUtils {
  private ProcessUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static Set<String> getAllBackgroundProcesses() {
    List list = ((ActivityManager)Utils.getApp().getSystemService("activity")).getRunningAppProcesses();
    HashSet<? super String> hashSet = new HashSet();
    if (list != null) {
      Iterator iterator = list.iterator();
      while (iterator.hasNext())
        Collections.addAll(hashSet, ((ActivityManager.RunningAppProcessInfo)iterator.next()).pkgList); 
    } 
    return (Set)hashSet;
  }
  
  public static String getCurrentProcessName() {
    String str = getCurrentProcessNameByFile();
    if (!TextUtils.isEmpty(str))
      return str; 
    str = getCurrentProcessNameByAms();
    return !TextUtils.isEmpty(str) ? str : getCurrentProcessNameByReflect();
  }
  
  private static String getCurrentProcessNameByAms() {
    String str1;
    String str2 = "";
    try {
      ActivityManager activityManager = (ActivityManager)Utils.getApp().getSystemService("activity");
      if (activityManager == null)
        return ""; 
      List list = activityManager.getRunningAppProcesses();
      str1 = str2;
      if (list != null)
        if (list.size() == 0) {
          str1 = str2;
        } else {
          int i = Process.myPid();
          Iterator<ActivityManager.RunningAppProcessInfo> iterator = list.iterator();
          while (true) {
            str1 = str2;
            if (iterator.hasNext()) {
              ActivityManager.RunningAppProcessInfo runningAppProcessInfo = iterator.next();
              if (runningAppProcessInfo.pid == i && runningAppProcessInfo.processName != null) {
                String str = runningAppProcessInfo.processName;
                break;
              } 
              continue;
            } 
            break;
          } 
        }  
    } catch (Exception exception) {
      str1 = str2;
    } 
    return str1;
  }
  
  private static String getCurrentProcessNameByFile() {
    try {
      File file = new File();
      StringBuilder stringBuilder = new StringBuilder();
      this("/proc/");
      this(stringBuilder.append(Process.myPid()).append("/cmdline").toString());
      BufferedReader bufferedReader = new BufferedReader();
      FileReader fileReader = new FileReader();
      this(file);
      this(fileReader);
      String str = bufferedReader.readLine().trim();
      bufferedReader.close();
      return str;
    } catch (Exception exception) {
      exception.printStackTrace();
      return "";
    } 
  }
  
  private static String getCurrentProcessNameByReflect() {
    Object object;
    try {
      Application application = Utils.getApp();
      Field field = application.getClass().getField("mLoadedApk");
      field.setAccessible(true);
      Object object1 = field.get(application);
      field = object1.getClass().getDeclaredField("mActivityThread");
      field.setAccessible(true);
      object = field.get(object1);
      object = object.getClass().getDeclaredMethod("getProcessName", new Class[0]).invoke(object, new Object[0]);
    } catch (Exception exception) {
      exception.printStackTrace();
      object = "";
    } 
    return (String)object;
  }
  
  public static String getForegroundProcessName() {
    List list1 = ((ActivityManager)Utils.getApp().getSystemService("activity")).getRunningAppProcesses();
    if (list1 != null && list1.size() > 0)
      for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : list1) {
        if (runningAppProcessInfo.importance == 100)
          return runningAppProcessInfo.processName; 
      }  
    PackageManager packageManager = Utils.getApp().getPackageManager();
    Intent intent = new Intent("android.settings.USAGE_ACCESS_SETTINGS");
    List list2 = packageManager.queryIntentActivities(intent, 65536);
    Log.i("ProcessUtils", list2.toString());
    if (list2.size() <= 0) {
      Log.i("ProcessUtils", "getForegroundProcessName: noun of access to usage information.");
      return "";
    } 
    try {
      UsageStats usageStats;
      AppOpsManager appOpsManager1;
      String str;
      ApplicationInfo applicationInfo = packageManager.getApplicationInfo(Utils.getApp().getPackageName(), 0);
      AppOpsManager appOpsManager2 = (AppOpsManager)Utils.getApp().getSystemService("appops");
      if (appOpsManager2.checkOpNoThrow("android:get_usage_stats", applicationInfo.uid, applicationInfo.packageName) != 0) {
        intent.addFlags(268435456);
        Utils.getApp().startActivity(intent);
      } 
      if (appOpsManager2.checkOpNoThrow("android:get_usage_stats", applicationInfo.uid, applicationInfo.packageName) != 0) {
        Log.i("ProcessUtils", "getForegroundProcessName: refuse to device usage stats.");
        return "";
      } 
      UsageStatsManager usageStatsManager = (UsageStatsManager)Utils.getApp().getSystemService("usagestats");
      appOpsManager2 = null;
      if (usageStatsManager != null) {
        long l = System.currentTimeMillis();
        List list = usageStatsManager.queryUsageStats(4, l - 604800000L, l);
      } else {
        usageStatsManager = null;
      } 
      if (usageStatsManager == null || usageStatsManager.isEmpty())
        return ""; 
      Iterator<UsageStats> iterator = usageStatsManager.iterator();
      usageStatsManager = null;
      while (iterator.hasNext()) {
        UsageStats usageStats1 = iterator.next();
        if (usageStatsManager == null || usageStats1.getLastTimeUsed() > usageStatsManager.getLastTimeUsed())
          usageStats = usageStats1; 
      } 
      if (usageStats == null) {
        appOpsManager1 = appOpsManager2;
      } else {
        str = appOpsManager1.getPackageName();
      } 
      return str;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return "";
    } 
  }
  
  public static boolean isMainProcess() {
    return Utils.getApp().getPackageName().equals(getCurrentProcessName());
  }
  
  public static Set<String> killAllBackgroundProcesses() {
    ActivityManager activityManager = (ActivityManager)Utils.getApp().getSystemService("activity");
    List list = activityManager.getRunningAppProcesses();
    HashSet<String> hashSet = new HashSet();
    if (list == null)
      return hashSet; 
    Iterator iterator = list.iterator();
    while (true) {
      boolean bool = iterator.hasNext();
      byte b = 0;
      if (bool) {
        String[] arrayOfString = ((ActivityManager.RunningAppProcessInfo)iterator.next()).pkgList;
        int i = arrayOfString.length;
        while (b < i) {
          String str = arrayOfString[b];
          activityManager.killBackgroundProcesses(str);
          hashSet.add(str);
          b++;
        } 
        continue;
      } 
      Iterator iterator1 = activityManager.getRunningAppProcesses().iterator();
      while (iterator1.hasNext()) {
        String[] arrayOfString = ((ActivityManager.RunningAppProcessInfo)iterator1.next()).pkgList;
        int i = arrayOfString.length;
        for (b = 0; b < i; b++)
          hashSet.remove(arrayOfString[b]); 
      } 
      return hashSet;
    } 
  }
  
  public static boolean killBackgroundProcesses(String paramString) {
    ActivityManager activityManager = (ActivityManager)Utils.getApp().getSystemService("activity");
    List list = activityManager.getRunningAppProcesses();
    if (list != null && list.size() != 0) {
      Iterator iterator = list.iterator();
      while (iterator.hasNext()) {
        if (Arrays.<String>asList(((ActivityManager.RunningAppProcessInfo)iterator.next()).pkgList).contains(paramString))
          activityManager.killBackgroundProcesses(paramString); 
      } 
      List list1 = activityManager.getRunningAppProcesses();
      if (list1 != null && list1.size() != 0) {
        Iterator iterator1 = list1.iterator();
        while (iterator1.hasNext()) {
          if (Arrays.<String>asList(((ActivityManager.RunningAppProcessInfo)iterator1.next()).pkgList).contains(paramString))
            return false; 
        } 
      } 
    } 
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ProcessUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */