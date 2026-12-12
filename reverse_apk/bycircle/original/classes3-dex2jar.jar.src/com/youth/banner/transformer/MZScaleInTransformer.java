package com.youth.banner.transformer;

import android.view.View;
import android.view.ViewParent;
import androidx.viewpager2.widget.ViewPager2;

public class MZScaleInTransformer extends BasePageTransformer {
  private static final float DEFAULT_MIN_SCALE = 0.85F;
  
  private float mMinScale = 0.85F;
  
  public MZScaleInTransformer() {}
  
  public MZScaleInTransformer(float paramFloat) {}
  
  private ViewPager2 requireViewPager(View paramView) {
    ViewParent viewParent2 = paramView.getParent();
    ViewParent viewParent1 = viewParent2.getParent();
    if (viewParent2 instanceof androidx.recyclerview.widget.RecyclerView && viewParent1 instanceof ViewPager2)
      return (ViewPager2)viewParent1; 
    throw new IllegalStateException("Expected the page view to be managed by a ViewPager2 instance.");
  }
  
  public void transformPage(View paramView, float paramFloat) {
    ViewPager2 viewPager2 = requireViewPager(paramView);
    float f2 = viewPager2.getPaddingLeft();
    float f1 = viewPager2.getPaddingRight();
    paramFloat -= f2 / (viewPager2.getMeasuredWidth() - f2 - f1);
    f1 = paramView.getWidth();
    f2 = this.mMinScale;
    f1 = (1.0F - f2) * f1 / 2.0F;
    if (paramFloat <= -1.0F) {
      paramView.setTranslationX(f1);
      paramView.setScaleX(this.mMinScale);
      paramView.setScaleY(this.mMinScale);
    } else {
      double d = paramFloat;
      if (d <= 1.0D) {
        f2 = (1.0F - f2) * Math.abs(1.0F - Math.abs(paramFloat));
        f1 = -f1 * paramFloat;
        if (d <= -0.5D) {
          paramView.setTranslationX(f1 + Math.abs(Math.abs(paramFloat) - 0.5F) / 0.5F);
        } else if (paramFloat <= 0.0F) {
          paramView.setTranslationX(f1);
        } else if (d >= 0.5D) {
          paramView.setTranslationX(f1 - Math.abs(Math.abs(paramFloat) - 0.5F) / 0.5F);
        } else {
          paramView.setTranslationX(f1);
        } 
        paramView.setScaleX(this.mMinScale + f2);
        paramView.setScaleY(f2 + this.mMinScale);
      } else {
        paramView.setScaleX(f2);
        paramView.setScaleY(this.mMinScale);
        paramView.setTranslationX(-f1);
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\transformer\MZScaleInTransformer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */