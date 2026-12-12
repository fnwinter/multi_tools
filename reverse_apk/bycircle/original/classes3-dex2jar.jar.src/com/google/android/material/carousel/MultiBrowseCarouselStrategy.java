package com.google.android.material.carousel;

import android.view.View;
import androidx.core.math.MathUtils;
import androidx.recyclerview.widget.RecyclerView;

public final class MultiBrowseCarouselStrategy extends CarouselStrategy {
  private static final int[] MEDIUM_COUNTS;
  
  private static final int[] SMALL_COUNTS = new int[] { 1 };
  
  private int keylineCount = 0;
  
  static {
    MEDIUM_COUNTS = new int[] { 1, 0 };
  }
  
  boolean ensureArrangementFitsItemCount(Arrangement paramArrangement, int paramInt) {
    boolean bool;
    paramInt = paramArrangement.getItemCount() - paramInt;
    if (paramInt > 0 && (paramArrangement.smallCount > 0 || paramArrangement.mediumCount > 1)) {
      bool = true;
    } else {
      bool = false;
    } 
    while (paramInt > 0) {
      if (paramArrangement.smallCount > 0) {
        paramArrangement.smallCount--;
      } else if (paramArrangement.mediumCount > 1) {
        paramArrangement.mediumCount--;
      } 
      paramInt--;
    } 
    return bool;
  }
  
  public KeylineState onFirstChildMeasuredWithMargins(Carousel paramCarousel, View paramView) {
    int i = paramCarousel.getContainerHeight();
    if (paramCarousel.isHorizontal())
      i = paramCarousel.getContainerWidth(); 
    RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams)paramView.getLayoutParams();
    float f1 = (layoutParams.topMargin + layoutParams.bottomMargin);
    float f2 = paramView.getMeasuredHeight();
    if (paramCarousel.isHorizontal()) {
      f1 = (layoutParams.leftMargin + layoutParams.rightMargin);
      f2 = paramView.getMeasuredWidth();
    } 
    float f6 = getSmallItemSizeMin() + f1;
    float f5 = Math.max(getSmallItemSizeMax() + f1, f6);
    float f3 = i;
    float f4 = Math.min(f2 + f1, f3);
    f2 = MathUtils.clamp(f2 / 3.0F + f1, f6 + f1, f5 + f1);
    float f8 = (f4 + f2) / 2.0F;
    int[] arrayOfInt1 = SMALL_COUNTS;
    float f7 = f6 * 2.0F;
    if (f3 <= f7) {
      arrayOfInt1 = new int[1];
      arrayOfInt1[0] = 0;
    } 
    int[] arrayOfInt4 = MEDIUM_COUNTS;
    int[] arrayOfInt3 = arrayOfInt1;
    int[] arrayOfInt2 = arrayOfInt4;
    if (paramCarousel.getCarouselAlignment() == 1) {
      arrayOfInt3 = doubleCounts(arrayOfInt1);
      arrayOfInt2 = doubleCounts(arrayOfInt4);
    } 
    int j = (int)Math.max(1.0D, Math.floor(((f3 - CarouselStrategyHelper.maxValue(arrayOfInt2) * f8 - CarouselStrategyHelper.maxValue(arrayOfInt3) * f5) / f4)));
    int k = (int)Math.ceil((f3 / f4));
    int m = k - j + 1;
    arrayOfInt1 = new int[m];
    for (j = 0; j < m; j++)
      arrayOfInt1[j] = k - j; 
    Arrangement arrangement2 = Arrangement.findLowestCostArrangement(f3, f2, f6, f5, arrayOfInt3, f8, arrayOfInt2, f4, arrayOfInt1);
    this.keylineCount = arrangement2.getItemCount();
    boolean bool2 = ensureArrangementFitsItemCount(arrangement2, paramCarousel.getItemCount());
    boolean bool1 = bool2;
    if (arrangement2.mediumCount == 0) {
      bool1 = bool2;
      if (arrangement2.smallCount == 0) {
        bool1 = bool2;
        if (f3 > f7) {
          arrangement2.smallCount = 1;
          bool1 = true;
        } 
      } 
    } 
    Arrangement arrangement1 = arrangement2;
    if (bool1) {
      m = arrangement2.smallCount;
      k = arrangement2.mediumCount;
      j = arrangement2.largeCount;
      arrangement1 = Arrangement.findLowestCostArrangement(f3, f2, f6, f5, new int[] { m }, f8, new int[] { k }, f4, new int[] { j });
    } 
    return CarouselStrategyHelper.createKeylineState(paramView.getContext(), f1, i, arrangement1, paramCarousel.getCarouselAlignment());
  }
  
  public boolean shouldRefreshKeylineState(Carousel paramCarousel, int paramInt) {
    boolean bool;
    if ((paramInt < this.keylineCount && paramCarousel.getItemCount() >= this.keylineCount) || (paramInt >= this.keylineCount && paramCarousel.getItemCount() < this.keylineCount)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\MultiBrowseCarouselStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */