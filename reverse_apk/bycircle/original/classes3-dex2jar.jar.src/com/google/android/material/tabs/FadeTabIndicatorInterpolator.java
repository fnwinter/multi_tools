package com.google.android.material.tabs;

import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.google.android.material.animation.AnimationUtils;

class FadeTabIndicatorInterpolator extends TabIndicatorInterpolator {
  private static final float FADE_THRESHOLD = 0.5F;
  
  void updateIndicatorForOffset(TabLayout paramTabLayout, View paramView1, View paramView2, float paramFloat, Drawable paramDrawable) {
    int i = paramFloat cmp 0.5F;
    if (i >= 0)
      paramView1 = paramView2; 
    RectF rectF = calculateIndicatorWidthForTab(paramTabLayout, paramView1);
    if (i < 0) {
      paramFloat = AnimationUtils.lerp(1.0F, 0.0F, 0.0F, 0.5F, paramFloat);
    } else {
      paramFloat = AnimationUtils.lerp(0.0F, 1.0F, 0.5F, 1.0F, paramFloat);
    } 
    paramDrawable.setBounds((int)rectF.left, (paramDrawable.getBounds()).top, (int)rectF.right, (paramDrawable.getBounds()).bottom);
    paramDrawable.setAlpha((int)(paramFloat * 255.0F));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\tabs\FadeTabIndicatorInterpolator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */