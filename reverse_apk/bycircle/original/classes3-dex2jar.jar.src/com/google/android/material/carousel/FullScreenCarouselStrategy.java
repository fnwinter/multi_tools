package com.google.android.material.carousel;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

public class FullScreenCarouselStrategy extends CarouselStrategy {
  public KeylineState onFirstChildMeasuredWithMargins(Carousel paramCarousel, View paramView) {
    int i;
    int j;
    int k;
    RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams)paramView.getLayoutParams();
    if (paramCarousel.isHorizontal()) {
      k = paramCarousel.getContainerWidth();
      j = layoutParams.leftMargin;
      i = layoutParams.rightMargin;
    } else {
      k = paramCarousel.getContainerHeight();
      j = layoutParams.topMargin;
      i = layoutParams.bottomMargin;
    } 
    float f1 = (j + i);
    float f2 = k;
    Arrangement arrangement = new Arrangement(0, 0.0F, 0.0F, 0.0F, 0, 0.0F, 0, Math.min(f2 + f1, f2), 1, f2);
    return CarouselStrategyHelper.createLeftAlignedKeylineState(paramView.getContext(), f1, k, arrangement);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\FullScreenCarouselStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */