package com.youth.banner.transformer;

import android.view.View;

public class ScaleInTransformer extends BasePageTransformer {
  private static final float DEFAULT_MIN_SCALE = 0.85F;
  
  private float mMinScale = 0.85F;
  
  public ScaleInTransformer() {}
  
  public ScaleInTransformer(float paramFloat) {}
  
  public void transformPage(View paramView, float paramFloat) {
    int i = paramView.getWidth();
    paramView.setPivotY((paramView.getHeight() / 2));
    paramView.setPivotX((i / 2));
    if (paramFloat < -1.0F) {
      paramView.setScaleX(this.mMinScale);
      paramView.setScaleY(this.mMinScale);
      paramView.setPivotX(i);
    } else if (paramFloat <= 1.0F) {
      if (paramFloat < 0.0F) {
        float f = this.mMinScale;
        f = (paramFloat + 1.0F) * (1.0F - f) + f;
        paramView.setScaleX(f);
        paramView.setScaleY(f);
        paramView.setPivotX(i * (-paramFloat * 0.5F + 0.5F));
      } else {
        paramFloat = 1.0F - paramFloat;
        float f = this.mMinScale;
        f = (1.0F - f) * paramFloat + f;
        paramView.setScaleX(f);
        paramView.setScaleY(f);
        paramView.setPivotX(i * paramFloat * 0.5F);
      } 
    } else {
      paramView.setPivotX(0.0F);
      paramView.setScaleX(this.mMinScale);
      paramView.setScaleY(this.mMinScale);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\transformer\ScaleInTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */