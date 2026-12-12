package com.youth.banner.util;

import android.content.res.Resources;
import android.graphics.Outline;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;

public class BannerUtils {
  public static int dp2px(float paramFloat) {
    return (int)TypedValue.applyDimension(1, paramFloat, Resources.getSystem().getDisplayMetrics());
  }
  
  public static int getRealPosition(boolean paramBoolean, int paramInt1, int paramInt2) {
    if (!paramBoolean)
      return paramInt1; 
    if (paramInt1 == 0) {
      paramInt1 = paramInt2 - 1;
    } else if (paramInt1 == paramInt2 + 1) {
      paramInt1 = 0;
    } else {
      paramInt1--;
    } 
    return paramInt1;
  }
  
  public static View getView(ViewGroup paramViewGroup, int paramInt) {
    View view = LayoutInflater.from(paramViewGroup.getContext()).inflate(paramInt, paramViewGroup, false);
    ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
    if (layoutParams.height != -1 || layoutParams.width != -1) {
      layoutParams.height = -1;
      layoutParams.width = -1;
      view.setLayoutParams(layoutParams);
    } 
    return view;
  }
  
  public static void setBannerRound(View paramView, final float radius) {
    paramView.setOutlineProvider(new ViewOutlineProvider() {
          final float val$radius;
          
          public void getOutline(View param1View, Outline param1Outline) {
            param1Outline.setRoundRect(0, 0, param1View.getWidth(), param1View.getHeight(), radius);
          }
        });
    paramView.setClipToOutline(true);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banne\\util\BannerUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */