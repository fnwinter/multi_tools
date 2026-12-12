package com.lxj.xpopup.animator;

import android.view.View;

public class EmptyAnimator extends PopupAnimator {
  public EmptyAnimator(View paramView, int paramInt) {
    super(paramView, paramInt);
  }
  
  public void animateDismiss() {
    if (this.animating)
      return; 
    observerAnimator(this.targetView.animate().alpha(0.0F).setDuration(this.animationDuration).withLayer()).start();
  }
  
  public void animateShow() {
    this.targetView.animate().alpha(1.0F).setDuration(this.animationDuration).withLayer().start();
  }
  
  public void initAnimator() {
    this.targetView.setAlpha(0.0F);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\EmptyAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */