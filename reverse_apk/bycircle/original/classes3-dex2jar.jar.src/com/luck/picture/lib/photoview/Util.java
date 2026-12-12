package com.luck.picture.lib.photoview;

import android.widget.ImageView;

class Util {
  static void checkZoomLevels(float paramFloat1, float paramFloat2, float paramFloat3) {
    if (paramFloat1 < paramFloat2) {
      if (paramFloat2 < paramFloat3)
        return; 
      throw new IllegalArgumentException("Medium zoom has to be less than Maximum zoom. Call setMaximumZoom() with a more appropriate value");
    } 
    throw new IllegalArgumentException("Minimum zoom has to be less than Medium zoom. Call setMinimumZoom() with a more appropriate value");
  }
  
  static int getPointerIndex(int paramInt) {
    return (paramInt & 0xFF00) >> 8;
  }
  
  static boolean hasDrawable(ImageView paramImageView) {
    boolean bool;
    if (paramImageView.getDrawable() != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isSupportedScaleType(ImageView.ScaleType paramScaleType) {
    if (paramScaleType == null)
      return false; 
    if (null.$SwitchMap$android$widget$ImageView$ScaleType[paramScaleType.ordinal()] != 1)
      return true; 
    throw new IllegalStateException("Matrix scale type is not supported");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\photoview\Util.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */