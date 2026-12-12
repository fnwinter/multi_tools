package com.lxj.xpopup.animator;

import android.animation.TimeInterpolator;
import android.view.View;
import android.view.animation.OvershootInterpolator;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.lxj.xpopup.enums.PopupAnimation;

public class ScaleAlphaAnimator extends PopupAnimator {
  float startScale = 0.95F;
  
  public ScaleAlphaAnimator(View paramView, int paramInt, PopupAnimation paramPopupAnimation) {
    super(paramView, paramInt, paramPopupAnimation);
  }
  
  private void applyPivot() {
    int i = null.$SwitchMap$com$lxj$xpopup$enums$PopupAnimation[this.popupAnimation.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i != 4) {
            if (i == 5) {
              this.targetView.setPivotX(this.targetView.getMeasuredWidth());
              this.targetView.setPivotY(this.targetView.getMeasuredHeight());
            } 
          } else {
            this.targetView.setPivotX(0.0F);
            this.targetView.setPivotY(this.targetView.getMeasuredHeight());
          } 
        } else {
          this.targetView.setPivotX(this.targetView.getMeasuredWidth());
          this.targetView.setPivotY(0.0F);
        } 
      } else {
        this.targetView.setPivotX(0.0F);
        this.targetView.setPivotY(0.0F);
      } 
    } else {
      this.targetView.setPivotX(this.targetView.getMeasuredWidth() / 2.0F);
      this.targetView.setPivotY(this.targetView.getMeasuredHeight() / 2.0F);
    } 
  }
  
  public void animateDismiss() {
    if (this.animating)
      return; 
    observerAnimator(this.targetView.animate().scaleX(this.startScale).scaleY(this.startScale).alpha(0.0F).setDuration(this.animationDuration).setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator())).start();
  }
  
  public void animateShow() {
    this.targetView.post(new Runnable() {
          final ScaleAlphaAnimator this$0;
          
          public void run() {
            ScaleAlphaAnimator.this.targetView.animate().scaleX(1.0F).scaleY(1.0F).alpha(1.0F).setDuration(ScaleAlphaAnimator.this.animationDuration).setInterpolator((TimeInterpolator)new OvershootInterpolator(1.0F)).start();
          }
        });
  }
  
  public void initAnimator() {
    this.targetView.setScaleX(this.startScale);
    this.targetView.setScaleY(this.startScale);
    this.targetView.setAlpha(0.0F);
    this.targetView.post(new Runnable() {
          final ScaleAlphaAnimator this$0;
          
          public void run() {
            ScaleAlphaAnimator.this.applyPivot();
          }
        });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\ScaleAlphaAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */