package com.youth.banner.transformer;

import android.view.View;

public class AlphaPageTransformer extends BasePageTransformer {
  private static final float DEFAULT_MIN_ALPHA = 0.5F;
  
  private float mMinAlpha = 0.5F;
  
  public AlphaPageTransformer() {}
  
  public AlphaPageTransformer(float paramFloat) {}
  
  public void transformPage(View paramView, float paramFloat) {
    paramView.setScaleX(0.999F);
    if (paramFloat < -1.0F) {
      paramView.setAlpha(this.mMinAlpha);
    } else if (paramFloat <= 1.0F) {
      if (paramFloat < 0.0F) {
        float f = this.mMinAlpha;
        paramView.setAlpha(f + (1.0F - f) * (paramFloat + 1.0F));
      } else {
        float f = this.mMinAlpha;
        paramView.setAlpha(f + (1.0F - f) * (1.0F - paramFloat));
      } 
    } else {
      paramView.setAlpha(this.mMinAlpha);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\transformer\AlphaPageTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */