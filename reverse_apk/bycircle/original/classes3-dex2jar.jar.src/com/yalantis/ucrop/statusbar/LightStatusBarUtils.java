package com.yalantis.ucrop.statusbar;

import android.app.Activity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

public class LightStatusBarUtils {
  private static void initStatusBarStyle(Activity paramActivity, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramBoolean1 && paramBoolean2) {
      paramActivity.getWindow().getDecorView().setSystemUiVisibility(256);
    } else if (!paramBoolean1 && !paramBoolean2) {
      paramActivity.getWindow().getDecorView().setSystemUiVisibility(1280);
    } else if (!paramBoolean1 && paramBoolean2) {
      paramActivity.getWindow().getDecorView().setSystemUiVisibility(1280);
    } 
  }
  
  private static void setAndroidNativeLightStatusBar(Activity paramActivity, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4) {
    if (paramBoolean3) {
      try {
        Window window = paramActivity.getWindow();
        if (paramBoolean1 && paramBoolean2) {
          if (paramBoolean4) {
            window.getDecorView().setSystemUiVisibility(8448);
          } else {
            window.getDecorView().setSystemUiVisibility(256);
          } 
        } else if (!paramBoolean1 && !paramBoolean2) {
          if (paramBoolean4) {
            window.getDecorView().setSystemUiVisibility(9472);
          } else {
            window.getDecorView().setSystemUiVisibility(1280);
          } 
        } else if (!paramBoolean1 && paramBoolean2) {
          if (paramBoolean4) {
            window.getDecorView().setSystemUiVisibility(9472);
          } else {
            window.getDecorView().setSystemUiVisibility(1280);
          } 
        } else {
          return;
        } 
      } catch (Exception exception) {}
    } else {
      View view = exception.getWindow().getDecorView();
      if (paramBoolean4) {
        view.setSystemUiVisibility(8192);
      } else {
        view.setSystemUiVisibility(0);
      } 
    } 
  }
  
  private static boolean setFlymeLightStatusBar(Activity paramActivity, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4) {
    boolean bool1 = false;
    boolean bool2 = false;
    if (paramActivity != null) {
      initStatusBarStyle(paramActivity, paramBoolean1, paramBoolean2);
      try {
        WindowManager.LayoutParams layoutParams = paramActivity.getWindow().getAttributes();
        Field field1 = WindowManager.LayoutParams.class.getDeclaredField("MEIZU_FLAG_DARK_STATUS_BAR_ICON");
        Field field2 = WindowManager.LayoutParams.class.getDeclaredField("meizuFlags");
        field1.setAccessible(true);
        field2.setAccessible(true);
        int j = field1.getInt(null);
        int i = field2.getInt(layoutParams);
        if (paramBoolean4) {
          i = j | i;
        } else {
          i = (j ^ 0xFFFFFFFF) & i;
        } 
        field2.setInt(layoutParams, i);
        paramActivity.getWindow().setAttributes(layoutParams);
        try {
          if (RomUtils.getFlymeVersion() >= 7)
            setAndroidNativeLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4); 
          bool1 = true;
        } catch (Exception exception) {
          bool1 = true;
          setAndroidNativeLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4);
        } 
        return bool1;
      } catch (Exception exception) {
        bool1 = bool2;
      } 
    } else {
      return bool1;
    } 
    setAndroidNativeLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4);
  }
  
  public static void setLightStatusBar(Activity paramActivity, boolean paramBoolean) {
    setLightStatusBar(paramActivity, false, false, false, paramBoolean);
  }
  
  public static void setLightStatusBar(Activity paramActivity, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4) {
    int i = RomUtils.getLightStatausBarAvailableRomType();
    if (i != 1) {
      if (i != 2) {
        if (i == 3)
          setAndroidNativeLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4); 
      } else {
        setFlymeLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4);
      } 
    } else if (RomUtils.getMIUIVersionCode() >= 7) {
      setAndroidNativeLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4);
    } else {
      setMIUILightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4);
    } 
  }
  
  public static void setLightStatusBarAboveAPI23(Activity paramActivity, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4) {
    setLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4);
  }
  
  private static boolean setMIUILightStatusBar(Activity paramActivity, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4) {
    initStatusBarStyle(paramActivity, paramBoolean1, paramBoolean2);
    Class<?> clazz = paramActivity.getWindow().getClass();
    try {
      boolean bool;
      Class<?> clazz1 = Class.forName("android.view.MiuiWindowManager$LayoutParams");
      int i = clazz1.getField("EXTRA_FLAG_STATUS_BAR_DARK_MODE").getInt(clazz1);
      Method method = clazz.getMethod("setExtraFlags", new Class[] { int.class, int.class });
      Window window = paramActivity.getWindow();
      if (paramBoolean4) {
        bool = i;
      } else {
        bool = false;
      } 
      method.invoke(window, new Object[] { Integer.valueOf(bool), Integer.valueOf(i) });
      return true;
    } catch (Exception exception) {
      setAndroidNativeLightStatusBar(paramActivity, paramBoolean1, paramBoolean2, paramBoolean3, paramBoolean4);
      return false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\statusbar\LightStatusBarUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */