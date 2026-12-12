package com.lxj.xpopup.animator;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewPropertyAnimator;
import com.lxj.xpopup.enums.PopupAnimation;

public abstract class PopupAnimator {
  protected boolean animating = false;
  
  public int animationDuration;
  
  public boolean hasInit = false;
  
  public PopupAnimation popupAnimation;
  
  public View targetView;
  
  public PopupAnimator() {
    this.animationDuration = 0;
  }
  
  public PopupAnimator(View paramView, int paramInt) {
    this(paramView, paramInt, null);
  }
  
  public PopupAnimator(View paramView, int paramInt, PopupAnimation paramPopupAnimation) {
    this.targetView = paramView;
    this.animationDuration = paramInt;
    this.popupAnimation = paramPopupAnimation;
  }
  
  public abstract void animateDismiss();
  
  public abstract void animateShow();
  
  public int getDuration() {
    return this.animationDuration;
  }
  
  public abstract void initAnimator();
  
  protected ValueAnimator observerAnimator(ValueAnimator paramValueAnimator) {
    paramValueAnimator.removeAllListeners();
    paramValueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final PopupAnimator this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            super.onAnimationEnd(param1Animator);
            PopupAnimator.this.animating = false;
          }
          
          public void onAnimationStart(Animator param1Animator) {
            super.onAnimationStart(param1Animator);
            PopupAnimator.this.animating = true;
          }
        });
    return paramValueAnimator;
  }
  
  protected ViewPropertyAnimator observerAnimator(ViewPropertyAnimator paramViewPropertyAnimator) {
    paramViewPropertyAnimator.setListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final PopupAnimator this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            super.onAnimationEnd(param1Animator);
            PopupAnimator.this.animating = false;
          }
          
          public void onAnimationStart(Animator param1Animator) {
            super.onAnimationStart(param1Animator);
            PopupAnimator.this.animating = true;
          }
        });
    return paramViewPropertyAnimator;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\PopupAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */