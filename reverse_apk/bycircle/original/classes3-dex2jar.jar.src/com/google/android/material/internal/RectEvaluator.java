package com.google.android.material.internal;

import android.animation.TypeEvaluator;
import android.graphics.Rect;

public class RectEvaluator implements TypeEvaluator<Rect> {
  private final Rect rect;
  
  public RectEvaluator(Rect paramRect) {
    this.rect = paramRect;
  }
  
  public Rect evaluate(float paramFloat, Rect paramRect1, Rect paramRect2) {
    int i = paramRect1.left;
    int i1 = (int)((paramRect2.left - paramRect1.left) * paramFloat);
    int i2 = paramRect1.top;
    int i3 = (int)((paramRect2.top - paramRect1.top) * paramFloat);
    int k = paramRect1.right;
    int n = (int)((paramRect2.right - paramRect1.right) * paramFloat);
    int m = paramRect1.bottom;
    int j = (int)((paramRect2.bottom - paramRect1.bottom) * paramFloat);
    this.rect.set(i + i1, i2 + i3, k + n, m + j);
    return this.rect;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\RectEvaluator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */