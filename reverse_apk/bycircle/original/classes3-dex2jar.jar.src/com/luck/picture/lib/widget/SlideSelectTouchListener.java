package com.luck.picture.lib.widget;

import android.content.Context;
import android.content.res.Resources;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import android.widget.OverScroller;
import androidx.core.view.ViewCompat;
import androidx.recyclerview.widget.RecyclerView;

public class SlideSelectTouchListener implements RecyclerView.OnItemTouchListener {
  private boolean isActive;
  
  private int mAutoScrollDistance = (int)((Resources.getSystem().getDisplayMetrics()).density * 56.0F);
  
  private int mBottomBoundFrom;
  
  private int mBottomBoundTo;
  
  private int mEnd;
  
  private int mHeaderViewCount;
  
  private boolean mInBottomSpot;
  
  private boolean mInTopSpot;
  
  private int mLastEnd;
  
  private int mLastStart;
  
  private float mLastX;
  
  private float mLastY;
  
  private int mMaxScrollDistance = 16;
  
  private RecyclerView mRecyclerView;
  
  private boolean mScrollAboveTopRegion = true;
  
  private boolean mScrollBelowTopRegion = true;
  
  private int mScrollDistance;
  
  private final Runnable mScrollRunnable = new Runnable() {
      final SlideSelectTouchListener this$0;
      
      public void run() {
        if (SlideSelectTouchListener.this.mScroller != null && SlideSelectTouchListener.this.mScroller.computeScrollOffset()) {
          SlideSelectTouchListener slideSelectTouchListener = SlideSelectTouchListener.this;
          slideSelectTouchListener.scrollBy(slideSelectTouchListener.mScrollDistance);
          ViewCompat.postOnAnimation((View)SlideSelectTouchListener.this.mRecyclerView, SlideSelectTouchListener.this.mScrollRunnable);
        } 
      }
    };
  
  private OverScroller mScroller;
  
  private OnSlideSelectListener mSelectListener;
  
  private int mStart;
  
  private int mTopBoundFrom;
  
  private int mTopBoundTo;
  
  private int mTouchRegionBottomOffset = 0;
  
  private int mTouchRegionTopOffset = 0;
  
  public SlideSelectTouchListener() {
    reset();
  }
  
  private void changeSelectedRange(RecyclerView paramRecyclerView, float paramFloat1, float paramFloat2) {
    View view = paramRecyclerView.findChildViewUnder(paramFloat1, paramFloat2);
    if (view != null) {
      int i = paramRecyclerView.getChildAdapterPosition(view) - this.mHeaderViewCount;
      if (i != -1 && this.mEnd != i) {
        this.mEnd = i;
        notifySelectRangeChange();
      } 
    } 
  }
  
  private void changeSelectedRange(RecyclerView paramRecyclerView, MotionEvent paramMotionEvent) {
    changeSelectedRange(paramRecyclerView, paramMotionEvent.getX(), paramMotionEvent.getY());
  }
  
  private void initScroller(Context paramContext) {
    if (this.mScroller == null)
      this.mScroller = new OverScroller(paramContext, (Interpolator)new LinearInterpolator()); 
  }
  
  private void notifySelectRangeChange() {
    if (this.mSelectListener == null)
      return; 
    int i = this.mStart;
    if (i != -1) {
      int j = this.mEnd;
      if (j != -1) {
        i = Math.min(i, j);
        j = Math.max(this.mStart, this.mEnd);
        if (i < 0)
          return; 
        int k = this.mLastStart;
        if (k == -1 || this.mLastEnd == -1) {
          if (j - i == 1) {
            this.mSelectListener.onSelectChange(i, i, true);
          } else {
            this.mSelectListener.onSelectChange(i, j, true);
          } 
        } else {
          if (i > k) {
            this.mSelectListener.onSelectChange(k, i - 1, false);
          } else if (i < k) {
            this.mSelectListener.onSelectChange(i, k - 1, true);
          } 
          k = this.mLastEnd;
          if (j > k) {
            this.mSelectListener.onSelectChange(k + 1, j, true);
          } else if (j < k) {
            this.mSelectListener.onSelectChange(j + 1, k, false);
          } 
        } 
        this.mLastStart = i;
        this.mLastEnd = j;
      } 
    } 
  }
  
  private void processAutoScroll(MotionEvent paramMotionEvent) {
    int i = (int)paramMotionEvent.getY();
    int j = this.mTopBoundFrom;
    if (i >= j && i <= this.mTopBoundTo) {
      this.mLastX = paramMotionEvent.getX();
      this.mLastY = paramMotionEvent.getY();
      int k = this.mTopBoundTo;
      float f = k;
      j = this.mTopBoundFrom;
      f = (f - j - i - j) / (k - j);
      this.mScrollDistance = (int)(this.mMaxScrollDistance * f * -1.0F);
      if (!this.mInTopSpot) {
        this.mInTopSpot = true;
        startAutoScroll();
      } 
    } else if (this.mScrollAboveTopRegion && i < j) {
      this.mLastX = paramMotionEvent.getX();
      this.mLastY = paramMotionEvent.getY();
      this.mScrollDistance = this.mMaxScrollDistance * -1;
      if (!this.mInTopSpot) {
        this.mInTopSpot = true;
        startAutoScroll();
      } 
    } else if (i >= this.mBottomBoundFrom && i <= this.mBottomBoundTo) {
      this.mLastX = paramMotionEvent.getX();
      this.mLastY = paramMotionEvent.getY();
      float f = i;
      i = this.mBottomBoundFrom;
      f = (f - i) / (this.mBottomBoundTo - i);
      this.mScrollDistance = (int)(this.mMaxScrollDistance * f);
      if (!this.mInBottomSpot) {
        this.mInBottomSpot = true;
        startAutoScroll();
      } 
    } else if (this.mScrollBelowTopRegion && i > this.mBottomBoundTo) {
      this.mLastX = paramMotionEvent.getX();
      this.mLastY = paramMotionEvent.getY();
      this.mScrollDistance = this.mMaxScrollDistance;
      if (!this.mInTopSpot) {
        this.mInTopSpot = true;
        startAutoScroll();
      } 
    } else {
      this.mInBottomSpot = false;
      this.mInTopSpot = false;
      this.mLastX = Float.MIN_VALUE;
      this.mLastY = Float.MIN_VALUE;
      stopAutoScroll();
    } 
  }
  
  private void reset() {
    setActive(false);
    OnSlideSelectListener onSlideSelectListener = this.mSelectListener;
    if (onSlideSelectListener != null && onSlideSelectListener instanceof OnAdvancedSlideSelectListener)
      ((OnAdvancedSlideSelectListener)onSlideSelectListener).onSelectionFinished(this.mEnd); 
    this.mStart = -1;
    this.mEnd = -1;
    this.mLastStart = -1;
    this.mLastEnd = -1;
    this.mInTopSpot = false;
    this.mInBottomSpot = false;
    this.mLastX = Float.MIN_VALUE;
    this.mLastY = Float.MIN_VALUE;
    stopAutoScroll();
  }
  
  private void scrollBy(int paramInt) {
    if (paramInt > 0) {
      paramInt = Math.min(paramInt, this.mMaxScrollDistance);
    } else {
      paramInt = Math.max(paramInt, -this.mMaxScrollDistance);
    } 
    this.mRecyclerView.scrollBy(0, paramInt);
    float f = this.mLastX;
    if (f != Float.MIN_VALUE) {
      float f1 = this.mLastY;
      if (f1 != Float.MIN_VALUE)
        changeSelectedRange(this.mRecyclerView, f, f1); 
    } 
  }
  
  public boolean onInterceptTouchEvent(RecyclerView paramRecyclerView, MotionEvent paramMotionEvent) {
    if (!this.isActive || paramRecyclerView.getAdapter() == null || paramRecyclerView.getAdapter().getItemCount() == 0)
      return false; 
    int i = paramMotionEvent.getAction();
    if (i == 0 || i == 5)
      reset(); 
    this.mRecyclerView = paramRecyclerView;
    i = paramRecyclerView.getHeight();
    int k = this.mTouchRegionTopOffset;
    this.mTopBoundFrom = k;
    int j = this.mAutoScrollDistance;
    this.mTopBoundTo = k + j;
    k = this.mTouchRegionBottomOffset;
    this.mBottomBoundFrom = i + k - j;
    this.mBottomBoundTo = i + k;
    return true;
  }
  
  public void onRequestDisallowInterceptTouchEvent(boolean paramBoolean) {}
  
  public void onTouchEvent(RecyclerView paramRecyclerView, MotionEvent paramMotionEvent) {
    if (!this.isActive) {
      reset();
      return;
    } 
    int i = paramMotionEvent.getAction();
    if (i != 1)
      if (i != 2) {
        if (i != 3 && i != 6)
          return; 
      } else {
        if (!this.mInTopSpot && !this.mInBottomSpot)
          changeSelectedRange(paramRecyclerView, paramMotionEvent); 
        processAutoScroll(paramMotionEvent);
        return;
      }  
    reset();
  }
  
  public void setActive(boolean paramBoolean) {
    this.isActive = paramBoolean;
  }
  
  public SlideSelectTouchListener setRecyclerViewHeaderCount(int paramInt) {
    this.mHeaderViewCount = paramInt;
    return this;
  }
  
  public void startAutoScroll() {
    RecyclerView recyclerView = this.mRecyclerView;
    if (recyclerView == null)
      return; 
    initScroller(recyclerView.getContext());
    if (this.mScroller.isFinished()) {
      this.mRecyclerView.removeCallbacks(this.mScrollRunnable);
      OverScroller overScroller = this.mScroller;
      overScroller.startScroll(0, overScroller.getCurrY(), 0, 5000, 100000);
      ViewCompat.postOnAnimation((View)this.mRecyclerView, this.mScrollRunnable);
    } 
  }
  
  public void startSlideSelection(int paramInt) {
    setActive(true);
    this.mStart = paramInt;
    this.mEnd = paramInt;
    this.mLastStart = paramInt;
    this.mLastEnd = paramInt;
    OnSlideSelectListener onSlideSelectListener = this.mSelectListener;
    if (onSlideSelectListener != null && onSlideSelectListener instanceof OnAdvancedSlideSelectListener)
      ((OnAdvancedSlideSelectListener)onSlideSelectListener).onSelectionStarted(paramInt); 
  }
  
  public void stopAutoScroll() {
    try {
      OverScroller overScroller = this.mScroller;
      if (overScroller != null && !overScroller.isFinished()) {
        this.mRecyclerView.removeCallbacks(this.mScrollRunnable);
        this.mScroller.abortAnimation();
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public SlideSelectTouchListener withBottomOffset(int paramInt) {
    this.mTouchRegionBottomOffset = paramInt;
    return this;
  }
  
  public SlideSelectTouchListener withMaxScrollDistance(int paramInt) {
    this.mMaxScrollDistance = paramInt;
    return this;
  }
  
  public SlideSelectTouchListener withScrollAboveTopRegion(boolean paramBoolean) {
    this.mScrollAboveTopRegion = paramBoolean;
    return this;
  }
  
  public SlideSelectTouchListener withScrollBelowTopRegion(boolean paramBoolean) {
    this.mScrollBelowTopRegion = paramBoolean;
    return this;
  }
  
  public SlideSelectTouchListener withSelectListener(OnSlideSelectListener paramOnSlideSelectListener) {
    this.mSelectListener = paramOnSlideSelectListener;
    return this;
  }
  
  public SlideSelectTouchListener withTopOffset(int paramInt) {
    this.mTouchRegionTopOffset = paramInt;
    return this;
  }
  
  public SlideSelectTouchListener withTouchRegion(int paramInt) {
    this.mAutoScrollDistance = paramInt;
    return this;
  }
  
  public static interface OnAdvancedSlideSelectListener extends OnSlideSelectListener {
    void onSelectionFinished(int param1Int);
    
    void onSelectionStarted(int param1Int);
  }
  
  public static interface OnSlideSelectListener {
    void onSelectChange(int param1Int1, int param1Int2, boolean param1Boolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\SlideSelectTouchListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */