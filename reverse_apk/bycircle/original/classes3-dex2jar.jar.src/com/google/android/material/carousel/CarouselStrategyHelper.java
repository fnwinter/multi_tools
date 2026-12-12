package com.google.android.material.carousel;

import android.content.Context;
import com.google.android.material.R;

final class CarouselStrategyHelper {
  static float addEnd(float paramFloat1, float paramFloat2, int paramInt) {
    return paramFloat1 + Math.max(0, paramInt - 1) * paramFloat2;
  }
  
  static float addStart(float paramFloat1, float paramFloat2, int paramInt) {
    float f = paramFloat1;
    if (paramInt > 0)
      f = paramFloat1 + paramFloat2 / 2.0F; 
    return f;
  }
  
  static KeylineState createCenterAlignedKeylineState(Context paramContext, float paramFloat, int paramInt, Arrangement paramArrangement) {
    float f3 = Math.min(getExtraSmallSize(paramContext) + paramFloat, paramArrangement.largeSize);
    float f1 = f3 / 2.0F;
    float f4 = addStart(0.0F, paramArrangement.smallSize, paramArrangement.smallCount);
    float f5 = updateCurPosition(0.0F, addEnd(f4, paramArrangement.smallSize, (int)Math.floor((paramArrangement.smallCount / 2.0F))), paramArrangement.smallSize, paramArrangement.smallCount);
    float f2 = addStart(f5, paramArrangement.mediumSize, paramArrangement.mediumCount);
    float f6 = updateCurPosition(f5, addEnd(f2, paramArrangement.mediumSize, (int)Math.floor((paramArrangement.mediumCount / 2.0F))), paramArrangement.mediumSize, paramArrangement.mediumCount);
    f5 = addStart(f6, paramArrangement.largeSize, paramArrangement.largeCount);
    float f7 = updateCurPosition(f6, addEnd(f5, paramArrangement.largeSize, paramArrangement.largeCount), paramArrangement.largeSize, paramArrangement.largeCount);
    f6 = addStart(f7, paramArrangement.mediumSize, paramArrangement.mediumCount);
    float f9 = addStart(updateCurPosition(f7, addEnd(f6, paramArrangement.mediumSize, (int)Math.ceil((paramArrangement.mediumCount / 2.0F))), paramArrangement.mediumSize, paramArrangement.mediumCount), paramArrangement.smallSize, paramArrangement.smallCount);
    f7 = paramInt;
    float f8 = CarouselStrategy.getChildMaskPercentage(f3, paramArrangement.largeSize, paramFloat);
    float f10 = CarouselStrategy.getChildMaskPercentage(paramArrangement.smallSize, paramArrangement.largeSize, paramFloat);
    paramFloat = CarouselStrategy.getChildMaskPercentage(paramArrangement.mediumSize, paramArrangement.largeSize, paramFloat);
    KeylineState.Builder builder = (new KeylineState.Builder(paramArrangement.largeSize, paramInt)).addAnchorKeyline(0.0F - f1, f8, f3);
    if (paramArrangement.smallCount > 0)
      builder.addKeylineRange(f4, f10, paramArrangement.smallSize, (int)Math.floor((paramArrangement.smallCount / 2.0F))); 
    if (paramArrangement.mediumCount > 0)
      builder.addKeylineRange(f2, paramFloat, paramArrangement.mediumSize, (int)Math.floor((paramArrangement.mediumCount / 2.0F))); 
    builder.addKeylineRange(f5, 0.0F, paramArrangement.largeSize, paramArrangement.largeCount, true);
    if (paramArrangement.mediumCount > 0)
      builder.addKeylineRange(f6, paramFloat, paramArrangement.mediumSize, (int)Math.ceil((paramArrangement.mediumCount / 2.0F))); 
    if (paramArrangement.smallCount > 0)
      builder.addKeylineRange(f9, f10, paramArrangement.smallSize, (int)Math.ceil((paramArrangement.smallCount / 2.0F))); 
    builder.addAnchorKeyline(f7 + f1, f8, f3);
    return builder.build();
  }
  
  static KeylineState createKeylineState(Context paramContext, float paramFloat, int paramInt1, Arrangement paramArrangement, int paramInt2) {
    return (paramInt2 == 1) ? createCenterAlignedKeylineState(paramContext, paramFloat, paramInt1, paramArrangement) : createLeftAlignedKeylineState(paramContext, paramFloat, paramInt1, paramArrangement);
  }
  
  static KeylineState createLeftAlignedKeylineState(Context paramContext, float paramFloat, int paramInt, Arrangement paramArrangement) {
    float f3 = Math.min(getExtraSmallSize(paramContext) + paramFloat, paramArrangement.largeSize);
    float f4 = f3 / 2.0F;
    float f1 = addStart(0.0F, paramArrangement.largeSize, paramArrangement.largeCount);
    float f5 = updateCurPosition(0.0F, addEnd(f1, paramArrangement.largeSize, paramArrangement.largeCount), paramArrangement.largeSize, paramArrangement.largeCount);
    float f2 = addStart(f5, paramArrangement.mediumSize, paramArrangement.mediumCount);
    f5 = addStart(updateCurPosition(f5, f2, paramArrangement.mediumSize, paramArrangement.mediumCount), paramArrangement.smallSize, paramArrangement.smallCount);
    float f7 = paramInt;
    float f8 = CarouselStrategy.getChildMaskPercentage(f3, paramArrangement.largeSize, paramFloat);
    float f6 = CarouselStrategy.getChildMaskPercentage(paramArrangement.smallSize, paramArrangement.largeSize, paramFloat);
    paramFloat = CarouselStrategy.getChildMaskPercentage(paramArrangement.mediumSize, paramArrangement.largeSize, paramFloat);
    KeylineState.Builder builder = (new KeylineState.Builder(paramArrangement.largeSize, paramInt)).addAnchorKeyline(0.0F - f4, f8, f3).addKeylineRange(f1, 0.0F, paramArrangement.largeSize, paramArrangement.largeCount, true);
    if (paramArrangement.mediumCount > 0)
      builder.addKeyline(f2, paramFloat, paramArrangement.mediumSize); 
    if (paramArrangement.smallCount > 0)
      builder.addKeylineRange(f5, f6, paramArrangement.smallSize, paramArrangement.smallCount); 
    builder.addAnchorKeyline(f7 + f4, f8, f3);
    return builder.build();
  }
  
  static float getExtraSmallSize(Context paramContext) {
    return paramContext.getResources().getDimension(R.dimen.m3_carousel_gone_size);
  }
  
  static float getSmallSizeMax(Context paramContext) {
    return paramContext.getResources().getDimension(R.dimen.m3_carousel_small_item_size_max);
  }
  
  static float getSmallSizeMin(Context paramContext) {
    return paramContext.getResources().getDimension(R.dimen.m3_carousel_small_item_size_min);
  }
  
  static int maxValue(int[] paramArrayOfint) {
    int j = paramArrayOfint.length;
    int i = Integer.MIN_VALUE;
    byte b = 0;
    while (b < j) {
      int m = paramArrayOfint[b];
      int k = i;
      if (m > i)
        k = m; 
      b++;
      i = k;
    } 
    return i;
  }
  
  static float updateCurPosition(float paramFloat1, float paramFloat2, float paramFloat3, int paramInt) {
    return (paramInt > 0) ? (paramFloat2 + paramFloat3 / 2.0F) : paramFloat1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\CarouselStrategyHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */