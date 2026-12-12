package com.google.android.material.internal;

import android.animation.ValueAnimator;
import android.view.View;

public class FadeThroughUpdateListener implements ValueAnimator.AnimatorUpdateListener {
  private final float[] alphas;
  
  private final View fadeInView;
  
  private final View fadeOutView;
  
  public FadeThroughUpdateListener(View paramView1, View paramView2) {
    this.fadeOutView = paramView1;
    this.fadeInView = paramView2;
    this.alphas = new float[2];
  }
  
  public void onAnimationUpdate(ValueAnimator paramValueAnimator) {
    FadeThroughUtils.calculateFadeOutAndInAlphas(((Float)paramValueAnimator.getAnimatedValue()).floatValue(), this.alphas);
    View view = this.fadeOutView;
    if (view != null)
      view.setAlpha(this.alphas[0]); 
    view = this.fadeInView;
    if (view != null)
      view.setAlpha(this.alphas[1]); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\FadeThroughUpdateListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */