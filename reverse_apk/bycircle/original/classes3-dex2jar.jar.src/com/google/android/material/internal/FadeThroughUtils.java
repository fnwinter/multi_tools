package com.google.android.material.internal;

final class FadeThroughUtils {
  static final float THRESHOLD_ALPHA = 0.5F;
  
  static void calculateFadeOutAndInAlphas(float paramFloat, float[] paramArrayOffloat) {
    if (paramFloat <= 0.5F) {
      paramArrayOffloat[0] = 1.0F - paramFloat * 2.0F;
      paramArrayOffloat[1] = 0.0F;
    } else {
      paramArrayOffloat[0] = 0.0F;
      paramArrayOffloat[1] = paramFloat * 2.0F - 1.0F;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\FadeThroughUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */