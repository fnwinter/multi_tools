package com.google.android.material.internal;

import android.animation.TimeInterpolator;

public class ReversableAnimatedValueInterpolator implements TimeInterpolator {
  private final TimeInterpolator sourceInterpolator;
  
  public ReversableAnimatedValueInterpolator(TimeInterpolator paramTimeInterpolator) {
    this.sourceInterpolator = paramTimeInterpolator;
  }
  
  public static TimeInterpolator of(boolean paramBoolean, TimeInterpolator paramTimeInterpolator) {
    return paramBoolean ? paramTimeInterpolator : new ReversableAnimatedValueInterpolator(paramTimeInterpolator);
  }
  
  public float getInterpolation(float paramFloat) {
    return 1.0F - this.sourceInterpolator.getInterpolation(paramFloat);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\ReversableAnimatedValueInterpolator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */