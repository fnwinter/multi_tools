package com.youth.banner.transformer;

import android.view.View;

public class DepthPageTransformer extends BasePageTransformer {
  private static final float DEFAULT_MIN_SCALE = 0.75F;
  
  private float mMinScale = 0.75F;
  
  public DepthPageTransformer() {}
  
  public DepthPageTransformer(float paramFloat) {}
  
  public void transformPage(View paramView, float paramFloat) {
    int i = paramView.getWidth();
    if (paramFloat < -1.0F) {
      paramView.setAlpha(0.0F);
    } else if (paramFloat <= 0.0F) {
      paramView.setAlpha(1.0F);
      paramView.setTranslationX(0.0F);
      paramView.setScaleX(1.0F);
      paramView.setScaleY(1.0F);
    } else if (paramFloat <= 1.0F) {
      paramView.setVisibility(0);
      paramView.setAlpha(1.0F - paramFloat);
      paramView.setTranslationX(i * -paramFloat);
      float f = this.mMinScale;
      f += (1.0F - f) * (1.0F - Math.abs(paramFloat));
      paramView.setScaleX(f);
      paramView.setScaleY(f);
      if (paramFloat == 1.0F)
        paramView.setVisibility(4); 
    } else {
      paramView.setAlpha(0.0F);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\transformer\DepthPageTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */