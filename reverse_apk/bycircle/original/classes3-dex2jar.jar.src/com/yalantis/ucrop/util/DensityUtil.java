package com.yalantis.ucrop.util;

import android.content.Context;
import android.content.res.Resources;

public class DensityUtil {
  public static int dip2px(Context paramContext, float paramFloat) {
    return (int)(paramFloat * (paramContext.getApplicationContext().getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public static int getStatusBarHeight(Context paramContext) {
    int i = Resources.getSystem().getIdentifier("status_bar_height", "dimen", "android");
    if (i > 0) {
      i = paramContext.getResources().getDimensionPixelSize(i);
    } else {
      i = 0;
    } 
    int j = i;
    if (i == 0)
      j = dip2px(paramContext, 26.0F); 
    return j;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\DensityUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */