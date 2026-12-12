package com.kongzue.dialogx.impl;

import android.animation.Animator;

public abstract class AnimatorListenerEndCallBack implements Animator.AnimatorListener {
  public void onAnimationCancel(Animator paramAnimator) {}
  
  public abstract void onAnimationEnd(Animator paramAnimator);
  
  public void onAnimationRepeat(Animator paramAnimator) {}
  
  public void onAnimationStart(Animator paramAnimator) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\impl\AnimatorListenerEndCallBack.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */