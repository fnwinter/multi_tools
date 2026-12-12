package com.youth.banner.transformer;

import android.view.View;

public class ZoomOutPageTransformer extends BasePageTransformer {
  private static final float DEFAULT_MIN_ALPHA = 0.5F;
  
  private static final float DEFAULT_MIN_SCALE = 0.85F;
  
  private float mMinAlpha = 0.5F;
  
  private float mMinScale = 0.85F;
  
  public ZoomOutPageTransformer() {}
  
  public ZoomOutPageTransformer(float paramFloat1, float paramFloat2) {}
  
  public void transformPage(View paramView, float paramFloat) {
    int i = paramView.getWidth();
    int j = paramView.getHeight();
    if (paramFloat < -1.0F) {
      paramView.setAlpha(0.0F);
    } else if (paramFloat <= 1.0F) {
      float f1 = Math.max(this.mMinScale, 1.0F - Math.abs(paramFloat));
      float f3 = j;
      float f2 = 1.0F - f1;
      f3 = f3 * f2 / 2.0F;
      f2 = i * f2 / 2.0F;
      if (paramFloat < 0.0F) {
        paramView.setTranslationX(f2 - f3 / 2.0F);
      } else {
        paramView.setTranslationX(-f2 + f3 / 2.0F);
      } 
      paramView.setScaleX(f1);
      paramView.setScaleY(f1);
      paramFloat = this.mMinAlpha;
      f2 = this.mMinScale;
      paramView.setAlpha(paramFloat + (f1 - f2) / (1.0F - f2) * (1.0F - paramFloat));
    } else {
      paramView.setAlpha(0.0F);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\transformer\ZoomOutPageTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */