package com.google.android.material.carousel;

import android.content.Context;
import android.graphics.PointF;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.animation.Interpolator;
import androidx.recyclerview.widget.LinearSmoothScroller;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.SnapHelper;

public class CarouselSnapHelper extends SnapHelper {
  private static final float HORIZONTAL_SNAP_SPEED = 100.0F;
  
  private static final float VERTICAL_SNAP_SPEED = 50.0F;
  
  private final boolean disableFling;
  
  private RecyclerView recyclerView;
  
  public CarouselSnapHelper() {
    this(true);
  }
  
  public CarouselSnapHelper(boolean paramBoolean) {
    this.disableFling = paramBoolean;
  }
  
  private int[] calculateDistanceToSnap(RecyclerView.LayoutManager paramLayoutManager, View paramView, boolean paramBoolean) {
    if (!(paramLayoutManager instanceof CarouselLayoutManager))
      return new int[] { 0, 0 }; 
    int i = distanceToFirstFocalKeyline(paramView, (CarouselLayoutManager)paramLayoutManager, paramBoolean);
    return paramLayoutManager.canScrollHorizontally() ? new int[] { i, 0 } : (paramLayoutManager.canScrollVertically() ? new int[] { 0, i } : new int[] { 0, 0 });
  }
  
  private int distanceToFirstFocalKeyline(View paramView, CarouselLayoutManager paramCarouselLayoutManager, boolean paramBoolean) {
    return paramCarouselLayoutManager.getOffsetToScrollToPositionForSnap(paramCarouselLayoutManager.getPosition(paramView), paramBoolean);
  }
  
  private View findViewNearestFirstKeyline(RecyclerView.LayoutManager paramLayoutManager) {
    View view;
    int i = paramLayoutManager.getChildCount();
    CarouselLayoutManager carouselLayoutManager3 = null;
    CarouselLayoutManager carouselLayoutManager1 = null;
    CarouselLayoutManager carouselLayoutManager2 = carouselLayoutManager3;
    if (i != 0)
      if (!(paramLayoutManager instanceof CarouselLayoutManager)) {
        carouselLayoutManager2 = carouselLayoutManager3;
      } else {
        carouselLayoutManager3 = (CarouselLayoutManager)paramLayoutManager;
        int j = Integer.MAX_VALUE;
        byte b = 0;
        while (true) {
          carouselLayoutManager2 = carouselLayoutManager1;
          if (b < i) {
            view = paramLayoutManager.getChildAt(b);
            int m = Math.abs(carouselLayoutManager3.getOffsetToScrollToPositionForSnap(paramLayoutManager.getPosition(view), false));
            int k = j;
            if (m < j) {
              View view1 = view;
              k = m;
            } 
            b++;
            j = k;
            continue;
          } 
          break;
        } 
      }  
    return view;
  }
  
  private boolean isForwardFling(RecyclerView.LayoutManager paramLayoutManager, int paramInt1, int paramInt2) {
    boolean bool = paramLayoutManager.canScrollHorizontally();
    boolean bool1 = true;
    boolean bool2 = true;
    if (bool) {
      if (paramInt1 > 0) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if (paramInt2 <= 0)
      bool1 = false; 
    return bool1;
  }
  
  private boolean isReverseLayout(RecyclerView.LayoutManager paramLayoutManager) {
    int i = paramLayoutManager.getItemCount();
    boolean bool1 = paramLayoutManager instanceof RecyclerView.SmoothScroller.ScrollVectorProvider;
    boolean bool = false;
    null = bool;
    if (bool1) {
      PointF pointF = ((RecyclerView.SmoothScroller.ScrollVectorProvider)paramLayoutManager).computeScrollVectorForPosition(i - 1);
      null = bool;
      if (pointF != null) {
        if (pointF.x >= 0.0F) {
          null = bool;
          return (pointF.y < 0.0F) ? true : null;
        } 
      } else {
        return null;
      } 
    } else {
      return null;
    } 
    return true;
  }
  
  public void attachToRecyclerView(RecyclerView paramRecyclerView) {
    super.attachToRecyclerView(paramRecyclerView);
    this.recyclerView = paramRecyclerView;
  }
  
  public int[] calculateDistanceToFinalSnap(RecyclerView.LayoutManager paramLayoutManager, View paramView) {
    return calculateDistanceToSnap(paramLayoutManager, paramView, false);
  }
  
  protected RecyclerView.SmoothScroller createScroller(final RecyclerView.LayoutManager layoutManager) {
    if (layoutManager instanceof RecyclerView.SmoothScroller.ScrollVectorProvider) {
      LinearSmoothScroller linearSmoothScroller = new LinearSmoothScroller(this.recyclerView.getContext()) {
          final CarouselSnapHelper this$0;
          
          final RecyclerView.LayoutManager val$layoutManager;
          
          protected float calculateSpeedPerPixel(DisplayMetrics param1DisplayMetrics) {
            if (layoutManager.canScrollVertically()) {
              float f4 = param1DisplayMetrics.densityDpi;
              float f3 = 50.0F;
              return f3 / f4;
            } 
            float f2 = param1DisplayMetrics.densityDpi;
            float f1 = 100.0F;
            return f1 / f2;
          }
          
          protected void onTargetFound(View param1View, RecyclerView.State param1State, RecyclerView.SmoothScroller.Action param1Action) {
            if (CarouselSnapHelper.this.recyclerView != null) {
              CarouselSnapHelper carouselSnapHelper = CarouselSnapHelper.this;
              int[] arrayOfInt = carouselSnapHelper.calculateDistanceToSnap(carouselSnapHelper.recyclerView.getLayoutManager(), param1View, true);
              int k = arrayOfInt[0];
              int i = arrayOfInt[1];
              int j = calculateTimeForDeceleration(Math.max(Math.abs(k), Math.abs(i)));
              if (j > 0)
                param1Action.update(k, i, j, (Interpolator)this.mDecelerateInterpolator); 
            } 
          }
        };
    } else {
      layoutManager = null;
    } 
    return (RecyclerView.SmoothScroller)layoutManager;
  }
  
  public View findSnapView(RecyclerView.LayoutManager paramLayoutManager) {
    return findViewNearestFirstKeyline(paramLayoutManager);
  }
  
  public int findTargetSnapPosition(RecyclerView.LayoutManager paramLayoutManager, int paramInt1, int paramInt2) {
    if (!this.disableFling)
      return -1; 
    int k = paramLayoutManager.getItemCount();
    if (k == 0)
      return -1; 
    int m = paramLayoutManager.getChildCount();
    View view2 = null;
    byte b = 0;
    int j = Integer.MAX_VALUE;
    int i = Integer.MIN_VALUE;
    View view1 = null;
    while (b < m) {
      int n;
      View view4;
      View view3 = paramLayoutManager.getChildAt(b);
      if (view3 == null) {
        view4 = view2;
        n = j;
      } else {
        int i2 = distanceToFirstFocalKeyline(view3, (CarouselLayoutManager)paramLayoutManager, false);
        View view = view1;
        int i1 = i;
        if (i2 <= 0) {
          view = view1;
          i1 = i;
          if (i2 > i) {
            view = view3;
            i1 = i2;
          } 
        } 
        view4 = view2;
        view1 = view;
        i = i1;
        n = j;
        if (i2 >= 0) {
          view4 = view2;
          view1 = view;
          i = i1;
          n = j;
          if (i2 < j) {
            n = i2;
            i = i1;
            view1 = view;
            view4 = view3;
          } 
        } 
      } 
      b++;
      view2 = view4;
      j = n;
    } 
    boolean bool = isForwardFling(paramLayoutManager, paramInt1, paramInt2);
    if (bool && view2 != null)
      return paramLayoutManager.getPosition(view2); 
    if (!bool && view1 != null)
      return paramLayoutManager.getPosition(view1); 
    if (bool)
      view2 = view1; 
    if (view2 == null)
      return -1; 
    paramInt2 = paramLayoutManager.getPosition(view2);
    if (isReverseLayout(paramLayoutManager) == bool) {
      paramInt1 = -1;
    } else {
      paramInt1 = 1;
    } 
    paramInt1 = paramInt2 + paramInt1;
    return (paramInt1 < 0 || paramInt1 >= k) ? -1 : paramInt1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\CarouselSnapHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */