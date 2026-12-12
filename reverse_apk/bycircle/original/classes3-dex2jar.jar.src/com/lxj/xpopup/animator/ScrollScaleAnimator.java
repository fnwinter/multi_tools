package com.lxj.xpopup.animator;

import android.animation.IntEvaluator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.view.View;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.lxj.xpopup.enums.PopupAnimation;

public class ScrollScaleAnimator extends PopupAnimator {
  private IntEvaluator intEvaluator = new IntEvaluator();
  
  private float startAlpha = 0.0F;
  
  private float startScale = 0.0F;
  
  private int startScrollX;
  
  private int startScrollY;
  
  public ScrollScaleAnimator(View paramView, int paramInt, PopupAnimation paramPopupAnimation) {
    super(paramView, paramInt, paramPopupAnimation);
  }
  
  private void applyPivot() {
    switch (this.popupAnimation) {
      default:
        return;
      case null:
        this.targetView.setPivotX(0.0F);
        this.targetView.setPivotY(this.targetView.getMeasuredHeight());
        this.startScrollX = this.targetView.getMeasuredWidth();
        this.startScrollY = -this.targetView.getMeasuredHeight();
        this.targetView.setScaleX(this.startScale);
        this.targetView.setScaleY(this.startScale);
      case null:
        this.targetView.setPivotX((this.targetView.getMeasuredWidth() / 2));
        this.targetView.setPivotY(this.targetView.getMeasuredHeight());
        this.startScrollY = -this.targetView.getMeasuredHeight();
        this.targetView.setScaleY(this.startScale);
      case null:
        this.targetView.setPivotX(this.targetView.getMeasuredWidth());
        this.targetView.setPivotY(this.targetView.getMeasuredHeight());
        this.startScrollX = -this.targetView.getMeasuredWidth();
        this.startScrollY = -this.targetView.getMeasuredHeight();
        this.targetView.setScaleX(this.startScale);
        this.targetView.setScaleY(this.startScale);
      case null:
        this.targetView.setPivotX(this.targetView.getMeasuredWidth());
        this.targetView.setPivotY((this.targetView.getMeasuredHeight() / 2));
        this.startScrollX = -this.targetView.getMeasuredWidth();
        this.targetView.setScaleX(this.startScale);
      case null:
        this.targetView.setPivotX(this.targetView.getMeasuredWidth());
        this.targetView.setPivotY(0.0F);
        this.startScrollX = -this.targetView.getMeasuredWidth();
        this.startScrollY = this.targetView.getMeasuredHeight();
        this.targetView.setScaleX(this.startScale);
        this.targetView.setScaleY(this.startScale);
      case null:
        this.targetView.setPivotX((this.targetView.getMeasuredWidth() / 2));
        this.targetView.setPivotY(0.0F);
        this.startScrollY = this.targetView.getMeasuredHeight();
        this.targetView.setScaleY(this.startScale);
      case null:
        this.targetView.setPivotX(0.0F);
        this.targetView.setPivotY(0.0F);
        this.startScrollX = this.targetView.getMeasuredWidth();
        this.startScrollY = this.targetView.getMeasuredHeight();
        this.targetView.setScaleX(this.startScale);
        this.targetView.setScaleY(this.startScale);
      case null:
        break;
    } 
    this.targetView.setPivotX(0.0F);
    this.targetView.setPivotY((this.targetView.getMeasuredHeight() / 2));
    this.startScrollX = this.targetView.getMeasuredWidth();
    this.startScrollY = 0;
    this.targetView.setScaleX(this.startScale);
  }
  
  private void doScaleAnimation(float paramFloat) {
    switch (this.popupAnimation) {
      default:
        return;
      case null:
      case null:
        this.targetView.setScaleY(paramFloat);
      case null:
      case null:
      case null:
      case null:
        this.targetView.setScaleX(paramFloat);
        this.targetView.setScaleY(paramFloat);
      case null:
      case null:
        break;
    } 
    this.targetView.setScaleX(paramFloat);
  }
  
  public void animateDismiss() {
    if (this.animating)
      return; 
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    observerAnimator(valueAnimator);
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final ScrollScaleAnimator this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            float f2 = param1ValueAnimator.getAnimatedFraction();
            View view = ScrollScaleAnimator.this.targetView;
            float f1 = 1.0F - f2;
            view.setAlpha(f1);
            view = ScrollScaleAnimator.this.targetView;
            IntEvaluator intEvaluator = ScrollScaleAnimator.this.intEvaluator;
            Integer integer = Integer.valueOf(0);
            view.scrollTo(intEvaluator.evaluate(f2, integer, Integer.valueOf(ScrollScaleAnimator.this.startScrollX)).intValue(), ScrollScaleAnimator.this.intEvaluator.evaluate(f2, integer, Integer.valueOf(ScrollScaleAnimator.this.startScrollY)).intValue());
            ScrollScaleAnimator.this.doScaleAnimation(f1);
          }
        });
    valueAnimator.setDuration(this.animationDuration).setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator());
    valueAnimator.start();
  }
  
  public void animateShow() {
    this.targetView.post(new Runnable() {
          final ScrollScaleAnimator this$0;
          
          public void run() {
            ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
            valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                  final ScrollScaleAnimator.null this$1;
                  
                  public void onAnimationUpdate(ValueAnimator param2ValueAnimator) {
                    float f = param2ValueAnimator.getAnimatedFraction();
                    ScrollScaleAnimator.this.targetView.setAlpha(f);
                    View view = ScrollScaleAnimator.this.targetView;
                    IntEvaluator intEvaluator = ScrollScaleAnimator.this.intEvaluator;
                    int i = ScrollScaleAnimator.this.startScrollX;
                    Integer integer = Integer.valueOf(0);
                    view.scrollTo(intEvaluator.evaluate(f, Integer.valueOf(i), integer).intValue(), ScrollScaleAnimator.this.intEvaluator.evaluate(f, Integer.valueOf(ScrollScaleAnimator.this.startScrollY), integer).intValue());
                    ScrollScaleAnimator.this.doScaleAnimation(f);
                  }
                });
            valueAnimator.setDuration(ScrollScaleAnimator.this.animationDuration).setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator());
            valueAnimator.start();
          }
        });
  }
  
  public void initAnimator() {
    this.targetView.setAlpha(this.startAlpha);
    this.targetView.post(new Runnable() {
          final ScrollScaleAnimator this$0;
          
          public void run() {
            ScrollScaleAnimator.this.applyPivot();
            ScrollScaleAnimator.this.targetView.scrollTo(ScrollScaleAnimator.this.startScrollX, ScrollScaleAnimator.this.startScrollY);
          }
        });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\ScrollScaleAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */