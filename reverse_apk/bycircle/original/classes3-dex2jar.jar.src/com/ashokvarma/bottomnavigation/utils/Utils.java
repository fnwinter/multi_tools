package com.ashokvarma.bottomnavigation.utils;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Point;
import android.util.TypedValue;
import android.view.WindowManager;

public class Utils {
  public static final int NO_COLOR = 0;
  
  public static int dp2px(Context paramContext, float paramFloat) {
    return Math.round(TypedValue.applyDimension(1, paramFloat, paramContext.getResources().getDisplayMetrics()));
  }
  
  public static int fetchContextColor(Context paramContext, int paramInt) {
    TypedArray typedArray = paramContext.obtainStyledAttributes((new TypedValue()).data, new int[] { paramInt });
    paramInt = typedArray.getColor(0, 0);
    typedArray.recycle();
    return paramInt;
  }
  
  public static int getScreenWidth(Context paramContext) {
    WindowManager windowManager = (WindowManager)paramContext.getSystemService("window");
    Point point = new Point();
    windowManager.getDefaultDisplay().getSize(point);
    return point.x;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigatio\\utils\Utils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */