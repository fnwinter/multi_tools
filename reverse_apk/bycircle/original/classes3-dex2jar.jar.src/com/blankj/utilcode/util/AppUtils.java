package com.blankj.utilcode.util;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Process;
import android.util.Log;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public final class AppUtils {
  private AppUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void exitApp() {
    UtilsBridge.finishAllActivities();
    System.exit(0);
  }
  
  public static AppInfo getApkInfo(File paramFile) {
    return (paramFile == null || !paramFile.isFile() || !paramFile.exists()) ? null : getApkInfo(paramFile.getAbsolutePath());
  }
  
  public static AppInfo getApkInfo(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return null; 
    PackageManager packageManager = Utils.getApp().getPackageManager();
    if (packageManager == null)
      return null; 
    PackageInfo packageInfo = packageManager.getPackageArchiveInfo(paramString, 0);
    if (packageInfo == null)
      return null; 
    ApplicationInfo applicationInfo = packageInfo.applicationInfo;
    applicationInfo.sourceDir = paramString;
    applicationInfo.publicSourceDir = paramString;
    return getBean(packageManager, packageInfo);
  }
  
  public static Drawable getAppIcon() {
    return getAppIcon(Utils.getApp().getPackageName());
  }
  
  public static Drawable getAppIcon(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    PackageInfo packageInfo = null;
    if (bool)
      return null; 
    try {
      Drawable drawable;
      PackageManager packageManager = Utils.getApp().getPackageManager();
      PackageInfo packageInfo1 = packageManager.getPackageInfo(paramString, 0);
      if (packageInfo1 == null) {
        packageInfo1 = packageInfo;
      } else {
        drawable = packageInfo1.applicationInfo.loadIcon(packageManager);
      } 
      return drawable;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return null;
    } 
  }
  
  public static int getAppIconId() {
    return getAppIconId(Utils.getApp().getPackageName());
  }
  
  public static int getAppIconId(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    int i = 0;
    if (bool)
      return 0; 
    try {
      PackageInfo packageInfo = Utils.getApp().getPackageManager().getPackageInfo(paramString, 0);
      if (packageInfo != null)
        i = packageInfo.applicationInfo.icon; 
      return i;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return 0;
    } 
  }
  
  public static AppInfo getAppInfo() {
    return getAppInfo(Utils.getApp().getPackageName());
  }
  
  public static AppInfo getAppInfo(String paramString) {
    try {
      PackageManager packageManager = Utils.getApp().getPackageManager();
      return (packageManager == null) ? null : getBean(packageManager, packageManager.getPackageInfo(paramString, 0));
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return null;
    } 
  }
  
  public static int getAppMinSdkVersion() {
    return getAppMinSdkVersion(Utils.getApp().getPackageName());
  }
  
  public static int getAppMinSdkVersion(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    int i = -1;
    if (bool)
      return -1; 
    try {
      PackageInfo packageInfo = Utils.getApp().getPackageManager().getPackageInfo(paramString, 0);
      if (packageInfo == null)
        return -1; 
      ApplicationInfo applicationInfo = packageInfo.applicationInfo;
      if (applicationInfo != null)
        i = applicationInfo.minSdkVersion; 
      return i;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return -1;
    } 
  }
  
  public static String getAppName() {
    return getAppName(Utils.getApp().getPackageName());
  }
  
  public static String getAppName(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    String str = "";
    if (bool)
      return ""; 
    try {
      String str1;
      PackageManager packageManager = Utils.getApp().getPackageManager();
      PackageInfo packageInfo = packageManager.getPackageInfo(paramString, 0);
      if (packageInfo == null) {
        str1 = str;
      } else {
        str1 = ((PackageInfo)str1).applicationInfo.loadLabel(packageManager).toString();
      } 
      return str1;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return "";
    } 
  }
  
  public static String getAppPackageName() {
    return Utils.getApp().getPackageName();
  }
  
  public static String getAppPath() {
    return getAppPath(Utils.getApp().getPackageName());
  }
  
  public static String getAppPath(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    String str = "";
    if (bool)
      return ""; 
    try {
      String str1;
      PackageInfo packageInfo = Utils.getApp().getPackageManager().getPackageInfo(paramString, 0);
      if (packageInfo == null) {
        str1 = str;
      } else {
        str1 = ((PackageInfo)str1).applicationInfo.sourceDir;
      } 
      return str1;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return "";
    } 
  }
  
  public static Signature[] getAppSignatures() {
    return getAppSignatures(Utils.getApp().getPackageName());
  }
  
  public static Signature[] getAppSignatures(File paramFile) {
    SigningInfo signingInfo;
    if (paramFile == null)
      return null; 
    PackageManager packageManager = Utils.getApp().getPackageManager();
    if (Build.VERSION.SDK_INT >= 28) {
      PackageInfo packageInfo1 = packageManager.getPackageArchiveInfo(paramFile.getAbsolutePath(), 134217728);
      if (packageInfo1 == null)
        return null; 
      signingInfo = packageInfo1.signingInfo;
      return signingInfo.hasMultipleSigners() ? signingInfo.getApkContentsSigners() : signingInfo.getSigningCertificateHistory();
    } 
    PackageInfo packageInfo = packageManager.getPackageArchiveInfo(signingInfo.getAbsolutePath(), 64);
    return (packageInfo == null) ? null : packageInfo.signatures;
  }
  
  public static Signature[] getAppSignatures(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return null; 
    try {
      SigningInfo signingInfo;
      PackageManager packageManager = Utils.getApp().getPackageManager();
      if (Build.VERSION.SDK_INT >= 28) {
        PackageInfo packageInfo1 = packageManager.getPackageInfo(paramString, 134217728);
        if (packageInfo1 == null)
          return null; 
        signingInfo = packageInfo1.signingInfo;
        return signingInfo.hasMultipleSigners() ? signingInfo.getApkContentsSigners() : signingInfo.getSigningCertificateHistory();
      } 
      PackageInfo packageInfo = packageManager.getPackageInfo((String)signingInfo, 64);
      return (packageInfo == null) ? null : packageInfo.signatures;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return null;
    } 
  }
  
  private static List<String> getAppSignaturesHash(String paramString1, String paramString2) {
    ArrayList<String> arrayList = new ArrayList();
    if (UtilsBridge.isSpace(paramString1))
      return arrayList; 
    Signature[] arrayOfSignature = getAppSignatures(paramString1);
    if (arrayOfSignature != null && arrayOfSignature.length > 0) {
      int i = arrayOfSignature.length;
      for (byte b = 0; b < i; b++)
        arrayList.add(UtilsBridge.bytes2HexString(UtilsBridge.hashTemplate(arrayOfSignature[b].toByteArray(), paramString2)).replaceAll("(?<=[0-9A-F]{2})[0-9A-F]{2}", ":$0")); 
    } 
    return arrayList;
  }
  
  public static List<String> getAppSignaturesMD5() {
    return getAppSignaturesMD5(Utils.getApp().getPackageName());
  }
  
  public static List<String> getAppSignaturesMD5(String paramString) {
    return getAppSignaturesHash(paramString, "MD5");
  }
  
  public static List<String> getAppSignaturesSHA1() {
    return getAppSignaturesSHA1(Utils.getApp().getPackageName());
  }
  
  public static List<String> getAppSignaturesSHA1(String paramString) {
    return getAppSignaturesHash(paramString, "SHA1");
  }
  
  public static List<String> getAppSignaturesSHA256() {
    return getAppSignaturesSHA256(Utils.getApp().getPackageName());
  }
  
  public static List<String> getAppSignaturesSHA256(String paramString) {
    return getAppSignaturesHash(paramString, "SHA256");
  }
  
  public static int getAppTargetSdkVersion() {
    return getAppTargetSdkVersion(Utils.getApp().getPackageName());
  }
  
  public static int getAppTargetSdkVersion(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    int i = -1;
    if (bool)
      return -1; 
    try {
      PackageInfo packageInfo = Utils.getApp().getPackageManager().getPackageInfo(paramString, 0);
      if (packageInfo == null)
        return -1; 
      ApplicationInfo applicationInfo = packageInfo.applicationInfo;
      if (applicationInfo != null)
        i = applicationInfo.targetSdkVersion; 
      return i;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return -1;
    } 
  }
  
  public static int getAppUid() {
    return getAppUid(Utils.getApp().getPackageName());
  }
  
  public static int getAppUid(String paramString) {
    try {
      return (Utils.getApp().getPackageManager().getApplicationInfo(paramString, 0)).uid;
    } catch (Exception exception) {
      exception.printStackTrace();
      return -1;
    } 
  }
  
  public static int getAppVersionCode() {
    return getAppVersionCode(Utils.getApp().getPackageName());
  }
  
  public static int getAppVersionCode(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    int i = -1;
    if (bool)
      return -1; 
    try {
      PackageInfo packageInfo = Utils.getApp().getPackageManager().getPackageInfo(paramString, 0);
      if (packageInfo != null)
        i = packageInfo.versionCode; 
      return i;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return -1;
    } 
  }
  
  public static String getAppVersionName() {
    return getAppVersionName(Utils.getApp().getPackageName());
  }
  
  public static String getAppVersionName(String paramString) {
    boolean bool = UtilsBridge.isSpace(paramString);
    String str = "";
    if (bool)
      return ""; 
    try {
      String str1;
      PackageInfo packageInfo = Utils.getApp().getPackageManager().getPackageInfo(paramString, 0);
      if (packageInfo == null) {
        str1 = str;
      } else {
        str1 = ((PackageInfo)str1).versionName;
      } 
      return str1;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return "";
    } 
  }
  
  public static List<AppInfo> getAppsInfo() {
    ArrayList<AppInfo> arrayList = new ArrayList();
    PackageManager packageManager = Utils.getApp().getPackageManager();
    if (packageManager == null)
      return arrayList; 
    Iterator<PackageInfo> iterator = packageManager.getInstalledPackages(0).iterator();
    while (iterator.hasNext()) {
      AppInfo appInfo = getBean(packageManager, iterator.next());
      if (appInfo == null)
        continue; 
      arrayList.add(appInfo);
    } 
    return arrayList;
  }
  
  private static AppInfo getBean(PackageManager paramPackageManager, PackageInfo paramPackageInfo) {
    boolean bool;
    if (paramPackageInfo == null)
      return null; 
    String str4 = paramPackageInfo.versionName;
    int i = paramPackageInfo.versionCode;
    String str3 = paramPackageInfo.packageName;
    ApplicationInfo applicationInfo = paramPackageInfo.applicationInfo;
    if (applicationInfo == null)
      return new AppInfo(str3, "", null, "", str4, i, -1, -1, false); 
    String str2 = applicationInfo.loadLabel(paramPackageManager).toString();
    Drawable drawable = applicationInfo.loadIcon(paramPackageManager);
    String str1 = applicationInfo.sourceDir;
    int k = applicationInfo.minSdkVersion;
    int j = applicationInfo.targetSdkVersion;
    if ((applicationInfo.flags & 0x1) != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return new AppInfo(str3, str2, drawable, str1, str4, i, k, j, bool);
  }
  
  public static void installApp(Uri paramUri) {
    Intent intent = UtilsBridge.getInstallAppIntent(paramUri);
    if (intent == null)
      return; 
    Utils.getApp().startActivity(intent);
  }
  
  public static void installApp(File paramFile) {
    Intent intent = UtilsBridge.getInstallAppIntent(paramFile);
    if (intent == null)
      return; 
    Utils.getApp().startActivity(intent);
  }
  
  public static void installApp(String paramString) {
    installApp(UtilsBridge.getFileByPath(paramString));
  }
  
  public static boolean isAppDebug() {
    return isAppDebug(Utils.getApp().getPackageName());
  }
  
  public static boolean isAppDebug(String paramString) {
    boolean bool1 = UtilsBridge.isSpace(paramString);
    boolean bool = false;
    if (bool1)
      return false; 
    try {
      int i = (Utils.getApp().getPackageManager().getApplicationInfo(paramString, 0)).flags;
      if ((i & 0x2) != 0)
        bool = true; 
      return bool;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return false;
    } 
  }
  
  public static boolean isAppForeground() {
    return UtilsBridge.isAppForeground();
  }
  
  public static boolean isAppForeground(String paramString) {
    boolean bool;
    if (!UtilsBridge.isSpace(paramString) && paramString.equals(UtilsBridge.getForegroundProcessName())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isAppInstalled(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return false; 
    PackageManager packageManager = Utils.getApp().getPackageManager();
    try {
      return (packageManager.getApplicationInfo(paramString, 0)).enabled;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      return false;
    } 
  }
  
  public static boolean isAppRoot() {
    boolean bool = true;
    if ((UtilsBridge.execCmd("echo root", true)).result != 0)
      bool = false; 
    return bool;
  }
  
  public static boolean isAppRunning(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return false; 
    ActivityManager activityManager = (ActivityManager)Utils.getApp().getSystemService("activity");
    if (activityManager != null) {
      List list2 = activityManager.getRunningTasks(2147483647);
      if (list2 != null && list2.size() > 0)
        for (ActivityManager.RunningTaskInfo runningTaskInfo : list2) {
          if (runningTaskInfo.baseActivity != null && paramString.equals(runningTaskInfo.baseActivity.getPackageName()))
            return true; 
        }  
      List list1 = activityManager.getRunningServices(2147483647);
      if (list1 != null && list1.size() > 0) {
        Iterator iterator = list1.iterator();
        while (iterator.hasNext()) {
          if (paramString.equals(((ActivityManager.RunningServiceInfo)iterator.next()).service.getPackageName()))
            return true; 
        } 
      } 
    } 
    return false;
  }
  
  public static boolean isAppSystem() {
    return isAppSystem(Utils.getApp().getPackageName());
  }
  
  public static boolean isAppSystem(String paramString) {
    boolean bool1 = UtilsBridge.isSpace(paramString);
    boolean bool = false;
    if (bool1)
      return false; 
    try {
      int i = (Utils.getApp().getPackageManager().getApplicationInfo(paramString, 0)).flags;
      if ((i & 0x1) != 0)
        bool = true; 
      return bool;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return false;
    } 
  }
  
  public static boolean isAppUpgraded() {
    boolean bool = false;
    try {
      long l2 = (Utils.getApp().getPackageManager().getPackageInfo(getAppPackageName(), 0)).firstInstallTime;
      long l1 = (Utils.getApp().getPackageManager().getPackageInfo(getAppPackageName(), 0)).lastUpdateTime;
      if (l2 != l1)
        bool = true; 
    } catch (Exception exception) {}
    return bool;
  }
  
  public static boolean isFirstTimeInstall() {
    boolean bool = false;
    try {
      long l1 = (Utils.getApp().getPackageManager().getPackageInfo(getAppPackageName(), 0)).firstInstallTime;
      long l2 = (Utils.getApp().getPackageManager().getPackageInfo(getAppPackageName(), 0)).lastUpdateTime;
      if (l1 == l2)
        bool = true; 
    } catch (Exception exception) {}
    return bool;
  }
  
  public static boolean isFirstTimeInstalled() {
    boolean bool = true;
    try {
      PackageInfo packageInfo = Utils.getApp().getPackageManager().getPackageInfo(Utils.getApp().getPackageName(), 0);
      long l2 = packageInfo.firstInstallTime;
      long l1 = packageInfo.lastUpdateTime;
      if (l2 != l1)
        bool = false; 
      return bool;
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return true;
    } 
  }
  
  public static void launchApp(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return; 
    Intent intent = UtilsBridge.getLaunchAppIntent(paramString);
    if (intent == null) {
      Log.e("AppUtils", "Didn't exist launcher activity.");
      return;
    } 
    Utils.getApp().startActivity(intent);
  }
  
  public static void launchAppDetailsSettings() {
    launchAppDetailsSettings(Utils.getApp().getPackageName());
  }
  
  public static void launchAppDetailsSettings(Activity paramActivity, int paramInt) {
    launchAppDetailsSettings(paramActivity, paramInt, Utils.getApp().getPackageName());
  }
  
  public static void launchAppDetailsSettings(Activity paramActivity, int paramInt, String paramString) {
    if (paramActivity != null && !UtilsBridge.isSpace(paramString)) {
      Intent intent = UtilsBridge.getLaunchAppDetailsSettingsIntent(paramString, false);
      if (!UtilsBridge.isIntentAvailable(intent))
        return; 
      paramActivity.startActivityForResult(intent, paramInt);
    } 
  }
  
  public static void launchAppDetailsSettings(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return; 
    Intent intent = UtilsBridge.getLaunchAppDetailsSettingsIntent(paramString, true);
    if (!UtilsBridge.isIntentAvailable(intent))
      return; 
    Utils.getApp().startActivity(intent);
  }
  
  public static void registerAppStatusChangedListener(Utils.OnAppStatusChangedListener paramOnAppStatusChangedListener) {
    UtilsBridge.addOnAppStatusChangedListener(paramOnAppStatusChangedListener);
  }
  
  public static void relaunchApp() {
    relaunchApp(false);
  }
  
  public static void relaunchApp(boolean paramBoolean) {
    Intent intent = UtilsBridge.getLaunchAppIntent(Utils.getApp().getPackageName());
    if (intent == null) {
      Log.e("AppUtils", "Didn't exist launcher activity.");
      return;
    } 
    intent.addFlags(335577088);
    Utils.getApp().startActivity(intent);
    if (!paramBoolean)
      return; 
    Process.killProcess(Process.myPid());
    System.exit(0);
  }
  
  public static void uninstallApp(String paramString) {
    if (UtilsBridge.isSpace(paramString))
      return; 
    Utils.getApp().startActivity(UtilsBridge.getUninstallAppIntent(paramString));
  }
  
  public static void unregisterAppStatusChangedListener(Utils.OnAppStatusChangedListener paramOnAppStatusChangedListener) {
    UtilsBridge.removeOnAppStatusChangedListener(paramOnAppStatusChangedListener);
  }
  
  public static class AppInfo {
    private Drawable icon;
    
    private boolean isSystem;
    
    private int minSdkVersion;
    
    private String name;
    
    private String packageName;
    
    private String packagePath;
    
    private int targetSdkVersion;
    
    private int versionCode;
    
    private String versionName;
    
    public AppInfo(String param1String1, String param1String2, Drawable param1Drawable, String param1String3, String param1String4, int param1Int1, int param1Int2, int param1Int3, boolean param1Boolean) {
      setName(param1String2);
      setIcon(param1Drawable);
      setPackageName(param1String1);
      setPackagePath(param1String3);
      setVersionName(param1String4);
      setVersionCode(param1Int1);
      setMinSdkVersion(param1Int2);
      setTargetSdkVersion(param1Int3);
      setSystem(param1Boolean);
    }
    
    public Drawable getIcon() {
      return this.icon;
    }
    
    public int getMinSdkVersion() {
      return this.minSdkVersion;
    }
    
    public String getName() {
      return this.name;
    }
    
    public String getPackageName() {
      return this.packageName;
    }
    
    public String getPackagePath() {
      return this.packagePath;
    }
    
    public int getTargetSdkVersion() {
      return this.targetSdkVersion;
    }
    
    public int getVersionCode() {
      return this.versionCode;
    }
    
    public String getVersionName() {
      return this.versionName;
    }
    
    public boolean isSystem() {
      return this.isSystem;
    }
    
    public void setIcon(Drawable param1Drawable) {
      this.icon = param1Drawable;
    }
    
    public void setMinSdkVersion(int param1Int) {
      this.minSdkVersion = param1Int;
    }
    
    public void setName(String param1String) {
      this.name = param1String;
    }
    
    public void setPackageName(String param1String) {
      this.packageName = param1String;
    }
    
    public void setPackagePath(String param1String) {
      this.packagePath = param1String;
    }
    
    public void setSystem(boolean param1Boolean) {
      this.isSystem = param1Boolean;
    }
    
    public void setTargetSdkVersion(int param1Int) {
      this.targetSdkVersion = param1Int;
    }
    
    public void setVersionCode(int param1Int) {
      this.versionCode = param1Int;
    }
    
    public void setVersionName(String param1String) {
      this.versionName = param1String;
    }
    
    public String toString() {
      return "{\n    pkg name: " + getPackageName() + "\n    app icon: " + getIcon() + "\n    app name: " + getName() + "\n    app path: " + getPackagePath() + "\n    app v name: " + getVersionName() + "\n    app v code: " + getVersionCode() + "\n    app v min: " + getMinSdkVersion() + "\n    app v target: " + getTargetSdkVersion() + "\n    is system: " + isSystem() + "\n}";
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\AppUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */