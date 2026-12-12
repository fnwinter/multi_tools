package com.google.android.material.carousel;

import android.graphics.RectF;

interface Maskable {
  RectF getMaskRectF();
  
  @Deprecated
  float getMaskXPercentage();
  
  void setMaskRectF(RectF paramRectF);
  
  @Deprecated
  void setMaskXPercentage(float paramFloat);
  
  void setOnMaskChangedListener(OnMaskChangedListener paramOnMaskChangedListener);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\Maskable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */