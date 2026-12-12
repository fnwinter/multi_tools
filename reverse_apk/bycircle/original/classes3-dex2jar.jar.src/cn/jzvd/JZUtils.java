package cn.jzvd;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Resources;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.util.Log;
import android.view.ViewConfiguration;
import android.view.Window;
import java.util.Formatter;
import java.util.Locale;

public class JZUtils {
  public static int SYSTEM_UI = 0;
  
  public static final String TAG = "JZVD";
  
  public static void clearSavedProgress(Context paramContext, Object paramObject) {
    if (paramObject == null) {
      paramContext.getSharedPreferences("JZVD_PROGRESS", 0).edit().clear().apply();
    } else {
      paramContext.getSharedPreferences("JZVD_PROGRESS", 0).edit().putLong("newVersion:" + paramObject.toString(), 0L).apply();
    } 
  }
  
  public static int dip2px(Context paramContext, float paramFloat) {
    return (int)(paramFloat * (paramContext.getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public static int getNavigationBarHeight(Context paramContext) {
    boolean bool = ViewConfiguration.get(paramContext).hasPermanentMenuKey();
    int i = paramContext.getResources().getIdentifier("navigation_bar_height", "dimen", "android");
    if (i > 0 && !bool) {
      i = paramContext.getResources().getDimensionPixelSize(i);
    } else {
      i = 0;
    } 
    return i;
  }
  
  public static long getSavedProgress(Context paramContext, Object paramObject) {
    return !Jzvd.SAVE_PROGRESS ? 0L : paramContext.getSharedPreferences("JZVD_PROGRESS", 0).getLong("newVersion:" + paramObject.toString(), 0L);
  }
  
  public static int getScreenHeight(Context paramContext) {
    return (paramContext.getResources().getDisplayMetrics()).heightPixels;
  }
  
  public static int getScreenWidth(Context paramContext) {
    return (paramContext.getResources().getDisplayMetrics()).widthPixels;
  }
  
  public static int getStatusBarHeight(Context paramContext) {
    Resources resources = paramContext.getResources();
    return resources.getDimensionPixelSize(resources.getIdentifier("status_bar_height", "dimen", "android"));
  }
  
  public static Window getWindow(Context paramContext) {
    return (scanForActivity(paramContext) != null) ? scanForActivity(paramContext).getWindow() : scanForActivity(paramContext).getWindow();
  }
  
  public static void hideStatusBar(Context paramContext) {
    if (Jzvd.TOOL_BAR_EXIST)
      getWindow(paramContext).setFlags(1024, 1024); 
  }
  
  public static void hideSystemUI(Context paramContext) {
    SYSTEM_UI = getWindow(paramContext).getDecorView().getSystemUiVisibility();
    getWindow(paramContext).getDecorView().setSystemUiVisibility(5638);
  }
  
  public static boolean isWifiConnected(Context paramContext) {
    NetworkInfo networkInfo = ((ConnectivityManager)paramContext.getSystemService("connectivity")).getActiveNetworkInfo();
    if (networkInfo != null) {
      int i = networkInfo.getType();
      boolean bool = true;
      if (i == 1)
        return bool; 
    } 
    return false;
  }
  
  public static void saveProgress(Context paramContext, Object paramObject, long paramLong) {
    if (!Jzvd.SAVE_PROGRESS)
      return; 
    Log.i("JZVD", "saveProgress: " + paramLong);
    long l = paramLong;
    if (paramLong < 5000L)
      l = 0L; 
    paramContext.getSharedPreferences("JZVD_PROGRESS", 0).edit().putLong("newVersion:" + paramObject.toString(), l).apply();
  }
  
  public static Activity scanForActivity(Context paramContext) {
    return (paramContext == null) ? null : ((paramContext instanceof Activity) ? (Activity)paramContext : ((paramContext instanceof ContextWrapper) ? scanForActivity(((ContextWrapper)paramContext).getBaseContext()) : null));
  }
  
  public static void setRequestedOrientation(Context paramContext, int paramInt) {
    if (scanForActivity(paramContext) != null) {
      scanForActivity(paramContext).setRequestedOrientation(paramInt);
    } else {
      scanForActivity(paramContext).setRequestedOrientation(paramInt);
    } 
  }
  
  public static void showStatusBar(Context paramContext) {
    if (Jzvd.TOOL_BAR_EXIST)
      getWindow(paramContext).clearFlags(1024); 
  }
  
  public static void showSystemUI(Context paramContext) {
    getWindow(paramContext).getDecorView().setSystemUiVisibility(SYSTEM_UI);
  }
  
  public static String stringForTime(long paramLong) {
    if (paramLong <= 0L || paramLong >= 86400000L)
      return "00:00"; 
    paramLong /= 1000L;
    int i = (int)(paramLong % 60L);
    int j = (int)(paramLong / 60L % 60L);
    int k = (int)(paramLong / 3600L);
    Formatter formatter = new Formatter(new StringBuilder(), Locale.getDefault());
    return (k > 0) ? formatter.format("%d:%02d:%02d", new Object[] { Integer.valueOf(k), Integer.valueOf(j), Integer.valueOf(i) }).toString() : formatter.format("%02d:%02d", new Object[] { Integer.valueOf(j), Integer.valueOf(i) }).toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\cn\jzvd\JZUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */