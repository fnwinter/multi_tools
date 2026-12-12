package com.luck.picture.lib.utils;

import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import android.os.Build;
import android.provider.Settings;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.luck.picture.lib.immersive.RomUtils;

public class DensityUtil {
  public static int dip2px(Context paramContext, float paramFloat) {
    return (int)(paramFloat * (paramContext.getApplicationContext().getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  private static int getInternalDimensionSize(Context paramContext, String paramString) {
    try {
      int i = Resources.getSystem().getIdentifier(paramString, "dimen", "android");
      if (i > 0) {
        int j = paramContext.getResources().getDimensionPixelSize(i);
        i = Resources.getSystem().getDimensionPixelSize(i);
        if (i >= j)
          return i; 
        float f2 = (paramContext.getResources().getDisplayMetrics()).density;
        float f1 = (Resources.getSystem().getDisplayMetrics()).density;
        f1 = j * f1 / f2;
        if (f1 >= 0.0F) {
          f1 += 0.5F;
        } else {
          f1 -= 0.5F;
        } 
        return (int)f1;
      } 
    } catch (android.content.res.Resources.NotFoundException notFoundException) {}
    return 0;
  }
  
  public static int getNavigationBarHeight(Context paramContext) {
    int i = (paramContext.getResources().getConfiguration()).orientation;
    boolean bool = true;
    if (i != 1)
      bool = false; 
    if (isNavBarVisible(paramContext)) {
      String str;
      if (bool) {
        str = "navigation_bar_height";
      } else {
        str = "navigation_bar_height_landscape";
      } 
      return getInternalDimensionSize(paramContext, str);
    } 
    return 0;
  }
  
  public static int getNavigationBarWidth(Context paramContext) {
    return isNavBarVisible(paramContext) ? getInternalDimensionSize(paramContext, "navigation_bar_width") : 0;
  }
  
  public static int getRealScreenHeight(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getApplicationContext().getSystemService("window");
    Point point = new Point();
    windowManager.getDefaultDisplay().getRealSize(point);
    return point.y;
  }
  
  public static int getRealScreenWidth(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getApplicationContext().getSystemService("window");
    Point point = new Point();
    windowManager.getDefaultDisplay().getRealSize(point);
    return point.x;
  }
  
  private static String getResNameById(Context paramContext, int paramInt) {
    try {
      return paramContext.getResources().getResourceEntryName(paramInt);
    } catch (Exception exception) {
      return "";
    } 
  }
  
  public static int getScreenHeight(Context paramContext) {
    return getRealScreenHeight(paramContext) - getStatusNavigationBarHeight(paramContext);
  }
  
  private static float getSmallestWidthDp(Activity paramActivity) {
    DisplayMetrics displayMetrics = new DisplayMetrics();
    paramActivity.getWindowManager().getDefaultDisplay().getRealMetrics(displayMetrics);
    return Math.min(displayMetrics.widthPixels / displayMetrics.density, displayMetrics.heightPixels / displayMetrics.density);
  }
  
  public static int getStatusBarHeight() {
    Resources resources = Resources.getSystem();
    return resources.getDimensionPixelSize(resources.getIdentifier("status_bar_height", "dimen", "android"));
  }
  
  public static int getStatusBarHeight(Context paramContext) {
    Resources resources = Resources.getSystem();
    int i = resources.getIdentifier("status_bar_height", "dimen", "android");
    if (i > 0) {
      try {
        int k = paramContext.getResources().getDimensionPixelSize(i);
        i = resources.getDimensionPixelSize(i);
        if (i < k) {
          float f2 = (paramContext.getResources().getDisplayMetrics()).density;
          float f1 = (resources.getDisplayMetrics()).density;
          f1 = k * f1 / f2;
          if (f1 >= 0.0F) {
            f1 += 0.5F;
          } else {
            f1 -= 0.5F;
          } 
          i = (int)f1;
        } 
      } catch (Exception exception) {
        i = getStatusBarHeight();
      } 
    } else {
      i = 0;
    } 
    int j = i;
    if (i == 0)
      j = dip2px(paramContext, 26.0F); 
    return j;
  }
  
  private static int getStatusNavigationBarHeight(Context paramContext) {
    return isNavBarVisible(paramContext) ? (getStatusBarHeight(paramContext) + getNavigationBarHeight(paramContext)) : getStatusBarHeight(paramContext);
  }
  
  public static boolean isNavBarVisible(Context paramContext) {
    boolean bool1 = paramContext instanceof Activity;
    boolean bool4 = false;
    boolean bool3 = false;
    if (!bool1)
      return false; 
    Activity activity = (Activity)paramContext;
    ViewGroup viewGroup = (ViewGroup)activity.getWindow().getDecorView();
    int j = viewGroup.getChildCount();
    int i = 0;
    while (true) {
      if (i < j) {
        View view = viewGroup.getChildAt(i);
        int k = view.getId();
        if (k != -1 && "navigationBarBackground".equals(getResNameById((Context)activity, k)) && view.getVisibility() == 0) {
          bool1 = true;
          break;
        } 
        i++;
        continue;
      } 
      bool1 = false;
      break;
    } 
    boolean bool2 = bool1;
    if (bool1) {
      if (RomUtils.isSamsung() && Build.VERSION.SDK_INT < 29)
        try {
          i = Settings.Global.getInt(activity.getContentResolver(), "navigationbar_hide_bar_enabled");
          bool1 = bool3;
          if (i == 0)
            bool1 = true; 
          return bool1;
        } catch (Exception exception) {} 
      bool1 = bool4;
      if ((viewGroup.getSystemUiVisibility() & 0x2) == 0)
        bool1 = true; 
      bool2 = bool1;
    } 
    return bool2;
  }
  
  public static boolean isNavigationAtBottom(Activity paramActivity) {
    int i = (paramActivity.getResources().getConfiguration()).orientation;
    boolean bool = false;
    if (i == 1) {
      i = 1;
    } else {
      i = 0;
    } 
    if (getSmallestWidthDp(paramActivity) >= 600.0F || i != 0)
      bool = true; 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\DensityUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */