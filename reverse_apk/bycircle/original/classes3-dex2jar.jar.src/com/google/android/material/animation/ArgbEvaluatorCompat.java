package com.google.android.material.animation;

import android.animation.TypeEvaluator;

public class ArgbEvaluatorCompat implements TypeEvaluator<Integer> {
  private static final ArgbEvaluatorCompat instance = new ArgbEvaluatorCompat();
  
  public static ArgbEvaluatorCompat getInstance() {
    return instance;
  }
  
  public Integer evaluate(float paramFloat, Integer paramInteger1, Integer paramInteger2) {
    int i = paramInteger1.intValue();
    float f2 = (i >> 24 & 0xFF) / 255.0F;
    float f3 = (i >> 16 & 0xFF) / 255.0F;
    float f4 = (i >> 8 & 0xFF) / 255.0F;
    float f6 = (i & 0xFF) / 255.0F;
    i = paramInteger2.intValue();
    float f1 = (i >> 24 & 0xFF) / 255.0F;
    float f8 = (i >> 16 & 0xFF) / 255.0F;
    float f7 = (i >> 8 & 0xFF) / 255.0F;
    float f5 = (i & 0xFF) / 255.0F;
    f3 = (float)Math.pow(f3, 2.2D);
    f4 = (float)Math.pow(f4, 2.2D);
    f6 = (float)Math.pow(f6, 2.2D);
    f8 = (float)Math.pow(f8, 2.2D);
    f7 = (float)Math.pow(f7, 2.2D);
    f5 = (float)Math.pow(f5, 2.2D);
    f3 = (float)Math.pow((f3 + (f8 - f3) * paramFloat), 0.45454545454545453D);
    f4 = (float)Math.pow((f4 + (f7 - f4) * paramFloat), 0.45454545454545453D);
    f5 = (float)Math.pow((f6 + paramFloat * (f5 - f6)), 0.45454545454545453D);
    i = Math.round((f2 + (f1 - f2) * paramFloat) * 255.0F);
    return Integer.valueOf(Math.round(f3 * 255.0F) << 16 | i << 24 | Math.round(f4 * 255.0F) << 8 | Math.round(f5 * 255.0F));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\animation\ArgbEvaluatorCompat.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */