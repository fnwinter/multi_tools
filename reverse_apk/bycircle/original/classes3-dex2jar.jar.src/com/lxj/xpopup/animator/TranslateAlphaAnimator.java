package com.lxj.xpopup.animator;

import android.animation.TimeInterpolator;
import android.view.View;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.lxj.xpopup.enums.PopupAnimation;

public class TranslateAlphaAnimator extends PopupAnimator {
  private float defTranslationX;
  
  private float defTranslationY;
  
  private float startTranslationX;
  
  private float startTranslationY;
  
  public TranslateAlphaAnimator(View paramView, int paramInt, PopupAnimation paramPopupAnimation) {
    super(paramView, paramInt, paramPopupAnimation);
  }
  
  private void applyTranslation() {
    int i = null.$SwitchMap$com$lxj$xpopup$enums$PopupAnimation[this.popupAnimation.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i == 4)
            this.targetView.setTranslationY(this.targetView.getMeasuredHeight()); 
        } else {
          this.targetView.setTranslationX(this.targetView.getMeasuredWidth());
        } 
      } else {
        this.targetView.setTranslationY(-this.targetView.getMeasuredHeight());
      } 
    } else {
      this.targetView.setTranslationX(-this.targetView.getMeasuredWidth());
    } 
  }
  
  public void animateDismiss() {
    if (this.animating)
      return; 
    observerAnimator(this.targetView.animate().translationX(this.startTranslationX).translationY(this.startTranslationY).alpha(0.0F).setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator()).setDuration(this.animationDuration).withLayer()).start();
  }
  
  public void animateShow() {
    this.targetView.animate().translationX(this.defTranslationX).translationY(this.defTranslationY).alpha(1.0F).setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator()).setDuration(this.animationDuration).withLayer().start();
  }
  
  public void initAnimator() {
    this.defTranslationX = this.targetView.getTranslationX();
    this.defTranslationY = this.targetView.getTranslationY();
    this.targetView.setAlpha(0.0F);
    applyTranslation();
    this.startTranslationX = this.targetView.getTranslationX();
    this.startTranslationY = this.targetView.getTranslationY();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\TranslateAlphaAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */