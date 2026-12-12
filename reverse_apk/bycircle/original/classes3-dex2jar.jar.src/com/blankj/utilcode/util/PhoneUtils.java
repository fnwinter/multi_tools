package com.blankj.utilcode.util;

import android.os.Build;
import android.telephony.TelephonyManager;
import android.text.TextUtils;

public final class PhoneUtils {
  private PhoneUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void call(String paramString) {
    Utils.getApp().startActivity(UtilsBridge.getCallIntent(paramString));
  }
  
  public static void dial(String paramString) {
    Utils.getApp().startActivity(UtilsBridge.getDialIntent(paramString));
  }
  
  public static String getDeviceId() {
    int i = Build.VERSION.SDK_INT;
    String str1 = "";
    if (i >= 29)
      return ""; 
    TelephonyManager telephonyManager = getTelephonyManager();
    String str3 = telephonyManager.getDeviceId();
    if (!TextUtils.isEmpty(str3))
      return str3; 
    str3 = telephonyManager.getImei();
    if (!TextUtils.isEmpty(str3))
      return str3; 
    String str2 = telephonyManager.getMeid();
    if (!TextUtils.isEmpty(str2))
      str1 = str2; 
    return str1;
  }
  
  public static String getIMEI() {
    return getImeiOrMeid(true);
  }
  
  public static String getIMSI() {
    if (Build.VERSION.SDK_INT >= 29)
      try {
        getTelephonyManager().getSubscriberId();
      } catch (SecurityException securityException) {
        securityException.printStackTrace();
        return "";
      }  
    return getTelephonyManager().getSubscriberId();
  }
  
  public static String getImeiOrMeid(boolean paramBoolean) {
    if (Build.VERSION.SDK_INT >= 29)
      return ""; 
    TelephonyManager telephonyManager = getTelephonyManager();
    return paramBoolean ? getMinOne(telephonyManager.getImei(0), telephonyManager.getImei(1)) : getMinOne(telephonyManager.getMeid(0), telephonyManager.getMeid(1));
  }
  
  public static String getMEID() {
    return getImeiOrMeid(false);
  }
  
  private static String getMinOne(String paramString1, String paramString2) {
    boolean bool2 = TextUtils.isEmpty(paramString1);
    boolean bool1 = TextUtils.isEmpty(paramString2);
    return (bool2 && bool1) ? "" : ((!bool2 && !bool1) ? ((paramString1.compareTo(paramString2) <= 0) ? paramString1 : paramString2) : (!bool2 ? paramString1 : paramString2));
  }
  
  public static int getPhoneType() {
    return getTelephonyManager().getPhoneType();
  }
  
  public static String getSerial() {
    if (Build.VERSION.SDK_INT >= 29)
      try {
        return Build.getSerial();
      } catch (SecurityException securityException) {
        securityException.printStackTrace();
        return "";
      }  
    return Build.getSerial();
  }
  
  public static String getSimOperatorByMnc() {
    String str = getTelephonyManager().getSimOperator();
    if (str == null)
      return ""; 
    str.hashCode();
    int i = str.hashCode();
    byte b = -1;
    switch (i) {
      case 49679532:
        if (!str.equals("46020"))
          break; 
        b = 9;
        break;
      case 49679502:
        if (!str.equals("46011"))
          break; 
        b = 8;
        break;
      case 49679479:
        if (!str.equals("46009"))
          break; 
        b = 7;
        break;
      case 49679477:
        if (!str.equals("46007"))
          break; 
        b = 6;
        break;
      case 49679476:
        if (!str.equals("46006"))
          break; 
        b = 5;
        break;
      case 49679475:
        if (!str.equals("46005"))
          break; 
        b = 4;
        break;
      case 49679473:
        if (!str.equals("46003"))
          break; 
        b = 3;
        break;
      case 49679472:
        if (!str.equals("46002"))
          break; 
        b = 2;
        break;
      case 49679471:
        if (!str.equals("46001"))
          break; 
        b = 1;
        break;
      case 49679470:
        if (!str.equals("46000"))
          break; 
        b = 0;
        break;
    } 
    switch (b) {
      default:
        return str;
      case 3:
      case 4:
      case 8:
        return "中国电信";
      case 1:
      case 5:
      case 7:
        return "中国联通";
      case 0:
      case 2:
      case 6:
      case 9:
        break;
    } 
    return "中国移动";
  }
  
  public static String getSimOperatorName() {
    return getTelephonyManager().getSimOperatorName();
  }
  
  private static String getSystemPropertyByReflect(String paramString) {
    try {
      Class<?> clazz = Class.forName("android.os.SystemProperties");
      return (String)clazz.getMethod("get", new Class[] { String.class, String.class }).invoke(clazz, new Object[] { paramString, "" });
    } catch (Exception exception) {
      return "";
    } 
  }
  
  private static TelephonyManager getTelephonyManager() {
    return (TelephonyManager)Utils.getApp().getSystemService("phone");
  }
  
  public static boolean isPhone() {
    boolean bool;
    if (getTelephonyManager().getPhoneType() != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isSimCardReady() {
    boolean bool;
    if (getTelephonyManager().getSimState() == 5) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static void sendSms(String paramString1, String paramString2) {
    Utils.getApp().startActivity(UtilsBridge.getSendSmsIntent(paramString1, paramString2));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\PhoneUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */