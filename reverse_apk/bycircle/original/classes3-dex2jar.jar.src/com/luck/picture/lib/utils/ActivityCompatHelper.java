package com.luck.picture.lib.utils;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import androidx.fragment.app.FragmentActivity;

public class ActivityCompatHelper {
  private static final int MIN_FRAGMENT_COUNT = 1;
  
  public static boolean assertValidRequest(Context paramContext) {
    if (paramContext instanceof Activity)
      return isDestroy((Activity)paramContext) ^ true; 
    if (paramContext instanceof ContextWrapper) {
      ContextWrapper contextWrapper = (ContextWrapper)paramContext;
      if (contextWrapper.getBaseContext() instanceof Activity)
        return isDestroy((Activity)contextWrapper.getBaseContext()) ^ true; 
    } 
    return true;
  }
  
  public static boolean checkFragmentNonExits(FragmentActivity paramFragmentActivity, String paramString) {
    boolean bool1 = isDestroy((Activity)paramFragmentActivity);
    boolean bool = false;
    if (bool1)
      return false; 
    if (paramFragmentActivity.getSupportFragmentManager().findFragmentByTag(paramString) == null)
      bool = true; 
    return bool;
  }
  
  public static boolean checkRootFragment(FragmentActivity paramFragmentActivity) {
    boolean bool1 = isDestroy((Activity)paramFragmentActivity);
    boolean bool = false;
    if (bool1)
      return false; 
    if (paramFragmentActivity.getSupportFragmentManager().getBackStackEntryCount() == 1)
      bool = true; 
    return bool;
  }
  
  public static boolean isDestroy(Activity paramActivity) {
    boolean bool2 = true;
    if (paramActivity == null)
      return true; 
    boolean bool1 = bool2;
    if (!paramActivity.isFinishing())
      if (paramActivity.isDestroyed()) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\ActivityCompatHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */