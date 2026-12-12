package com.blankj.utilcode.util;

import android.app.Activity;
import android.app.Application;
import android.app.Notification;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Parcelable;
import android.text.TextUtils;
import android.view.View;
import androidx.core.app.NotificationCompat;
import com.google.gson.Gson;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.io.Serializable;
import java.lang.reflect.Type;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

class UtilsBridge {
  static void addActivityLifecycleCallbacks(Activity paramActivity, Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsActivityLifecycleImpl.INSTANCE.addActivityLifecycleCallbacks(paramActivity, paramActivityLifecycleCallbacks);
  }
  
  static void addActivityLifecycleCallbacks(Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsActivityLifecycleImpl.INSTANCE.addActivityLifecycleCallbacks(paramActivityLifecycleCallbacks);
  }
  
  static void addOnAppStatusChangedListener(Utils.OnAppStatusChangedListener paramOnAppStatusChangedListener) {
    UtilsActivityLifecycleImpl.INSTANCE.addOnAppStatusChangedListener(paramOnAppStatusChangedListener);
  }
  
  static byte[] base64Decode(byte[] paramArrayOfbyte) {
    return EncodeUtils.base64Decode(paramArrayOfbyte);
  }
  
  static byte[] base64Encode(byte[] paramArrayOfbyte) {
    return EncodeUtils.base64Encode(paramArrayOfbyte);
  }
  
  static byte[] bitmap2Bytes(Bitmap paramBitmap) {
    return ImageUtils.bitmap2Bytes(paramBitmap);
  }
  
  static byte[] bitmap2Bytes(Bitmap paramBitmap, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return ImageUtils.bitmap2Bytes(paramBitmap, paramCompressFormat, paramInt);
  }
  
  static Drawable bitmap2Drawable(Bitmap paramBitmap) {
    return ImageUtils.bitmap2Drawable(paramBitmap);
  }
  
  static String byte2FitMemorySize(long paramLong) {
    return ConvertUtils.byte2FitMemorySize(paramLong);
  }
  
  static Bitmap bytes2Bitmap(byte[] paramArrayOfbyte) {
    return ImageUtils.bytes2Bitmap(paramArrayOfbyte);
  }
  
  static Drawable bytes2Drawable(byte[] paramArrayOfbyte) {
    return ImageUtils.bytes2Drawable(paramArrayOfbyte);
  }
  
  static String bytes2HexString(byte[] paramArrayOfbyte) {
    return ConvertUtils.bytes2HexString(paramArrayOfbyte);
  }
  
  static JSONArray bytes2JSONArray(byte[] paramArrayOfbyte) {
    return ConvertUtils.bytes2JSONArray(paramArrayOfbyte);
  }
  
  static JSONObject bytes2JSONObject(byte[] paramArrayOfbyte) {
    return ConvertUtils.bytes2JSONObject(paramArrayOfbyte);
  }
  
  static Object bytes2Object(byte[] paramArrayOfbyte) {
    return ConvertUtils.bytes2Object(paramArrayOfbyte);
  }
  
  static <T> T bytes2Parcelable(byte[] paramArrayOfbyte, Parcelable.Creator<T> paramCreator) {
    return ConvertUtils.bytes2Parcelable(paramArrayOfbyte, paramCreator);
  }
  
  static String bytes2String(byte[] paramArrayOfbyte) {
    return ConvertUtils.bytes2String(paramArrayOfbyte);
  }
  
  static boolean createFileByDeleteOldFile(File paramFile) {
    return FileUtils.createFileByDeleteOldFile(paramFile);
  }
  
  static boolean createOrExistsDir(File paramFile) {
    return FileUtils.createOrExistsDir(paramFile);
  }
  
  static boolean createOrExistsFile(File paramFile) {
    return FileUtils.createOrExistsFile(paramFile);
  }
  
  static boolean deleteAllInDir(File paramFile) {
    return FileUtils.deleteAllInDir(paramFile);
  }
  
  static <T> Utils.Task<T> doAsync(Utils.Task<T> paramTask) {
    ThreadUtils.getCachedPool().execute(paramTask);
    return paramTask;
  }
  
  static int dp2px(float paramFloat) {
    return SizeUtils.dp2px(paramFloat);
  }
  
  static Bitmap drawable2Bitmap(Drawable paramDrawable) {
    return ImageUtils.drawable2Bitmap(paramDrawable);
  }
  
  static byte[] drawable2Bytes(Drawable paramDrawable) {
    return ImageUtils.drawable2Bytes(paramDrawable);
  }
  
  static byte[] drawable2Bytes(Drawable paramDrawable, Bitmap.CompressFormat paramCompressFormat, int paramInt) {
    return ImageUtils.drawable2Bytes(paramDrawable, paramCompressFormat, paramInt);
  }
  
  static boolean equals(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    return StringUtils.equals(paramCharSequence1, paramCharSequence2);
  }
  
  static ShellUtils.CommandResult execCmd(String paramString, boolean paramBoolean) {
    return ShellUtils.execCmd(paramString, paramBoolean);
  }
  
  static Uri file2Uri(File paramFile) {
    return UriUtils.file2Uri(paramFile);
  }
  
  static void finishAllActivities() {
    ActivityUtils.finishAllActivities();
  }
  
  static void fixSoftInputLeaks(Activity paramActivity) {
    KeyboardUtils.fixSoftInputLeaks(paramActivity);
  }
  
  static String format(String paramString, Object... paramVarArgs) {
    return StringUtils.format(paramString, paramVarArgs);
  }
  
  static String formatJson(String paramString) {
    return JsonUtils.formatJson(paramString);
  }
  
  static <T> T fromJson(String paramString, Type paramType) {
    return GsonUtils.fromJson(paramString, paramType);
  }
  
  static Activity getActivityByContext(Context paramContext) {
    return ActivityUtils.getActivityByContext(paramContext);
  }
  
  static List<Activity> getActivityList() {
    return UtilsActivityLifecycleImpl.INSTANCE.getActivityList();
  }
  
  static int getAppScreenWidth() {
    return ScreenUtils.getAppScreenWidth();
  }
  
  static Application getApplicationByReflect() {
    return UtilsActivityLifecycleImpl.INSTANCE.getApplicationByReflect();
  }
  
  static Intent getCallIntent(String paramString) {
    return IntentUtils.getCallIntent(paramString);
  }
  
  static String getCurrentProcessName() {
    return ProcessUtils.getCurrentProcessName();
  }
  
  static Intent getDialIntent(String paramString) {
    return IntentUtils.getDialIntent(paramString);
  }
  
  static File getFileByPath(String paramString) {
    return FileUtils.getFileByPath(paramString);
  }
  
  static String getForegroundProcessName() {
    return ProcessUtils.getForegroundProcessName();
  }
  
  static long getFsAvailableSize(String paramString) {
    return FileUtils.getFsAvailableSize(paramString);
  }
  
  static long getFsTotalSize(String paramString) {
    return FileUtils.getFsTotalSize(paramString);
  }
  
  static String getFullStackTrace(Throwable paramThrowable) {
    return ThrowableUtils.getFullStackTrace(paramThrowable);
  }
  
  static Gson getGson4LogUtils() {
    return GsonUtils.getGson4LogUtils();
  }
  
  static Intent getInstallAppIntent(Uri paramUri) {
    return IntentUtils.getInstallAppIntent(paramUri);
  }
  
  static Intent getInstallAppIntent(File paramFile) {
    return IntentUtils.getInstallAppIntent(paramFile);
  }
  
  static Intent getLaunchAppDetailsSettingsIntent(String paramString, boolean paramBoolean) {
    return IntentUtils.getLaunchAppDetailsSettingsIntent(paramString, paramBoolean);
  }
  
  static Intent getLaunchAppIntent(String paramString) {
    return IntentUtils.getLaunchAppIntent(paramString);
  }
  
  static String getLauncherActivity(String paramString) {
    return ActivityUtils.getLauncherActivity(paramString);
  }
  
  static int getNavBarHeight() {
    return BarUtils.getNavBarHeight();
  }
  
  static Notification getNotification(NotificationUtils.ChannelConfig paramChannelConfig, Utils.Consumer<NotificationCompat.Builder> paramConsumer) {
    return NotificationUtils.getNotification(paramChannelConfig, paramConsumer);
  }
  
  static Intent getSendSmsIntent(String paramString1, String paramString2) {
    return IntentUtils.getSendSmsIntent(paramString1, paramString2);
  }
  
  static SPUtils getSpUtils4Utils() {
    return SPUtils.getInstance("Utils");
  }
  
  static int getStatusBarHeight() {
    return BarUtils.getStatusBarHeight();
  }
  
  static String getString(int paramInt) {
    return StringUtils.getString(paramInt);
  }
  
  static String getString(int paramInt, Object... paramVarArgs) {
    return StringUtils.getString(paramInt, paramVarArgs);
  }
  
  static Activity getTopActivity() {
    return UtilsActivityLifecycleImpl.INSTANCE.getTopActivity();
  }
  
  static Intent getUninstallAppIntent(String paramString) {
    return IntentUtils.getUninstallAppIntent(paramString);
  }
  
  static byte[] hashTemplate(byte[] paramArrayOfbyte, String paramString) {
    return EncryptUtils.hashTemplate(paramArrayOfbyte, paramString);
  }
  
  static byte[] hexString2Bytes(String paramString) {
    return ConvertUtils.hexString2Bytes(paramString);
  }
  
  static void init(Application paramApplication) {
    UtilsActivityLifecycleImpl.INSTANCE.init(paramApplication);
  }
  
  static ByteArrayOutputStream input2OutputStream(InputStream paramInputStream) {
    return ConvertUtils.input2OutputStream(paramInputStream);
  }
  
  static byte[] inputStream2Bytes(InputStream paramInputStream) {
    return ConvertUtils.inputStream2Bytes(paramInputStream);
  }
  
  static List<String> inputStream2Lines(InputStream paramInputStream, String paramString) {
    return ConvertUtils.inputStream2Lines(paramInputStream, paramString);
  }
  
  static boolean isActivityAlive(Activity paramActivity) {
    return ActivityUtils.isActivityAlive(paramActivity);
  }
  
  static boolean isAppDebug() {
    return AppUtils.isAppDebug();
  }
  
  static boolean isAppForeground() {
    return UtilsActivityLifecycleImpl.INSTANCE.isAppForeground();
  }
  
  static boolean isAppInstalled(String paramString) {
    return AppUtils.isAppInstalled(paramString);
  }
  
  static boolean isAppRunning(String paramString) {
    return AppUtils.isAppRunning(paramString);
  }
  
  static boolean isFileExists(File paramFile) {
    return FileUtils.isFileExists(paramFile);
  }
  
  static boolean isGranted(String... paramVarArgs) {
    return PermissionUtils.isGranted(paramVarArgs);
  }
  
  static boolean isGrantedDrawOverlays() {
    return PermissionUtils.isGrantedDrawOverlays();
  }
  
  static boolean isIntentAvailable(Intent paramIntent) {
    return IntentUtils.isIntentAvailable(paramIntent);
  }
  
  static boolean isLayoutRtl() {
    return ViewUtils.isLayoutRtl();
  }
  
  static boolean isMainProcess() {
    return ProcessUtils.isMainProcess();
  }
  
  static boolean isSDCardEnableByEnvironment() {
    return SDCardUtils.isSDCardEnableByEnvironment();
  }
  
  static boolean isSamsung() {
    return RomUtils.isSamsung();
  }
  
  static boolean isServiceRunning(String paramString) {
    return ServiceUtils.isServiceRunning(paramString);
  }
  
  static boolean isSpace(String paramString) {
    return StringUtils.isSpace(paramString);
  }
  
  static boolean isValid(View paramView, long paramLong) {
    return DebouncingUtils.isValid(paramView, paramLong);
  }
  
  static byte[] jsonArray2Bytes(JSONArray paramJSONArray) {
    return ConvertUtils.jsonArray2Bytes(paramJSONArray);
  }
  
  static byte[] jsonObject2Bytes(JSONObject paramJSONObject) {
    return ConvertUtils.jsonObject2Bytes(paramJSONObject);
  }
  
  static View layoutId2View(int paramInt) {
    return ViewUtils.layoutId2View(paramInt);
  }
  
  static String millis2FitTimeSpan(long paramLong, int paramInt) {
    return TimeUtils.millis2FitTimeSpan(paramLong, paramInt);
  }
  
  static void notifySystemToScan(File paramFile) {
    FileUtils.notifySystemToScan(paramFile);
  }
  
  static byte[] parcelable2Bytes(Parcelable paramParcelable) {
    return ConvertUtils.parcelable2Bytes(paramParcelable);
  }
  
  static void preLoad() {
    preLoad(new Runnable[] { AdaptScreenUtils.getPreLoadRunnable() });
  }
  
  private static void preLoad(Runnable... paramVarArgs) {
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      Runnable runnable = paramVarArgs[b];
      ThreadUtils.getCachedPool().execute(runnable);
    } 
  }
  
  static int px2dp(float paramFloat) {
    return SizeUtils.px2dp(paramFloat);
  }
  
  static int px2sp(float paramFloat) {
    return SizeUtils.px2sp(paramFloat);
  }
  
  static byte[] readFile2Bytes(File paramFile) {
    return FileIOUtils.readFile2BytesByChannel(paramFile);
  }
  
  static void relaunchApp() {
    AppUtils.relaunchApp();
  }
  
  static void removeActivityLifecycleCallbacks(Activity paramActivity) {
    UtilsActivityLifecycleImpl.INSTANCE.removeActivityLifecycleCallbacks(paramActivity);
  }
  
  static void removeActivityLifecycleCallbacks(Activity paramActivity, Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsActivityLifecycleImpl.INSTANCE.removeActivityLifecycleCallbacks(paramActivity, paramActivityLifecycleCallbacks);
  }
  
  static void removeActivityLifecycleCallbacks(Utils.ActivityLifecycleCallbacks paramActivityLifecycleCallbacks) {
    UtilsActivityLifecycleImpl.INSTANCE.removeActivityLifecycleCallbacks(paramActivityLifecycleCallbacks);
  }
  
  static void removeOnAppStatusChangedListener(Utils.OnAppStatusChangedListener paramOnAppStatusChangedListener) {
    UtilsActivityLifecycleImpl.INSTANCE.removeOnAppStatusChangedListener(paramOnAppStatusChangedListener);
  }
  
  static void runOnUiThread(Runnable paramRunnable) {
    ThreadUtils.runOnUiThread(paramRunnable);
  }
  
  static void runOnUiThreadDelayed(Runnable paramRunnable, long paramLong) {
    ThreadUtils.runOnUiThreadDelayed(paramRunnable, paramLong);
  }
  
  static byte[] serializable2Bytes(Serializable paramSerializable) {
    return ConvertUtils.serializable2Bytes(paramSerializable);
  }
  
  static int sp2px(float paramFloat) {
    return SizeUtils.sp2px(paramFloat);
  }
  
  static void startHomeActivity() {
    ActivityUtils.startHomeActivity();
  }
  
  static byte[] string2Bytes(String paramString) {
    return ConvertUtils.string2Bytes(paramString);
  }
  
  static String toJson(Object paramObject) {
    return GsonUtils.toJson(paramObject);
  }
  
  static void toastCancel() {
    ToastUtils.cancel();
  }
  
  static void toastShowShort(CharSequence paramCharSequence) {
    ToastUtils.showShort(paramCharSequence);
  }
  
  static void unInit(Application paramApplication) {
    UtilsActivityLifecycleImpl.INSTANCE.unInit(paramApplication);
  }
  
  static File uri2File(Uri paramUri) {
    return UriUtils.uri2File(paramUri);
  }
  
  static Bitmap view2Bitmap(View paramView) {
    return ImageUtils.view2Bitmap(paramView);
  }
  
  static boolean writeFileFromBytes(File paramFile, byte[] paramArrayOfbyte) {
    return FileIOUtils.writeFileFromBytesByChannel(paramFile, paramArrayOfbyte, true);
  }
  
  static boolean writeFileFromIS(String paramString, InputStream paramInputStream) {
    return FileIOUtils.writeFileFromIS(paramString, paramInputStream);
  }
  
  static boolean writeFileFromString(String paramString1, String paramString2, boolean paramBoolean) {
    return FileIOUtils.writeFileFromString(paramString1, paramString2, paramBoolean);
  }
  
  static final class FileHead {
    private LinkedHashMap<String, String> mFirst = new LinkedHashMap<>();
    
    private LinkedHashMap<String, String> mLast = new LinkedHashMap<>();
    
    private String mName;
    
    FileHead(String param1String) {
      this.mName = param1String;
    }
    
    private void append2Host(Map<String, String> param1Map, String param1String1, String param1String2) {
      if (!TextUtils.isEmpty(param1String1) && !TextUtils.isEmpty(param1String2)) {
        int i = 19 - param1String1.length();
        String str = param1String1;
        if (i > 0)
          str = param1String1 + "                   ".substring(0, i); 
        param1Map.put(str, param1String2);
      } 
    }
    
    private void append2Host(Map<String, String> param1Map1, Map<String, String> param1Map2) {
      if (param1Map2 != null && !param1Map2.isEmpty())
        for (Map.Entry<String, String> entry : param1Map2.entrySet())
          append2Host(param1Map1, (String)entry.getKey(), (String)entry.getValue());  
    }
    
    void addFirst(String param1String1, String param1String2) {
      append2Host(this.mFirst, param1String1, param1String2);
    }
    
    void append(String param1String1, String param1String2) {
      append2Host(this.mLast, param1String1, param1String2);
    }
    
    void append(Map<String, String> param1Map) {
      append2Host(this.mLast, param1Map);
    }
    
    public String getAppended() {
      StringBuilder stringBuilder = new StringBuilder();
      for (Map.Entry<String, String> entry : this.mLast.entrySet())
        stringBuilder.append((String)entry.getKey()).append(": ").append((String)entry.getValue()).append("\n"); 
      return stringBuilder.toString();
    }
    
    public String toString() {
      StringBuilder stringBuilder = new StringBuilder();
      String str = "************* " + this.mName + " Head ****************\n";
      stringBuilder.append(str);
      for (Map.Entry<String, String> entry : this.mFirst.entrySet())
        stringBuilder.append((String)entry.getKey()).append(": ").append((String)entry.getValue()).append("\n"); 
      stringBuilder.append("Rom Info           : ").append(RomUtils.getRomInfo()).append("\nDevice Manufacturer: ");
      stringBuilder.append(Build.MANUFACTURER).append("\nDevice Model       : ");
      stringBuilder.append(Build.MODEL).append("\nAndroid Version    : ");
      stringBuilder.append(Build.VERSION.RELEASE).append("\nAndroid SDK        : ");
      stringBuilder.append(Build.VERSION.SDK_INT).append("\nApp VersionName    : ");
      stringBuilder.append(AppUtils.getAppVersionName()).append("\nApp VersionCode    : ");
      stringBuilder.append(AppUtils.getAppVersionCode()).append("\n");
      stringBuilder.append(getAppended());
      return stringBuilder.append(str).append("\n").toString();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\UtilsBridge.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */