package com.youth.banner.transformer;

import android.view.View;

public class RotateUpPageTransformer extends BasePageTransformer {
  private static final float DEFAULT_MAX_ROTATE = 15.0F;
  
  private float mMaxRotate = 15.0F;
  
  public RotateUpPageTransformer() {}
  
  public RotateUpPageTransformer(float paramFloat) {}
  
  public void transformPage(View paramView, float paramFloat) {
    if (paramFloat < -1.0F) {
      paramView.setRotation(this.mMaxRotate);
      paramView.setPivotX(paramView.getWidth());
      paramView.setPivotY(0.0F);
    } else if (paramFloat <= 1.0F) {
      if (paramFloat < 0.0F) {
        paramView.setPivotX(paramView.getWidth() * (-paramFloat * 0.5F + 0.5F));
        paramView.setPivotY(0.0F);
        paramView.setRotation(-this.mMaxRotate * paramFloat);
      } else {
        paramView.setPivotX(paramView.getWidth() * 0.5F * (1.0F - paramFloat));
        paramView.setPivotY(0.0F);
        paramView.setRotation(-this.mMaxRotate * paramFloat);
      } 
    } else {
      paramView.setRotation(-this.mMaxRotate);
      paramView.setPivotX(0.0F);
      paramView.setPivotY(0.0F);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\transformer\RotateUpPageTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */