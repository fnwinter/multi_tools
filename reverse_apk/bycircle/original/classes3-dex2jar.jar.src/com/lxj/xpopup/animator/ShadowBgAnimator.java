package com.lxj.xpopup.animator;

import android.animation.ArgbEvaluator;
import android.animation.TimeInterpolator;
import android.animation.TypeEvaluator;
import android.animation.ValueAnimator;
import android.view.View;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;

public class ShadowBgAnimator extends PopupAnimator {
  public ArgbEvaluator argbEvaluator = new ArgbEvaluator();
  
  public boolean isZeroDuration = false;
  
  public int shadowColor;
  
  public int startColor = 0;
  
  public ShadowBgAnimator() {}
  
  public ShadowBgAnimator(View paramView, int paramInt1, int paramInt2) {
    super(paramView, paramInt1);
    this.shadowColor = paramInt2;
  }
  
  public void animateDismiss() {
    long l;
    if (this.animating)
      return; 
    ValueAnimator valueAnimator = ValueAnimator.ofObject((TypeEvaluator)this.argbEvaluator, new Object[] { Integer.valueOf(this.shadowColor), Integer.valueOf(this.startColor) });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final ShadowBgAnimator this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            ShadowBgAnimator.this.targetView.setBackgroundColor(((Integer)param1ValueAnimator.getAnimatedValue()).intValue());
          }
        });
    observerAnimator(valueAnimator);
    valueAnimator.setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator());
    if (this.isZeroDuration) {
      l = 0L;
    } else {
      l = this.animationDuration;
    } 
    valueAnimator.setDuration(l).start();
  }
  
  public void animateShow() {
    long l;
    ValueAnimator valueAnimator = ValueAnimator.ofObject((TypeEvaluator)this.argbEvaluator, new Object[] { Integer.valueOf(this.startColor), Integer.valueOf(this.shadowColor) });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final ShadowBgAnimator this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            ShadowBgAnimator.this.targetView.setBackgroundColor(((Integer)param1ValueAnimator.getAnimatedValue()).intValue());
          }
        });
    valueAnimator.setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator());
    if (this.isZeroDuration) {
      l = 0L;
    } else {
      l = this.animationDuration;
    } 
    valueAnimator.setDuration(l).start();
  }
  
  public void applyColorValue(float paramFloat) {
    this.targetView.setBackgroundColor(Integer.valueOf(calculateBgColor(paramFloat)).intValue());
  }
  
  public int calculateBgColor(float paramFloat) {
    return ((Integer)this.argbEvaluator.evaluate(paramFloat, Integer.valueOf(this.startColor), Integer.valueOf(this.shadowColor))).intValue();
  }
  
  public void initAnimator() {
    this.targetView.setBackgroundColor(this.startColor);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\ShadowBgAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */