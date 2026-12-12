package com.previewlibrary.view;

import android.content.Context;
import com.previewlibrary.R;

public class ImageUtils {
  public static int getStatusBarHeight(Context paramContext) {
    int i = paramContext.getResources().getDimensionPixelSize(R.dimen.yms_dimens_50_0_px);
    int j = paramContext.getResources().getIdentifier("status_bar_height", "dimen", "android");
    if (j > 0)
      i = paramContext.getResources().getDimensionPixelSize(j); 
    return i;
  }
  
  public static boolean isLongPressed(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, long paramLong1, long paramLong2, long paramLong3) {
    paramFloat1 = Math.abs(paramFloat3 - paramFloat1);
    paramFloat2 = Math.abs(paramFloat4 - paramFloat2);
    return (paramFloat1 <= 10.0F && paramFloat2 <= 10.0F && paramLong2 - paramLong1 >= paramLong3);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\view\ImageUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */