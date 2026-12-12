package com.youth.banner.transformer;

import android.view.View;

public class RotateYTransformer extends BasePageTransformer {
  private static final float DEFAULT_MAX_ROTATE = 35.0F;
  
  private float mMaxRotate = 35.0F;
  
  public RotateYTransformer() {}
  
  public RotateYTransformer(float paramFloat) {}
  
  public void transformPage(View paramView, float paramFloat) {
    paramView.setPivotY((paramView.getHeight() / 2));
    if (paramFloat < -1.0F) {
      paramView.setRotationY(this.mMaxRotate * -1.0F);
      paramView.setPivotX(paramView.getWidth());
    } else if (paramFloat <= 1.0F) {
      paramView.setRotationY(this.mMaxRotate * paramFloat);
      if (paramFloat < 0.0F) {
        paramView.setPivotX(paramView.getWidth() * (-paramFloat * 0.5F + 0.5F));
        paramView.setPivotX(paramView.getWidth());
      } else {
        paramView.setPivotX(paramView.getWidth() * 0.5F * (1.0F - paramFloat));
        paramView.setPivotX(0.0F);
      } 
    } else {
      paramView.setRotationY(this.mMaxRotate * 1.0F);
      paramView.setPivotX(0.0F);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\transformer\RotateYTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */