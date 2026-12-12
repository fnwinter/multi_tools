package com.blankj.utilcode.util;

import android.app.Activity;
import android.app.KeyguardManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.provider.Settings;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;

public final class ScreenUtils {
  private ScreenUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static int getAppScreenHeight() {
    WindowManager windowManager = (WindowManager)Utils.getApp().getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getSize(point);
    return point.y;
  }
  
  public static int getAppScreenWidth() {
    WindowManager windowManager = (WindowManager)Utils.getApp().getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getSize(point);
    return point.x;
  }
  
  public static float getScreenDensity() {
    return (Resources.getSystem().getDisplayMetrics()).density;
  }
  
  public static int getScreenDensityDpi() {
    return (Resources.getSystem().getDisplayMetrics()).densityDpi;
  }
  
  public static int getScreenHeight() {
    WindowManager windowManager = (WindowManager)Utils.getApp().getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getRealSize(point);
    return point.y;
  }
  
  public static int getScreenRotation(Activity paramActivity) {
    int i = paramActivity.getWindowManager().getDefaultDisplay().getRotation();
    return (i != 1) ? ((i != 2) ? ((i != 3) ? 0 : 270) : 180) : 90;
  }
  
  public static int getScreenWidth() {
    WindowManager windowManager = (WindowManager)Utils.getApp().getSystemService("window");
    if (windowManager == null)
      return -1; 
    Point point = new Point();
    windowManager.getDefaultDisplay().getRealSize(point);
    return point.x;
  }
  
  public static float getScreenXDpi() {
    return (Resources.getSystem().getDisplayMetrics()).xdpi;
  }
  
  public static float getScreenYDpi() {
    return (Resources.getSystem().getDisplayMetrics()).ydpi;
  }
  
  public static int getSleepDuration() {
    try {
      return Settings.System.getInt(Utils.getApp().getContentResolver(), "screen_off_timeout");
    } catch (android.provider.Settings.SettingNotFoundException settingNotFoundException) {
      settingNotFoundException.printStackTrace();
      return -123;
    } 
  }
  
  public static boolean isFullScreen(Activity paramActivity) {
    boolean bool;
    if (((paramActivity.getWindow().getAttributes()).flags & 0x400) == 1024) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isLandscape() {
    boolean bool;
    if ((Utils.getApp().getResources().getConfiguration()).orientation == 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isPortrait() {
    int i = (Utils.getApp().getResources().getConfiguration()).orientation;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    return bool;
  }
  
  public static boolean isScreenLock() {
    KeyguardManager keyguardManager = (KeyguardManager)Utils.getApp().getSystemService("keyguard");
    return (keyguardManager == null) ? false : keyguardManager.inKeyguardRestrictedInputMode();
  }
  
  public static Bitmap screenShot(Activity paramActivity) {
    return screenShot(paramActivity, false);
  }
  
  public static Bitmap screenShot(Activity paramActivity, boolean paramBoolean) {
    Bitmap bitmap = UtilsBridge.view2Bitmap(paramActivity.getWindow().getDecorView());
    DisplayMetrics displayMetrics = new DisplayMetrics();
    paramActivity.getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
    if (paramBoolean) {
      int i = UtilsBridge.getStatusBarHeight();
      return Bitmap.createBitmap(bitmap, 0, i, displayMetrics.widthPixels, displayMetrics.heightPixels - i);
    } 
    return Bitmap.createBitmap(bitmap, 0, 0, displayMetrics.widthPixels, displayMetrics.heightPixels);
  }
  
  public static void setFullScreen(Activity paramActivity) {
    paramActivity.getWindow().addFlags(1024);
  }
  
  public static void setLandscape(Activity paramActivity) {
    paramActivity.setRequestedOrientation(0);
  }
  
  public static void setNonFullScreen(Activity paramActivity) {
    paramActivity.getWindow().clearFlags(1024);
  }
  
  public static void setPortrait(Activity paramActivity) {
    paramActivity.setRequestedOrientation(1);
  }
  
  public static void setSleepDuration(int paramInt) {
    Settings.System.putInt(Utils.getApp().getContentResolver(), "screen_off_timeout", paramInt);
  }
  
  public static void toggleFullScreen(Activity paramActivity) {
    boolean bool = isFullScreen(paramActivity);
    Window window = paramActivity.getWindow();
    if (bool) {
      window.clearFlags(1024);
    } else {
      window.addFlags(1024);
    } 
  }
  
  public int calculateDistanceByX(View paramView) {
    int[] arrayOfInt = new int[2];
    paramView.getLocationOnScreen(arrayOfInt);
    return getScreenWidth() - arrayOfInt[0];
  }
  
  public int calculateDistanceByY(View paramView) {
    int[] arrayOfInt = new int[2];
    paramView.getLocationOnScreen(arrayOfInt);
    return getScreenHeight() - arrayOfInt[1];
  }
  
  public int getViewX(View paramView) {
    int[] arrayOfInt = new int[2];
    paramView.getLocationOnScreen(arrayOfInt);
    return arrayOfInt[0];
  }
  
  public int getViewY(View paramView) {
    int[] arrayOfInt = new int[2];
    paramView.getLocationOnScreen(arrayOfInt);
    return arrayOfInt[1];
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ScreenUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */