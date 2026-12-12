package com.google.android.material.progressindicator;

import android.animation.Animator;
import androidx.core.math.MathUtils;
import androidx.vectordrawable.graphics.drawable.Animatable2Compat;
import java.util.ArrayList;
import java.util.List;

abstract class IndeterminateAnimatorDelegate<T extends Animator> {
  protected final List<DrawingDelegate.ActiveIndicator> activeIndicators = new ArrayList<>();
  
  protected IndeterminateDrawable drawable;
  
  protected IndeterminateAnimatorDelegate(int paramInt) {
    for (byte b = 0; b < paramInt; b++)
      this.activeIndicators.add(new DrawingDelegate.ActiveIndicator()); 
  }
  
  abstract void cancelAnimatorImmediately();
  
  protected float getFractionInRange(int paramInt1, int paramInt2, int paramInt3) {
    return MathUtils.clamp((paramInt1 - paramInt2) / paramInt3, 0.0F, 1.0F);
  }
  
  public abstract void invalidateSpecValues();
  
  public abstract void registerAnimatorsCompleteCallback(Animatable2Compat.AnimationCallback paramAnimationCallback);
  
  protected void registerDrawable(IndeterminateDrawable paramIndeterminateDrawable) {
    this.drawable = paramIndeterminateDrawable;
  }
  
  abstract void requestCancelAnimatorAfterCurrentCycle();
  
  abstract void resetPropertiesForNewStart();
  
  abstract void setAnimationFraction(float paramFloat);
  
  abstract void startAnimator();
  
  public abstract void unregisterAnimatorsCompleteCallback();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\IndeterminateAnimatorDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */