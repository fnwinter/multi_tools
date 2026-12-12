package com.google.android.material.carousel;

import android.view.View;
import androidx.core.math.MathUtils;
import androidx.recyclerview.widget.RecyclerView;

public class HeroCarouselStrategy extends CarouselStrategy {
  private static final int[] MEDIUM_COUNTS;
  
  private static final int[] SMALL_COUNTS = new int[] { 1 };
  
  private int keylineCount = 0;
  
  static {
    MEDIUM_COUNTS = new int[] { 0, 1 };
  }
  
  public KeylineState onFirstChildMeasuredWithMargins(Carousel paramCarousel, View paramView) {
    Arrangement arrangement1;
    int[] arrayOfInt1;
    int[] arrayOfInt3;
    int i = paramCarousel.getContainerHeight();
    if (paramCarousel.isHorizontal())
      i = paramCarousel.getContainerWidth(); 
    RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams)paramView.getLayoutParams();
    float f1 = (layoutParams.topMargin + layoutParams.bottomMargin);
    float f2 = (paramView.getMeasuredWidth() * 2);
    if (paramCarousel.isHorizontal()) {
      f1 = (layoutParams.leftMargin + layoutParams.rightMargin);
      f2 = (paramView.getMeasuredHeight() * 2);
    } 
    float f5 = getSmallItemSizeMin() + f1;
    float f6 = Math.max(getSmallItemSizeMax() + f1, f5);
    float f3 = i;
    float f4 = Math.min(f2 + f1, f3);
    float f7 = MathUtils.clamp(f2 / 3.0F + f1, f5 + f1, f6 + f1);
    f2 = (f4 + f7) / 2.0F;
    int[] arrayOfInt2 = SMALL_COUNTS;
    if (f3 < 2.0F * f5) {
      arrayOfInt1 = new int[] { 0 };
    } else {
      arrayOfInt1 = arrayOfInt2;
    } 
    int j = (int)Math.max(1.0D, Math.floor(((f3 - CarouselStrategyHelper.maxValue(arrayOfInt2) * f6) / f4)));
    int k = (int)Math.ceil((f3 / f4)) - j + 1;
    int[] arrayOfInt4 = new int[k];
    byte b;
    for (b = 0; b < k; b++)
      arrayOfInt4[b] = j + b; 
    if (paramCarousel.getCarouselAlignment() == 1) {
      b = 1;
    } else {
      b = 0;
    } 
    if (b != 0) {
      arrayOfInt2 = doubleCounts(arrayOfInt1);
    } else {
      arrayOfInt2 = arrayOfInt1;
    } 
    if (b != 0) {
      arrayOfInt3 = doubleCounts(MEDIUM_COUNTS);
    } else {
      arrayOfInt3 = MEDIUM_COUNTS;
    } 
    Arrangement arrangement2 = Arrangement.findLowestCostArrangement(f3, f7, f5, f6, arrayOfInt2, f2, arrayOfInt3, f4, arrayOfInt4);
    this.keylineCount = arrangement2.getItemCount();
    if (arrangement2.getItemCount() > paramCarousel.getItemCount()) {
      arrangement1 = Arrangement.findLowestCostArrangement(f3, f7, f5, f6, arrayOfInt1, f2, MEDIUM_COUNTS, f4, arrayOfInt4);
      b = 0;
    } else {
      arrangement1 = arrangement2;
    } 
    return CarouselStrategyHelper.createKeylineState(paramView.getContext(), f1, i, arrangement1, b);
  }
  
  public boolean shouldRefreshKeylineState(Carousel paramCarousel, int paramInt) {
    // Byte code:
    //   0: aload_1
    //   1: invokeinterface getCarouselAlignment : ()I
    //   6: istore_3
    //   7: iconst_1
    //   8: istore #5
    //   10: iload_3
    //   11: iconst_1
    //   12: if_icmpne -> 68
    //   15: iload_2
    //   16: aload_0
    //   17: getfield keylineCount : I
    //   20: if_icmpge -> 40
    //   23: iload #5
    //   25: istore #4
    //   27: aload_1
    //   28: invokeinterface getItemCount : ()I
    //   33: aload_0
    //   34: getfield keylineCount : I
    //   37: if_icmpge -> 71
    //   40: iload_2
    //   41: aload_0
    //   42: getfield keylineCount : I
    //   45: if_icmplt -> 68
    //   48: aload_1
    //   49: invokeinterface getItemCount : ()I
    //   54: aload_0
    //   55: getfield keylineCount : I
    //   58: if_icmpge -> 68
    //   61: iload #5
    //   63: istore #4
    //   65: goto -> 71
    //   68: iconst_0
    //   69: istore #4
    //   71: iload #4
    //   73: ireturn
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\HeroCarouselStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */