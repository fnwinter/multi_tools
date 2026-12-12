package com.google.android.material.carousel;

import android.content.Context;
import android.view.View;

public abstract class CarouselStrategy {
  private float smallSizeMax;
  
  private float smallSizeMin;
  
  static int[] doubleCounts(int[] paramArrayOfint) {
    int i = paramArrayOfint.length;
    int[] arrayOfInt = new int[i];
    for (byte b = 0; b < i; b++)
      arrayOfInt[b] = paramArrayOfint[b] * 2; 
    return arrayOfInt;
  }
  
  public static float getChildMaskPercentage(float paramFloat1, float paramFloat2, float paramFloat3) {
    return 1.0F - (paramFloat1 - paramFloat3) / (paramFloat2 - paramFloat3);
  }
  
  public float getSmallItemSizeMax() {
    return this.smallSizeMax;
  }
  
  public float getSmallItemSizeMin() {
    return this.smallSizeMin;
  }
  
  StrategyType getStrategyType() {
    return StrategyType.CONTAINED;
  }
  
  void initialize(Context paramContext) {
    float f = this.smallSizeMin;
    if (f <= 0.0F)
      f = CarouselStrategyHelper.getSmallSizeMin(paramContext); 
    this.smallSizeMin = f;
    f = this.smallSizeMax;
    if (f <= 0.0F)
      f = CarouselStrategyHelper.getSmallSizeMax(paramContext); 
    this.smallSizeMax = f;
  }
  
  public abstract KeylineState onFirstChildMeasuredWithMargins(Carousel paramCarousel, View paramView);
  
  public void setSmallItemSizeMax(float paramFloat) {
    this.smallSizeMax = paramFloat;
  }
  
  public void setSmallItemSizeMin(float paramFloat) {
    this.smallSizeMin = paramFloat;
  }
  
  public boolean shouldRefreshKeylineState(Carousel paramCarousel, int paramInt) {
    return false;
  }
  
  enum StrategyType {
    CONTAINED, UNCONTAINED;
    
    private static final StrategyType[] $VALUES = $values();
    
    static {
    
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\CarouselStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */