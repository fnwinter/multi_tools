package com.google.android.material.carousel;

import android.content.Context;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

public final class UncontainedCarouselStrategy extends CarouselStrategy {
  private static final float MEDIUM_LARGE_ITEM_PERCENTAGE_THRESHOLD = 0.85F;
  
  private float calculateMediumChildSize(float paramFloat1, float paramFloat2, float paramFloat3) {
    float f1 = Math.max(1.5F * paramFloat3, paramFloat1);
    float f2 = 0.85F * paramFloat2;
    paramFloat1 = f1;
    if (f1 > f2)
      paramFloat1 = Math.max(f2, paramFloat3 * 1.2F); 
    return Math.min(paramFloat2, paramFloat1);
  }
  
  private KeylineState createCenterAlignedKeylineState(int paramInt1, float paramFloat1, float paramFloat2, int paramInt2, float paramFloat3, float paramFloat4, float paramFloat5) {
    float f1 = Math.min(paramFloat4, paramFloat2);
    paramFloat4 = getChildMaskPercentage(f1, paramFloat2, paramFloat1);
    paramFloat1 = getChildMaskPercentage(paramFloat3, paramFloat2, paramFloat1);
    float f2 = paramFloat3 / 2.0F;
    float f4 = paramFloat5 + 0.0F - f2;
    float f6 = f4 + f2;
    float f5 = f1 / 2.0F;
    float f3 = paramFloat2 / 2.0F;
    paramFloat5 = paramInt2 * paramFloat2 + f6;
    KeylineState.Builder builder = (new KeylineState.Builder(paramFloat2, paramInt1)).addAnchorKeyline(f4 - f2 - f5, paramFloat4, f1).addKeyline(f4, paramFloat1, paramFloat3, false).addKeylineRange(f3 + f6, 0.0F, paramFloat2, paramInt2, true);
    builder.addKeyline(f2 + paramFloat5, paramFloat1, paramFloat3, false);
    builder.addAnchorKeyline(paramFloat5 + paramFloat3 + f5, paramFloat4, f1);
    return builder.build();
  }
  
  private KeylineState createLeftAlignedKeylineState(Context paramContext, float paramFloat1, int paramInt1, float paramFloat2, int paramInt2, float paramFloat3, int paramInt3, float paramFloat4) {
    float f1 = Math.min(paramFloat4, paramFloat2);
    float f5 = Math.max(f1, 0.5F * paramFloat3);
    float f4 = getChildMaskPercentage(f5, paramFloat2, paramFloat1);
    float f2 = getChildMaskPercentage(f1, paramFloat2, paramFloat1);
    float f3 = getChildMaskPercentage(paramFloat3, paramFloat2, paramFloat1);
    float f6 = f5 / 2.0F;
    paramFloat1 = paramFloat2 / 2.0F;
    paramFloat4 = paramInt2 * paramFloat2 + 0.0F;
    KeylineState.Builder builder = (new KeylineState.Builder(paramFloat2, paramInt1)).addAnchorKeyline(0.0F - f6, f4, f5).addKeylineRange(paramFloat1, 0.0F, paramFloat2, paramInt2, true);
    paramFloat1 = paramFloat4;
    if (paramInt3 > 0) {
      paramFloat2 = paramFloat3 / 2.0F;
      paramFloat1 = paramFloat4 + paramFloat3;
      builder.addKeyline(paramFloat2 + paramFloat4, f3, paramFloat3, false);
    } 
    builder.addAnchorKeyline(paramFloat1 + CarouselStrategyHelper.getExtraSmallSize(paramContext) / 2.0F, f2, f1);
    return builder.build();
  }
  
  CarouselStrategy.StrategyType getStrategyType() {
    return CarouselStrategy.StrategyType.UNCONTAINED;
  }
  
  public KeylineState onFirstChildMeasuredWithMargins(Carousel paramCarousel, View paramView) {
    int i;
    boolean bool;
    if (paramCarousel.isHorizontal()) {
      i = paramCarousel.getContainerWidth();
    } else {
      i = paramCarousel.getContainerHeight();
    } 
    RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams)paramView.getLayoutParams();
    float f1 = (layoutParams.topMargin + layoutParams.bottomMargin);
    float f2 = paramView.getMeasuredHeight();
    if (paramCarousel.isHorizontal()) {
      f1 = (layoutParams.leftMargin + layoutParams.rightMargin);
      f2 = paramView.getMeasuredWidth();
    } 
    f2 += f1;
    float f4 = CarouselStrategyHelper.getExtraSmallSize(paramView.getContext());
    float f3 = CarouselStrategyHelper.getExtraSmallSize(paramView.getContext()) + f1;
    float f5 = i;
    int j = Math.max(1, (int)Math.floor((f5 / f2)));
    f5 -= j * f2;
    if (paramCarousel.getCarouselAlignment() == 1) {
      f5 /= 2.0F;
      f4 = getSmallItemSizeMin();
      return createCenterAlignedKeylineState(i, f1, f2, j, Math.max(Math.min(3.0F * f5, f2), f4 + f1), f3, f5);
    } 
    if (f5 > 0.0F) {
      bool = true;
    } else {
      bool = false;
    } 
    f4 = calculateMediumChildSize(f4 + f1, f2, f5);
    return createLeftAlignedKeylineState(paramView.getContext(), f1, i, f2, j, f4, bool, f3);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\UncontainedCarouselStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */