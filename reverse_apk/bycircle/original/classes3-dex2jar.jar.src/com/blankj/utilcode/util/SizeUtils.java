package com.blankj.utilcode.util;

import android.content.res.Resources;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.ViewGroup;

public final class SizeUtils {
  private SizeUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static float applyDimension(float paramFloat, int paramInt) {
    DisplayMetrics displayMetrics = Resources.getSystem().getDisplayMetrics();
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt != 2) {
          if (paramInt != 3) {
            if (paramInt != 4) {
              if (paramInt != 5)
                return 0.0F; 
              float f7 = paramFloat * displayMetrics.xdpi;
              paramFloat = 0.03937008F;
              return f7 * paramFloat;
            } 
            float f6 = displayMetrics.xdpi;
            float f5 = paramFloat;
            paramFloat = f6;
            return f5 * paramFloat;
          } 
          float f = paramFloat * displayMetrics.xdpi;
          paramFloat = 0.013888889F;
          return f * paramFloat;
        } 
        float f4 = displayMetrics.scaledDensity;
        float f3 = paramFloat;
        paramFloat = f4;
        return f3 * paramFloat;
      } 
      float f2 = displayMetrics.density;
      float f1 = paramFloat;
      paramFloat = f2;
      return f1 * paramFloat;
    } 
    return paramFloat;
  }
  
  public static int dp2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  public static void forceGetViewSize(final View view, final OnGetSizeListener listener) {
    view.post(new Runnable() {
          final SizeUtils.OnGetSizeListener val$listener;
          
          final View val$view;
          
          public void run() {
            SizeUtils.OnGetSizeListener onGetSizeListener = listener;
            if (onGetSizeListener != null)
              onGetSizeListener.onGetSize(view); 
          }
        });
  }
  
  public static int getMeasuredHeight(View paramView) {
    return measureView(paramView)[1];
  }
  
  public static int getMeasuredWidth(View paramView) {
    return measureView(paramView)[0];
  }
  
  public static int[] measureView(View paramView) {
    ViewGroup.LayoutParams layoutParams2 = paramView.getLayoutParams();
    ViewGroup.LayoutParams layoutParams1 = layoutParams2;
    if (layoutParams2 == null)
      layoutParams1 = new ViewGroup.LayoutParams(-1, -2); 
    int j = ViewGroup.getChildMeasureSpec(0, 0, layoutParams1.width);
    int i = layoutParams1.height;
    if (i > 0) {
      i = View.MeasureSpec.makeMeasureSpec(i, 1073741824);
    } else {
      i = View.MeasureSpec.makeMeasureSpec(0, 0);
    } 
    paramView.measure(j, i);
    return new int[] { paramView.getMeasuredWidth(), paramView.getMeasuredHeight() };
  }
  
  public static int px2dp(float paramFloat) {
    return (int)(paramFloat / (Resources.getSystem().getDisplayMetrics()).density + 0.5F);
  }
  
  public static int px2sp(float paramFloat) {
    return (int)(paramFloat / (Resources.getSystem().getDisplayMetrics()).scaledDensity + 0.5F);
  }
  
  public static int sp2px(float paramFloat) {
    return (int)(paramFloat * (Resources.getSystem().getDisplayMetrics()).scaledDensity + 0.5F);
  }
  
  public static interface OnGetSizeListener {
    void onGetSize(View param1View);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\SizeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */