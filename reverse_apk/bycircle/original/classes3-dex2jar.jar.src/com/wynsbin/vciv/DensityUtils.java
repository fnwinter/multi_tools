package com.wynsbin.vciv;

import android.content.Context;
import android.util.TypedValue;

public class DensityUtils {
  private DensityUtils() {
    throw new UnsupportedOperationException("cannot be instantiated");
  }
  
  public static int dp2px(Context paramContext, float paramFloat) {
    return (int)TypedValue.applyDimension(1, paramFloat, paramContext.getResources().getDisplayMetrics());
  }
  
  public static float px2dp(Context paramContext, float paramFloat) {
    return paramFloat / (paramContext.getResources().getDisplayMetrics()).density;
  }
  
  public static float px2sp(Context paramContext, float paramFloat) {
    return paramFloat / (paramContext.getResources().getDisplayMetrics()).scaledDensity;
  }
  
  public static int sp2px(Context paramContext, float paramFloat) {
    return (int)TypedValue.applyDimension(2, paramFloat, paramContext.getResources().getDisplayMetrics());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\wynsbin\vciv\DensityUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */