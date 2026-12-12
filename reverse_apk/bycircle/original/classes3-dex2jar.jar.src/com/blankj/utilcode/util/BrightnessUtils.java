package com.blankj.utilcode.util;

import android.content.ContentResolver;
import android.provider.Settings;
import android.view.Window;
import android.view.WindowManager;

public final class BrightnessUtils {
  private BrightnessUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static int getBrightness() {
    try {
      return Settings.System.getInt(Utils.getApp().getContentResolver(), "screen_brightness");
    } catch (android.provider.Settings.SettingNotFoundException settingNotFoundException) {
      settingNotFoundException.printStackTrace();
      return 0;
    } 
  }
  
  public static int getWindowBrightness(Window paramWindow) {
    float f = (paramWindow.getAttributes()).screenBrightness;
    return (f < 0.0F) ? getBrightness() : (int)(f * 255.0F);
  }
  
  public static boolean isAutoBrightnessEnabled() {
    boolean bool = false;
    try {
      int i = Settings.System.getInt(Utils.getApp().getContentResolver(), "screen_brightness_mode");
      if (i == 1)
        bool = true; 
      return bool;
    } catch (android.provider.Settings.SettingNotFoundException settingNotFoundException) {
      settingNotFoundException.printStackTrace();
      return false;
    } 
  }
  
  public static boolean setAutoBrightnessEnabled(boolean paramBoolean) {
    return Settings.System.putInt(Utils.getApp().getContentResolver(), "screen_brightness_mode", paramBoolean);
  }
  
  public static boolean setBrightness(int paramInt) {
    ContentResolver contentResolver = Utils.getApp().getContentResolver();
    boolean bool = Settings.System.putInt(contentResolver, "screen_brightness", paramInt);
    contentResolver.notifyChange(Settings.System.getUriFor("screen_brightness"), null);
    return bool;
  }
  
  public static void setWindowBrightness(Window paramWindow, int paramInt) {
    WindowManager.LayoutParams layoutParams = paramWindow.getAttributes();
    layoutParams.screenBrightness = paramInt / 255.0F;
    paramWindow.setAttributes(layoutParams);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\BrightnessUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */