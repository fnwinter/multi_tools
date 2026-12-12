package com.blankj.utilcode.util;

import android.content.ContentResolver;
import android.content.res.Resources;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.provider.Settings;
import android.text.TextUtils;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.net.SocketException;
import java.util.Enumeration;
import java.util.UUID;

public final class DeviceUtils {
  private static final String KEY_UDID = "KEY_UDID";
  
  private static volatile String udid;
  
  private DeviceUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static String[] getABIs() {
    return Build.SUPPORTED_ABIS;
  }
  
  public static String getAndroidID() {
    String str2 = Settings.Secure.getString(Utils.getApp().getContentResolver(), "android_id");
    if ("9774d56d682e549c".equals(str2))
      return ""; 
    String str1 = str2;
    if (str2 == null)
      str1 = ""; 
    return str1;
  }
  
  private static InetAddress getInetAddress() {
    try {
      Enumeration<NetworkInterface> enumeration = NetworkInterface.getNetworkInterfaces();
      while (enumeration.hasMoreElements()) {
        NetworkInterface networkInterface = enumeration.nextElement();
        if (!networkInterface.isUp())
          continue; 
        Enumeration<InetAddress> enumeration1 = networkInterface.getInetAddresses();
        while (enumeration1.hasMoreElements()) {
          InetAddress inetAddress = enumeration1.nextElement();
          if (!inetAddress.isLoopbackAddress()) {
            int i = inetAddress.getHostAddress().indexOf(':');
            if (i < 0)
              return inetAddress; 
          } 
        } 
      } 
    } catch (SocketException socketException) {
      socketException.printStackTrace();
    } 
    return null;
  }
  
  public static String getMacAddress() {
    String[] arrayOfString = (String[])null;
    String str = getMacAddress(null);
    if (!TextUtils.isEmpty(str) || getWifiEnabled())
      return str; 
    setWifiEnabled(true);
    setWifiEnabled(false);
    return getMacAddress(null);
  }
  
  public static String getMacAddress(String... paramVarArgs) {
    String str = getMacAddressByNetworkInterface();
    if (isAddressNotInExcepts(str, paramVarArgs))
      return str; 
    str = getMacAddressByInetAddress();
    if (isAddressNotInExcepts(str, paramVarArgs))
      return str; 
    str = getMacAddressByWifiInfo();
    if (isAddressNotInExcepts(str, paramVarArgs))
      return str; 
    str = getMacAddressByFile();
    return isAddressNotInExcepts(str, paramVarArgs) ? str : "";
  }
  
  private static String getMacAddressByFile() {
    ShellUtils.CommandResult commandResult = UtilsBridge.execCmd("getprop wifi.interface", false);
    if (commandResult.result == 0) {
      String str = commandResult.successMsg;
      if (str != null) {
        ShellUtils.CommandResult commandResult1 = UtilsBridge.execCmd("cat /sys/class/net/" + str + "/address", false);
        if (commandResult1.result == 0) {
          String str1 = commandResult1.successMsg;
          if (str1 != null && str1.length() > 0)
            return str1; 
        } 
      } 
    } 
    return "02:00:00:00:00:00";
  }
  
  private static String getMacAddressByInetAddress() {
    try {
      InetAddress inetAddress = getInetAddress();
      if (inetAddress != null) {
        NetworkInterface networkInterface = NetworkInterface.getByInetAddress(inetAddress);
        if (networkInterface != null) {
          byte[] arrayOfByte = networkInterface.getHardwareAddress();
          if (arrayOfByte != null && arrayOfByte.length > 0) {
            StringBuilder stringBuilder = new StringBuilder();
            this();
            int i = arrayOfByte.length;
            for (byte b = 0; b < i; b++) {
              stringBuilder.append(String.format("%02x:", new Object[] { Byte.valueOf(arrayOfByte[b]) }));
            } 
            return stringBuilder.substring(0, stringBuilder.length() - 1);
          } 
        } 
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return "02:00:00:00:00:00";
  }
  
  private static String getMacAddressByNetworkInterface() {
    try {
      Enumeration<NetworkInterface> enumeration = NetworkInterface.getNetworkInterfaces();
      while (enumeration.hasMoreElements()) {
        NetworkInterface networkInterface = enumeration.nextElement();
        if (networkInterface == null || !networkInterface.getName().equalsIgnoreCase("wlan0"))
          continue; 
        byte[] arrayOfByte = networkInterface.getHardwareAddress();
        if (arrayOfByte != null && arrayOfByte.length > 0) {
          StringBuilder stringBuilder = new StringBuilder();
          this();
          int i = arrayOfByte.length;
          for (byte b = 0; b < i; b++) {
            stringBuilder.append(String.format("%02x:", new Object[] { Byte.valueOf(arrayOfByte[b]) }));
          } 
          return stringBuilder.substring(0, stringBuilder.length() - 1);
        } 
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return "02:00:00:00:00:00";
  }
  
  private static String getMacAddressByWifiInfo() {
    try {
      WifiManager wifiManager = (WifiManager)Utils.getApp().getApplicationContext().getSystemService("wifi");
      if (wifiManager != null) {
        WifiInfo wifiInfo = wifiManager.getConnectionInfo();
        if (wifiInfo != null) {
          String str = wifiInfo.getMacAddress();
          boolean bool = TextUtils.isEmpty(str);
          if (!bool)
            return str; 
        } 
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return "02:00:00:00:00:00";
  }
  
  public static String getManufacturer() {
    return Build.MANUFACTURER;
  }
  
  public static String getModel() {
    String str2 = Build.MODEL;
    String str1 = "";
    if (str2 != null)
      str1 = str2.trim().replaceAll("\\s*", ""); 
    return str1;
  }
  
  public static int getSDKVersionCode() {
    return Build.VERSION.SDK_INT;
  }
  
  public static String getSDKVersionName() {
    return Build.VERSION.RELEASE;
  }
  
  private static String getUdid(String paramString1, String paramString2) {
    return paramString2.equals("") ? (paramString1 + UUID.randomUUID().toString().replace("-", "")) : (paramString1 + UUID.nameUUIDFromBytes(paramString2.getBytes()).toString().replace("-", ""));
  }
  
  public static String getUniqueDeviceId() {
    return getUniqueDeviceId("", true);
  }
  
  public static String getUniqueDeviceId(String paramString) {
    return getUniqueDeviceId(paramString, true);
  }
  
  public static String getUniqueDeviceId(String paramString, boolean paramBoolean) {
    // Byte code:
    //   0: iload_1
    //   1: ifne -> 9
    //   4: aload_0
    //   5: invokestatic getUniqueDeviceIdReal : (Ljava/lang/String;)Ljava/lang/String;
    //   8: areturn
    //   9: getstatic com/blankj/utilcode/util/DeviceUtils.udid : Ljava/lang/String;
    //   12: ifnonnull -> 73
    //   15: ldc com/blankj/utilcode/util/DeviceUtils
    //   17: monitorenter
    //   18: getstatic com/blankj/utilcode/util/DeviceUtils.udid : Ljava/lang/String;
    //   21: ifnonnull -> 61
    //   24: invokestatic getSpUtils4Utils : ()Lcom/blankj/utilcode/util/SPUtils;
    //   27: ldc 'KEY_UDID'
    //   29: aconst_null
    //   30: invokevirtual getString : (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    //   33: astore_2
    //   34: aload_2
    //   35: ifnull -> 51
    //   38: aload_2
    //   39: putstatic com/blankj/utilcode/util/DeviceUtils.udid : Ljava/lang/String;
    //   42: getstatic com/blankj/utilcode/util/DeviceUtils.udid : Ljava/lang/String;
    //   45: astore_0
    //   46: ldc com/blankj/utilcode/util/DeviceUtils
    //   48: monitorexit
    //   49: aload_0
    //   50: areturn
    //   51: aload_0
    //   52: invokestatic getUniqueDeviceIdReal : (Ljava/lang/String;)Ljava/lang/String;
    //   55: astore_0
    //   56: ldc com/blankj/utilcode/util/DeviceUtils
    //   58: monitorexit
    //   59: aload_0
    //   60: areturn
    //   61: ldc com/blankj/utilcode/util/DeviceUtils
    //   63: monitorexit
    //   64: goto -> 73
    //   67: astore_0
    //   68: ldc com/blankj/utilcode/util/DeviceUtils
    //   70: monitorexit
    //   71: aload_0
    //   72: athrow
    //   73: getstatic com/blankj/utilcode/util/DeviceUtils.udid : Ljava/lang/String;
    //   76: areturn
    // Exception table:
    //   from	to	target	type
    //   18	34	67	finally
    //   38	49	67	finally
    //   51	59	67	finally
    //   61	64	67	finally
    //   68	71	67	finally
  }
  
  public static String getUniqueDeviceId(boolean paramBoolean) {
    return getUniqueDeviceId("", paramBoolean);
  }
  
  private static String getUniqueDeviceIdReal(String paramString) {
    try {
      String str = getAndroidID();
      if (!TextUtils.isEmpty(str)) {
        StringBuilder stringBuilder = new StringBuilder();
        this();
        return saveUdid(stringBuilder.append(paramString).append(2).toString(), str);
      } 
    } catch (Exception exception) {}
    return saveUdid(paramString + '\t', "");
  }
  
  private static boolean getWifiEnabled() {
    WifiManager wifiManager = (WifiManager)Utils.getApp().getSystemService("wifi");
    return (wifiManager == null) ? false : wifiManager.isWifiEnabled();
  }
  
  public static boolean isAdbEnabled() {
    ContentResolver contentResolver = Utils.getApp().getContentResolver();
    boolean bool = false;
    if (Settings.Secure.getInt(contentResolver, "adb_enabled", 0) > 0)
      bool = true; 
    return bool;
  }
  
  private static boolean isAddressNotInExcepts(String paramString, String... paramVarArgs) {
    if (TextUtils.isEmpty(paramString))
      return false; 
    if ("02:00:00:00:00:00".equals(paramString))
      return false; 
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        String str = paramVarArgs[b];
        if (str != null && str.equals(paramString))
          return false; 
      } 
    } 
    return true;
  }
  
  public static boolean isDevelopmentSettingsEnabled() {
    ContentResolver contentResolver = Utils.getApp().getContentResolver();
    boolean bool = false;
    if (Settings.Global.getInt(contentResolver, "development_settings_enabled", 0) > 0)
      bool = true; 
    return bool;
  }
  
  public static boolean isDeviceRooted() {
    for (byte b = 0; b < 11; b++) {
      (new String[11])[0] = "/system/bin/";
      (new String[11])[1] = "/system/xbin/";
      (new String[11])[2] = "/sbin/";
      (new String[11])[3] = "/system/sd/xbin/";
      (new String[11])[4] = "/system/bin/failsafe/";
      (new String[11])[5] = "/data/local/xbin/";
      (new String[11])[6] = "/data/local/bin/";
      (new String[11])[7] = "/data/local/";
      (new String[11])[8] = "/system/sbin/";
      (new String[11])[9] = "/usr/bin/";
      (new String[11])[10] = "/vendor/bin/";
      String str = (new String[11])[b];
      if ((new File(str + "su")).exists())
        return true; 
    } 
    return false;
  }
  
  public static boolean isEmulator() {
    // Byte code:
    //   0: getstatic android/os/Build.FINGERPRINT : Ljava/lang/String;
    //   3: ldc_w 'generic'
    //   6: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   9: ifne -> 228
    //   12: getstatic android/os/Build.FINGERPRINT : Ljava/lang/String;
    //   15: invokevirtual toLowerCase : ()Ljava/lang/String;
    //   18: ldc_w 'vbox'
    //   21: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   24: ifne -> 228
    //   27: getstatic android/os/Build.FINGERPRINT : Ljava/lang/String;
    //   30: invokevirtual toLowerCase : ()Ljava/lang/String;
    //   33: ldc_w 'test-keys'
    //   36: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   39: ifne -> 228
    //   42: getstatic android/os/Build.MODEL : Ljava/lang/String;
    //   45: ldc_w 'google_sdk'
    //   48: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   51: ifne -> 228
    //   54: getstatic android/os/Build.MODEL : Ljava/lang/String;
    //   57: ldc_w 'Emulator'
    //   60: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   63: ifne -> 228
    //   66: getstatic android/os/Build.MODEL : Ljava/lang/String;
    //   69: ldc_w 'Android SDK built for x86'
    //   72: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   75: ifne -> 228
    //   78: getstatic android/os/Build.MANUFACTURER : Ljava/lang/String;
    //   81: ldc_w 'Genymotion'
    //   84: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   87: ifne -> 228
    //   90: getstatic android/os/Build.BRAND : Ljava/lang/String;
    //   93: ldc_w 'generic'
    //   96: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   99: ifeq -> 114
    //   102: getstatic android/os/Build.DEVICE : Ljava/lang/String;
    //   105: ldc_w 'generic'
    //   108: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   111: ifne -> 228
    //   114: ldc_w 'google_sdk'
    //   117: getstatic android/os/Build.PRODUCT : Ljava/lang/String;
    //   120: invokevirtual equals : (Ljava/lang/Object;)Z
    //   123: ifeq -> 129
    //   126: goto -> 228
    //   129: invokestatic getApp : ()Landroid/app/Application;
    //   132: ldc_w 'phone'
    //   135: invokevirtual getSystemService : (Ljava/lang/String;)Ljava/lang/Object;
    //   138: checkcast android/telephony/TelephonyManager
    //   141: astore_0
    //   142: aload_0
    //   143: ifnull -> 158
    //   146: aload_0
    //   147: invokevirtual getNetworkOperatorName : ()Ljava/lang/String;
    //   150: astore_0
    //   151: aload_0
    //   152: ifnull -> 158
    //   155: goto -> 161
    //   158: ldc ''
    //   160: astore_0
    //   161: aload_0
    //   162: invokevirtual toLowerCase : ()Ljava/lang/String;
    //   165: ldc_w 'android'
    //   168: invokevirtual equals : (Ljava/lang/Object;)Z
    //   171: ifeq -> 176
    //   174: iconst_1
    //   175: ireturn
    //   176: new android/content/Intent
    //   179: dup
    //   180: invokespecial <init> : ()V
    //   183: astore_0
    //   184: aload_0
    //   185: ldc_w 'tel:123456'
    //   188: invokestatic parse : (Ljava/lang/String;)Landroid/net/Uri;
    //   191: invokevirtual setData : (Landroid/net/Uri;)Landroid/content/Intent;
    //   194: pop
    //   195: aload_0
    //   196: ldc_w 'android.intent.action.DIAL'
    //   199: invokevirtual setAction : (Ljava/lang/String;)Landroid/content/Intent;
    //   202: pop
    //   203: aload_0
    //   204: invokestatic getApp : ()Landroid/app/Application;
    //   207: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   210: invokevirtual resolveActivity : (Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;
    //   213: ifnonnull -> 218
    //   216: iconst_1
    //   217: ireturn
    //   218: invokestatic isEmulatorByCpu : ()Z
    //   221: ifeq -> 226
    //   224: iconst_1
    //   225: ireturn
    //   226: iconst_0
    //   227: ireturn
    //   228: iconst_1
    //   229: ireturn
  }
  
  private static boolean isEmulatorByCpu() {
    String str = readCpuInfo();
    return (str.contains("intel") || str.contains("amd"));
  }
  
  public static boolean isSameDevice(String paramString) {
    if (TextUtils.isEmpty(paramString) && paramString.length() < 33)
      return false; 
    if (paramString.equals(udid))
      return true; 
    if (paramString.equals(UtilsBridge.getSpUtils4Utils().getString("KEY_UDID", null)))
      return true; 
    int j = paramString.length();
    int i = j - 32;
    String str = paramString.substring(j - 33, i);
    if (str.startsWith("1")) {
      str = getMacAddress();
      return str.equals("") ? false : paramString.substring(i).equals(getUdid("", str));
    } 
    if (str.startsWith("2")) {
      str = getAndroidID();
      return TextUtils.isEmpty(str) ? false : paramString.substring(i).equals(getUdid("", str));
    } 
    return false;
  }
  
  public static boolean isTablet() {
    boolean bool;
    if (((Resources.getSystem().getConfiguration()).screenLayout & 0xF) >= 3) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static String readCpuInfo() {
    String str;
    try {
      ProcessBuilder processBuilder = new ProcessBuilder();
      this(new String[] { "/system/bin/cat", "/proc/cpuinfo" });
      Process process = processBuilder.start();
      StringBuilder stringBuilder = new StringBuilder();
      this();
      BufferedReader bufferedReader = new BufferedReader();
      InputStreamReader inputStreamReader = new InputStreamReader();
      this(process.getInputStream(), "utf-8");
      this(inputStreamReader);
      while (true) {
        String str1 = bufferedReader.readLine();
        if (str1 != null) {
          stringBuilder.append(str1);
          continue;
        } 
        bufferedReader.close();
        return stringBuilder.toString().toLowerCase();
      } 
    } catch (IOException iOException) {
      str = "";
    } 
    return str;
  }
  
  private static String saveUdid(String paramString1, String paramString2) {
    udid = getUdid(paramString1, paramString2);
    UtilsBridge.getSpUtils4Utils().put("KEY_UDID", udid);
    return udid;
  }
  
  private static void setWifiEnabled(boolean paramBoolean) {
    WifiManager wifiManager = (WifiManager)Utils.getApp().getSystemService("wifi");
    if (wifiManager == null)
      return; 
    if (paramBoolean == wifiManager.isWifiEnabled())
      return; 
    wifiManager.setWifiEnabled(paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\DeviceUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */