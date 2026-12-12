package com.blankj.utilcode.util;

import android.app.Activity;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;

public final class MetaDataUtils {
  private MetaDataUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static String getMetaDataInActivity(Activity paramActivity, String paramString) {
    return getMetaDataInActivity((Class)paramActivity.getClass(), paramString);
  }
  
  public static String getMetaDataInActivity(Class<? extends Activity> paramClass, String paramString) {
    String str;
    PackageManager packageManager = Utils.getApp().getPackageManager();
    ComponentName componentName = new ComponentName((Context)Utils.getApp(), paramClass);
    try {
      str = String.valueOf((packageManager.getActivityInfo(componentName, 128)).metaData.get(paramString));
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      str = "";
    } 
    return str;
  }
  
  public static String getMetaDataInApp(String paramString) {
    String str1;
    PackageManager packageManager = Utils.getApp().getPackageManager();
    String str2 = Utils.getApp().getPackageName();
    try {
      paramString = String.valueOf((packageManager.getApplicationInfo(str2, 128)).metaData.get(paramString));
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      str1 = "";
    } 
    return str1;
  }
  
  public static String getMetaDataInReceiver(BroadcastReceiver paramBroadcastReceiver, String paramString) {
    return getMetaDataInReceiver((Class)paramBroadcastReceiver.getClass(), paramString);
  }
  
  public static String getMetaDataInReceiver(Class<? extends BroadcastReceiver> paramClass, String paramString) {
    String str;
    PackageManager packageManager = Utils.getApp().getPackageManager();
    ComponentName componentName = new ComponentName((Context)Utils.getApp(), paramClass);
    try {
      str = String.valueOf((packageManager.getReceiverInfo(componentName, 128)).metaData.get(paramString));
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      str = "";
    } 
    return str;
  }
  
  public static String getMetaDataInService(Service paramService, String paramString) {
    return getMetaDataInService((Class)paramService.getClass(), paramString);
  }
  
  public static String getMetaDataInService(Class<? extends Service> paramClass, String paramString) {
    String str;
    PackageManager packageManager = Utils.getApp().getPackageManager();
    ComponentName componentName = new ComponentName((Context)Utils.getApp(), paramClass);
    try {
      str = String.valueOf((packageManager.getServiceInfo(componentName, 128)).metaData.get(paramString));
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      str = "";
    } 
    return str;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\MetaDataUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */