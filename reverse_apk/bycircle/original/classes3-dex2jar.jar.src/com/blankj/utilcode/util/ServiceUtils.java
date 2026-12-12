package com.blankj.utilcode.util;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

public final class ServiceUtils {
  private ServiceUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void bindService(Intent paramIntent, ServiceConnection paramServiceConnection, int paramInt) {
    try {
      Utils.getApp().bindService(paramIntent, paramServiceConnection, paramInt);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static void bindService(Class<?> paramClass, ServiceConnection paramServiceConnection, int paramInt) {
    bindService(new Intent((Context)Utils.getApp(), paramClass), paramServiceConnection, paramInt);
  }
  
  public static void bindService(String paramString, ServiceConnection paramServiceConnection, int paramInt) {
    try {
      bindService(Class.forName(paramString), paramServiceConnection, paramInt);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static Set<String> getAllRunningServices() {
    List list = ((ActivityManager)Utils.getApp().getSystemService("activity")).getRunningServices(2147483647);
    HashSet<String> hashSet = new HashSet();
    if (list == null || list.size() == 0)
      return null; 
    Iterator iterator = list.iterator();
    while (iterator.hasNext())
      hashSet.add(((ActivityManager.RunningServiceInfo)iterator.next()).service.getClassName()); 
    return hashSet;
  }
  
  public static boolean isServiceRunning(Class<?> paramClass) {
    return isServiceRunning(paramClass.getName());
  }
  
  public static boolean isServiceRunning(String paramString) {
    try {
      List list = ((ActivityManager)Utils.getApp().getSystemService("activity")).getRunningServices(2147483647);
      if (list != null && list.size() != 0) {
        Iterator iterator = list.iterator();
        while (iterator.hasNext()) {
          boolean bool = paramString.equals(((ActivityManager.RunningServiceInfo)iterator.next()).service.getClassName());
          if (bool)
            return true; 
        } 
      } 
    } catch (Exception exception) {}
    return false;
  }
  
  public static void startService(Intent paramIntent) {
    try {
      paramIntent.setFlags(32);
      Utils.getApp().startForegroundService(paramIntent);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static void startService(Class<?> paramClass) {
    startService(new Intent((Context)Utils.getApp(), paramClass));
  }
  
  public static void startService(String paramString) {
    try {
      startService(Class.forName(paramString));
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public static boolean stopService(Intent paramIntent) {
    try {
      return Utils.getApp().stopService(paramIntent);
    } catch (Exception exception) {
      exception.printStackTrace();
      return false;
    } 
  }
  
  public static boolean stopService(Class<?> paramClass) {
    return stopService(new Intent((Context)Utils.getApp(), paramClass));
  }
  
  public static boolean stopService(String paramString) {
    try {
      return stopService(Class.forName(paramString));
    } catch (Exception exception) {
      exception.printStackTrace();
      return false;
    } 
  }
  
  public static void unbindService(ServiceConnection paramServiceConnection) {
    Utils.getApp().unbindService(paramServiceConnection);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ServiceUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */