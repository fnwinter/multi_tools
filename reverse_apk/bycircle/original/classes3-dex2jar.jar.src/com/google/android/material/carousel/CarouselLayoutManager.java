package com.google.android.material.carousel;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import androidx.core.graphics.ColorUtils;
import androidx.core.math.MathUtils;
import androidx.core.util.Preconditions;
import androidx.recyclerview.R;
import androidx.recyclerview.widget.LinearSmoothScroller;
import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

public class CarouselLayoutManager extends RecyclerView.LayoutManager implements Carousel, RecyclerView.SmoothScroller.ScrollVectorProvider {
  public static final int ALIGNMENT_CENTER = 1;
  
  public static final int ALIGNMENT_START = 0;
  
  public static final int HORIZONTAL = 0;
  
  private static final String TAG = "CarouselLayoutManager";
  
  public static final int VERTICAL = 1;
  
  private int carouselAlignment = 0;
  
  private CarouselStrategy carouselStrategy;
  
  private int currentEstimatedPosition = -1;
  
  private int currentFillStartPosition = 0;
  
  private KeylineState currentKeylineState;
  
  private final DebugItemDecoration debugItemDecoration = new DebugItemDecoration();
  
  private boolean isDebuggingEnabled = false;
  
  private KeylineStateList keylineStateList;
  
  private Map<Integer, KeylineState> keylineStatePositionMap;
  
  private int lastItemCount;
  
  int maxScroll;
  
  int minScroll;
  
  private CarouselOrientationHelper orientationHelper;
  
  private final View.OnLayoutChangeListener recyclerViewSizeChangeListener = new CarouselLayoutManager$$ExternalSyntheticLambda1(this);
  
  int scrollOffset;
  
  public CarouselLayoutManager() {
    this(new MultiBrowseCarouselStrategy());
  }
  
  public CarouselLayoutManager(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    setCarouselStrategy(new MultiBrowseCarouselStrategy());
    setCarouselAttributes(paramContext, paramAttributeSet);
  }
  
  public CarouselLayoutManager(CarouselStrategy paramCarouselStrategy) {
    this(paramCarouselStrategy, 0);
  }
  
  public CarouselLayoutManager(CarouselStrategy paramCarouselStrategy, int paramInt) {
    setCarouselStrategy(paramCarouselStrategy);
    setOrientation(paramInt);
  }
  
  private void addAndLayoutView(View paramView, int paramInt, ChildCalculations paramChildCalculations) {
    float f = this.currentKeylineState.getItemSize() / 2.0F;
    addView(paramView, paramInt);
    measureChildWithMargins(paramView, 0, 0);
    int i = (int)(paramChildCalculations.offsetCenter - f);
    paramInt = (int)(paramChildCalculations.offsetCenter + f);
    this.orientationHelper.layoutDecoratedWithMargins(paramView, i, paramInt);
    updateChildMaskForLocation(paramView, paramChildCalculations.center, paramChildCalculations.range);
  }
  
  private float addEnd(float paramFloat1, float paramFloat2) {
    if (isLayoutRtl()) {
      paramFloat1 -= paramFloat2;
    } else {
      paramFloat1 += paramFloat2;
    } 
    return paramFloat1;
  }
  
  private float addStart(float paramFloat1, float paramFloat2) {
    if (isLayoutRtl()) {
      paramFloat1 += paramFloat2;
    } else {
      paramFloat1 -= paramFloat2;
    } 
    return paramFloat1;
  }
  
  private void addViewAtPosition(RecyclerView.Recycler paramRecycler, int paramInt1, int paramInt2) {
    if (paramInt1 >= 0 && paramInt1 < getItemCount()) {
      ChildCalculations childCalculations = makeChildCalculations(paramRecycler, calculateChildStartForFill(paramInt1), paramInt1);
      addAndLayoutView(childCalculations.child, paramInt2, childCalculations);
    } 
  }
  
  private void addViewsEnd(RecyclerView.Recycler paramRecycler, RecyclerView.State paramState, int paramInt) {
    float f = calculateChildStartForFill(paramInt);
    while (paramInt < paramState.getItemCount()) {
      float f1 = addEnd(f, this.currentKeylineState.getItemSize() / 2.0F);
      KeylineRange keylineRange = getSurroundingKeylineRange(this.currentKeylineState.getKeylines(), f1, false);
      float f2 = calculateChildOffsetCenterForLocation(f1, keylineRange);
      if (isLocOffsetOutOfFillBoundsEnd(f2, keylineRange))
        break; 
      f = addEnd(f, this.currentKeylineState.getItemSize());
      if (!isLocOffsetOutOfFillBoundsStart(f2, keylineRange)) {
        View view = paramRecycler.getViewForPosition(paramInt);
        addAndLayoutView(view, -1, new ChildCalculations(view, f1, f2, keylineRange));
      } 
      paramInt++;
    } 
  }
  
  private void addViewsStart(RecyclerView.Recycler paramRecycler, int paramInt) {
    float f = calculateChildStartForFill(paramInt);
    while (paramInt >= 0) {
      float f1 = addEnd(f, this.currentKeylineState.getItemSize() / 2.0F);
      KeylineRange keylineRange = getSurroundingKeylineRange(this.currentKeylineState.getKeylines(), f1, false);
      float f2 = calculateChildOffsetCenterForLocation(f1, keylineRange);
      if (isLocOffsetOutOfFillBoundsStart(f2, keylineRange))
        break; 
      f = addStart(f, this.currentKeylineState.getItemSize());
      if (!isLocOffsetOutOfFillBoundsEnd(f2, keylineRange)) {
        View view = paramRecycler.getViewForPosition(paramInt);
        addAndLayoutView(view, 0, new ChildCalculations(view, f1, f2, keylineRange));
      } 
      paramInt--;
    } 
  }
  
  private float calculateChildOffsetCenterForLocation(float paramFloat, KeylineRange paramKeylineRange) {
    float f = AnimationUtils.lerp(paramKeylineRange.leftOrTop.locOffset, paramKeylineRange.rightOrBottom.locOffset, paramKeylineRange.leftOrTop.loc, paramKeylineRange.rightOrBottom.loc, paramFloat);
    if (paramKeylineRange.rightOrBottom != this.currentKeylineState.getFirstKeyline()) {
      float f1 = f;
      return (paramKeylineRange.leftOrTop == this.currentKeylineState.getLastKeyline()) ? (f + (paramFloat - paramKeylineRange.rightOrBottom.loc) * (1.0F - paramKeylineRange.rightOrBottom.mask)) : f1;
    } 
    return f + (paramFloat - paramKeylineRange.rightOrBottom.loc) * (1.0F - paramKeylineRange.rightOrBottom.mask);
  }
  
  private float calculateChildStartForFill(int paramInt) {
    return addEnd((getParentStart() - this.scrollOffset), this.currentKeylineState.getItemSize() * paramInt);
  }
  
  private int calculateEndScroll(RecyclerView.State paramState, KeylineStateList paramKeylineStateList) {
    KeylineState keylineState;
    float f1;
    KeylineState.Keyline keyline;
    boolean bool = isLayoutRtl();
    if (bool) {
      keylineState = paramKeylineStateList.getStartState();
    } else {
      keylineState = keylineState.getEndState();
    } 
    if (bool) {
      keyline = keylineState.getFirstFocalKeyline();
    } else {
      keyline = keylineState.getLastFocalKeyline();
    } 
    int j = paramState.getItemCount();
    int i = 1;
    float f3 = (j - 1);
    float f2 = keylineState.getItemSize();
    if (bool) {
      f1 = -1.0F;
    } else {
      f1 = 1.0F;
    } 
    float f4 = keyline.loc;
    float f5 = getParentStart();
    if (bool)
      i = -1; 
    i = (int)(f3 * f2 * f1 - f4 - f5 + i * keyline.maskedItemSize / 2.0F);
    if (bool) {
      i = Math.min(0, i);
    } else {
      i = Math.max(0, i);
    } 
    return i;
  }
  
  private static int calculateShouldScrollBy(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int i = paramInt2 + paramInt1;
    return (i < paramInt3) ? (paramInt3 - paramInt2) : ((i > paramInt4) ? (paramInt4 - paramInt2) : paramInt1);
  }
  
  private int calculateStartScroll(KeylineStateList paramKeylineStateList) {
    KeylineState keylineState;
    KeylineState.Keyline keyline;
    boolean bool = isLayoutRtl();
    if (bool) {
      keylineState = paramKeylineStateList.getEndState();
    } else {
      keylineState = keylineState.getStartState();
    } 
    if (bool) {
      keyline = keylineState.getLastFocalKeyline();
    } else {
      keyline = keylineState.getFirstFocalKeyline();
    } 
    float f = addStart(keyline.loc, keylineState.getItemSize() / 2.0F);
    return (int)(getParentStart() - f);
  }
  
  private int convertFocusDirectionToLayoutDirection(int paramInt) {
    int j = getOrientation();
    int i = -1;
    boolean bool = true;
    if (paramInt != 1) {
      if (paramInt != 2) {
        if (paramInt != 17) {
          if (paramInt != 33) {
            if (paramInt != 66) {
              if (paramInt != 130) {
                Log.d("CarouselLayoutManager", "Unknown focus request:" + paramInt);
                return Integer.MIN_VALUE;
              } 
              if (j == 1) {
                paramInt = bool;
              } else {
                paramInt = Integer.MIN_VALUE;
              } 
              return paramInt;
            } 
            if (j == 0) {
              if (!isLayoutRtl())
                i = 1; 
              return i;
            } 
            return Integer.MIN_VALUE;
          } 
          if (j != 1)
            i = Integer.MIN_VALUE; 
          return i;
        } 
        if (j == 0) {
          if (isLayoutRtl())
            i = 1; 
          return i;
        } 
        return Integer.MIN_VALUE;
      } 
      return 1;
    } 
    return -1;
  }
  
  private void fill(RecyclerView.Recycler paramRecycler, RecyclerView.State paramState) {
    removeAndRecycleOutOfBoundsViews(paramRecycler);
    if (getChildCount() == 0) {
      addViewsStart(paramRecycler, this.currentFillStartPosition - 1);
      addViewsEnd(paramRecycler, paramState, this.currentFillStartPosition);
    } else {
      int j = getPosition(getChildAt(0));
      int i = getPosition(getChildAt(getChildCount() - 1));
      addViewsStart(paramRecycler, j - 1);
      addViewsEnd(paramRecycler, paramState, i + 1);
    } 
    validateChildOrderIfDebugging();
  }
  
  private View getChildClosestToEnd() {
    int i;
    if (isLayoutRtl()) {
      i = 0;
    } else {
      i = getChildCount() - 1;
    } 
    return getChildAt(i);
  }
  
  private View getChildClosestToStart() {
    boolean bool;
    if (isLayoutRtl()) {
      bool = getChildCount() - 1;
    } else {
      bool = false;
    } 
    return getChildAt(bool);
  }
  
  private int getContainerSize() {
    return isHorizontal() ? getContainerWidth() : getContainerHeight();
  }
  
  private float getDecoratedCenterWithMargins(View paramView) {
    Rect rect = new Rect();
    super.getDecoratedBoundsWithMargins(paramView, rect);
    if (isHorizontal()) {
      int j = rect.centerX();
      return j;
    } 
    int i = rect.centerY();
    return i;
  }
  
  private int getItemMargins() {
    if (getChildCount() > 0) {
      RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams)getChildAt(0).getLayoutParams();
      if (this.orientationHelper.orientation == 0) {
        int k = layoutParams.leftMargin;
        int m = layoutParams.rightMargin;
        return k + m;
      } 
      int i = layoutParams.topMargin;
      int j = layoutParams.bottomMargin;
      return i + j;
    } 
    return 0;
  }
  
  private KeylineState getKeylineStartingState(KeylineStateList paramKeylineStateList) {
    KeylineState keylineState;
    if (isLayoutRtl()) {
      keylineState = paramKeylineStateList.getEndState();
    } else {
      keylineState = keylineState.getStartState();
    } 
    return keylineState;
  }
  
  private KeylineState getKeylineStateForPosition(int paramInt) {
    Map<Integer, KeylineState> map = this.keylineStatePositionMap;
    if (map != null) {
      KeylineState keylineState = map.get(Integer.valueOf(MathUtils.clamp(paramInt, 0, Math.max(0, getItemCount() - 1))));
      if (keylineState != null)
        return keylineState; 
    } 
    return this.keylineStateList.getDefaultState();
  }
  
  private int getLeftOrTopPaddingForKeylineShift() {
    return getClipToPadding() ? 0 : ((getOrientation() == 1) ? getPaddingTop() : getPaddingLeft());
  }
  
  private float getMaskedItemSizeForLocOffset(float paramFloat, KeylineRange paramKeylineRange) {
    return AnimationUtils.lerp(paramKeylineRange.leftOrTop.maskedItemSize, paramKeylineRange.rightOrBottom.maskedItemSize, paramKeylineRange.leftOrTop.locOffset, paramKeylineRange.rightOrBottom.locOffset, paramFloat);
  }
  
  private int getParentBottom() {
    return this.orientationHelper.getParentBottom();
  }
  
  private int getParentLeft() {
    return this.orientationHelper.getParentLeft();
  }
  
  private int getParentRight() {
    return this.orientationHelper.getParentRight();
  }
  
  private int getParentStart() {
    return this.orientationHelper.getParentStart();
  }
  
  private int getParentTop() {
    return this.orientationHelper.getParentTop();
  }
  
  private int getRightOrBottomPaddingForKeylineShift() {
    return getClipToPadding() ? 0 : ((getOrientation() == 1) ? getPaddingBottom() : getPaddingRight());
  }
  
  private int getScrollOffsetForPosition(int paramInt, KeylineState paramKeylineState) {
    return isLayoutRtl() ? (int)(getContainerSize() - (paramKeylineState.getLastFocalKeyline()).loc - paramInt * paramKeylineState.getItemSize() - paramKeylineState.getItemSize() / 2.0F) : (int)(paramInt * paramKeylineState.getItemSize() - (paramKeylineState.getFirstFocalKeyline()).loc + paramKeylineState.getItemSize() / 2.0F);
  }
  
  private int getSmallestScrollOffsetToFocalKeyline(int paramInt, KeylineState paramKeylineState) {
    Iterator<KeylineState.Keyline> iterator = paramKeylineState.getFocalKeylines().iterator();
    int i = Integer.MAX_VALUE;
    while (iterator.hasNext()) {
      int j;
      KeylineState.Keyline keyline = iterator.next();
      float f = paramInt * paramKeylineState.getItemSize() + paramKeylineState.getItemSize() / 2.0F;
      if (isLayoutRtl()) {
        j = (int)(getContainerSize() - keyline.loc - f);
      } else {
        j = (int)(f - keyline.loc);
      } 
      j -= this.scrollOffset;
      if (Math.abs(i) > Math.abs(j))
        i = j; 
    } 
    return i;
  }
  
  private static KeylineRange getSurroundingKeylineRange(List<KeylineState.Keyline> paramList, float paramFloat, boolean paramBoolean) {
    float f4 = Float.MAX_VALUE;
    byte b5 = -1;
    byte b4 = -1;
    byte b3 = b4;
    byte b2 = b3;
    float f1 = -3.4028235E38F;
    byte b1 = 0;
    float f3 = Float.MAX_VALUE;
    float f2 = Float.MAX_VALUE;
    while (b1 < paramList.size()) {
      float f5;
      KeylineState.Keyline keyline = paramList.get(b1);
      if (paramBoolean) {
        f5 = keyline.locOffset;
      } else {
        f5 = keyline.loc;
      } 
      float f8 = Math.abs(f5 - paramFloat);
      float f6 = f4;
      byte b6 = b5;
      if (f5 <= paramFloat) {
        f6 = f4;
        b6 = b5;
        if (f8 <= f4) {
          b6 = b1;
          f6 = f8;
        } 
      } 
      float f7 = f3;
      byte b7 = b3;
      if (f5 > paramFloat) {
        f7 = f3;
        b7 = b3;
        if (f8 <= f3) {
          b7 = b1;
          f7 = f8;
        } 
      } 
      f8 = f2;
      if (f5 <= f2) {
        b4 = b1;
        f8 = f5;
      } 
      float f9 = f1;
      if (f5 > f1) {
        b2 = b1;
        f9 = f5;
      } 
      b1++;
      f4 = f6;
      f3 = f7;
      f2 = f8;
      f1 = f9;
      b5 = b6;
      b3 = b7;
    } 
    b1 = b5;
    if (b5 == -1)
      b1 = b4; 
    b4 = b3;
    if (b3 == -1)
      b4 = b2; 
    return new KeylineRange(paramList.get(b1), paramList.get(b4));
  }
  
  private boolean isLocOffsetOutOfFillBoundsEnd(float paramFloat, KeylineRange paramKeylineRange) {
    paramFloat = addStart(paramFloat, getMaskedItemSizeForLocOffset(paramFloat, paramKeylineRange) / 2.0F);
    boolean bool1 = isLayoutRtl();
    boolean bool = true;
    if (bool1 ? (paramFloat < 0.0F) : (paramFloat > getContainerSize()))
      bool = false; 
    return bool;
  }
  
  private boolean isLocOffsetOutOfFillBoundsStart(float paramFloat, KeylineRange paramKeylineRange) {
    paramFloat = addEnd(paramFloat, getMaskedItemSizeForLocOffset(paramFloat, paramKeylineRange) / 2.0F);
    boolean bool1 = isLayoutRtl();
    boolean bool = true;
    if (bool1 ? (paramFloat > getContainerSize()) : (paramFloat < 0.0F))
      bool = false; 
    return bool;
  }
  
  private void logChildrenIfDebugging() {
    if (!this.isDebuggingEnabled)
      return; 
    if (Log.isLoggable("CarouselLayoutManager", 3)) {
      Log.d("CarouselLayoutManager", "internal representation of views on the screen");
      for (byte b = 0; b < getChildCount(); b++) {
        View view = getChildAt(b);
        float f = getDecoratedCenterWithMargins(view);
        Log.d("CarouselLayoutManager", "item position " + getPosition(view) + ", center:" + f + ", child index:" + b);
      } 
      Log.d("CarouselLayoutManager", "==============");
    } 
  }
  
  private ChildCalculations makeChildCalculations(RecyclerView.Recycler paramRecycler, float paramFloat, int paramInt) {
    View view = paramRecycler.getViewForPosition(paramInt);
    measureChildWithMargins(view, 0, 0);
    paramFloat = addEnd(paramFloat, this.currentKeylineState.getItemSize() / 2.0F);
    KeylineRange keylineRange = getSurroundingKeylineRange(this.currentKeylineState.getKeylines(), paramFloat, false);
    return new ChildCalculations(view, paramFloat, calculateChildOffsetCenterForLocation(paramFloat, keylineRange), keylineRange);
  }
  
  private float offsetChild(View paramView, float paramFloat1, float paramFloat2, Rect paramRect) {
    paramFloat1 = addEnd(paramFloat1, paramFloat2);
    KeylineRange keylineRange = getSurroundingKeylineRange(this.currentKeylineState.getKeylines(), paramFloat1, false);
    float f = calculateChildOffsetCenterForLocation(paramFloat1, keylineRange);
    super.getDecoratedBoundsWithMargins(paramView, paramRect);
    updateChildMaskForLocation(paramView, paramFloat1, keylineRange);
    this.orientationHelper.offsetChild(paramView, paramRect, paramFloat2, f);
    return f;
  }
  
  private void recalculateKeylineStateList(RecyclerView.Recycler paramRecycler) {
    View view = paramRecycler.getViewForPosition(0);
    measureChildWithMargins(view, 0, 0);
    KeylineState keylineState2 = this.carouselStrategy.onFirstChildMeasuredWithMargins(this, view);
    KeylineState keylineState1 = keylineState2;
    if (isLayoutRtl())
      keylineState1 = KeylineState.reverse(keylineState2, getContainerSize()); 
    this.keylineStateList = KeylineStateList.from(this, keylineState1, getItemMargins(), getLeftOrTopPaddingForKeylineShift(), getRightOrBottomPaddingForKeylineShift(), this.carouselStrategy.getStrategyType());
  }
  
  private void refreshKeylineState() {
    this.keylineStateList = null;
    requestLayout();
  }
  
  private void removeAndRecycleOutOfBoundsViews(RecyclerView.Recycler paramRecycler) {
    while (getChildCount() > 0) {
      View view = getChildAt(0);
      float f = getDecoratedCenterWithMargins(view);
      if (isLocOffsetOutOfFillBoundsStart(f, getSurroundingKeylineRange(this.currentKeylineState.getKeylines(), f, true)))
        removeAndRecycleView(view, paramRecycler); 
    } 
    while (getChildCount() - 1 >= 0) {
      View view = getChildAt(getChildCount() - 1);
      float f = getDecoratedCenterWithMargins(view);
      if (isLocOffsetOutOfFillBoundsEnd(f, getSurroundingKeylineRange(this.currentKeylineState.getKeylines(), f, true)))
        removeAndRecycleView(view, paramRecycler); 
    } 
  }
  
  private int scrollBy(int paramInt, RecyclerView.Recycler paramRecycler, RecyclerView.State paramState) {
    float f1;
    int i = getChildCount();
    boolean bool = false;
    if (i == 0 || paramInt == 0)
      return 0; 
    if (this.keylineStateList == null)
      recalculateKeylineStateList(paramRecycler); 
    if (getItemCount() <= getKeylineStartingState(this.keylineStateList).getTotalVisibleFocalItems())
      return 0; 
    i = calculateShouldScrollBy(paramInt, this.scrollOffset, this.minScroll, this.maxScroll);
    this.scrollOffset += i;
    updateCurrentKeylineStateForScrollOffset(this.keylineStateList);
    float f4 = this.currentKeylineState.getItemSize() / 2.0F;
    float f3 = calculateChildStartForFill(getPosition(getChildAt(0)));
    Rect rect = new Rect();
    if (isLayoutRtl()) {
      f1 = (this.currentKeylineState.getLastFocalKeyline()).locOffset;
    } else {
      f1 = (this.currentKeylineState.getFirstFocalKeyline()).locOffset;
    } 
    float f2 = Float.MAX_VALUE;
    paramInt = bool;
    while (paramInt < getChildCount()) {
      View view = getChildAt(paramInt);
      float f6 = Math.abs(f1 - offsetChild(view, f3, f4, rect));
      float f5 = f2;
      if (view != null) {
        f5 = f2;
        if (f6 < f2) {
          this.currentEstimatedPosition = getPosition(view);
          f5 = f6;
        } 
      } 
      f3 = addEnd(f3, this.currentKeylineState.getItemSize());
      paramInt++;
      f2 = f5;
    } 
    fill(paramRecycler, paramState);
    return i;
  }
  
  private void scrollBy(RecyclerView paramRecyclerView, int paramInt) {
    if (isHorizontal()) {
      paramRecyclerView.scrollBy(paramInt, 0);
    } else {
      paramRecyclerView.scrollBy(0, paramInt);
    } 
  }
  
  private void setCarouselAttributes(Context paramContext, AttributeSet paramAttributeSet) {
    if (paramAttributeSet != null) {
      TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.Carousel);
      setCarouselAlignment(typedArray.getInt(R.styleable.Carousel_carousel_alignment, 0));
      setOrientation(typedArray.getInt(R.styleable.RecyclerView_android_orientation, 0));
      typedArray.recycle();
    } 
  }
  
  private void updateChildMaskForLocation(View paramView, float paramFloat, KeylineRange paramKeylineRange) {
    if (!(paramView instanceof Maskable))
      return; 
    float f4 = AnimationUtils.lerp(paramKeylineRange.leftOrTop.mask, paramKeylineRange.rightOrBottom.mask, paramKeylineRange.leftOrTop.loc, paramKeylineRange.rightOrBottom.loc, paramFloat);
    float f2 = paramView.getHeight();
    float f1 = paramView.getWidth();
    float f3 = AnimationUtils.lerp(0.0F, f1 / 2.0F, 0.0F, 1.0F, f4);
    f4 = AnimationUtils.lerp(0.0F, f2 / 2.0F, 0.0F, 1.0F, f4);
    RectF rectF2 = this.orientationHelper.getMaskRect(f2, f1, f4, f3);
    paramFloat = calculateChildOffsetCenterForLocation(paramFloat, paramKeylineRange);
    f2 = rectF2.height() / 2.0F;
    f1 = rectF2.height() / 2.0F;
    RectF rectF1 = new RectF(paramFloat - rectF2.width() / 2.0F, paramFloat - f2, paramFloat + rectF2.width() / 2.0F, f1 + paramFloat);
    RectF rectF3 = new RectF(getParentLeft(), getParentTop(), getParentRight(), getParentBottom());
    if (this.carouselStrategy.getStrategyType() == CarouselStrategy.StrategyType.CONTAINED)
      this.orientationHelper.containMaskWithinBounds(rectF2, rectF1, rectF3); 
    this.orientationHelper.moveMaskOnEdgeOutsideBounds(rectF2, rectF1, rectF3);
    ((Maskable)paramView).setMaskRectF(rectF2);
  }
  
  private void updateCurrentKeylineStateForScrollOffset(KeylineStateList paramKeylineStateList) {
    int i = this.maxScroll;
    int j = this.minScroll;
    if (i <= j) {
      this.currentKeylineState = getKeylineStartingState(paramKeylineStateList);
    } else {
      this.currentKeylineState = paramKeylineStateList.getShiftedState(this.scrollOffset, j, i);
    } 
    this.debugItemDecoration.setKeylines(this.currentKeylineState.getKeylines());
  }
  
  private void updateItemCount() {
    int i = getItemCount();
    int j = this.lastItemCount;
    if (i != j && this.keylineStateList != null) {
      if (this.carouselStrategy.shouldRefreshKeylineState(this, j))
        refreshKeylineState(); 
      this.lastItemCount = i;
    } 
  }
  
  private void validateChildOrderIfDebugging() {
    if (this.isDebuggingEnabled && getChildCount() >= 1) {
      int i = 0;
      while (i < getChildCount() - 1) {
        int k = getPosition(getChildAt(i));
        int j = i + 1;
        int m = getPosition(getChildAt(j));
        if (k <= m) {
          i = j;
          continue;
        } 
        logChildrenIfDebugging();
        throw new IllegalStateException("Detected invalid child order. Child at index [" + i + "] had adapter position [" + k + "] and child at index [" + j + "] had adapter position [" + m + "].");
      } 
    } 
  }
  
  int calculateScrollDeltaToMakePositionVisible(int paramInt) {
    float f = getScrollOffsetForPosition(paramInt, getKeylineStateForPosition(paramInt));
    return (int)(this.scrollOffset - f);
  }
  
  public boolean canScrollHorizontally() {
    return isHorizontal();
  }
  
  public boolean canScrollVertically() {
    return isHorizontal() ^ true;
  }
  
  public int computeHorizontalScrollExtent(RecyclerView.State paramState) {
    if (getChildCount() == 0 || this.keylineStateList == null || getItemCount() <= 1)
      return 0; 
    float f = this.keylineStateList.getDefaultState().getItemSize() / computeHorizontalScrollRange(paramState);
    return (int)(getWidth() * f);
  }
  
  public int computeHorizontalScrollOffset(RecyclerView.State paramState) {
    return this.scrollOffset;
  }
  
  public int computeHorizontalScrollRange(RecyclerView.State paramState) {
    return this.maxScroll - this.minScroll;
  }
  
  public PointF computeScrollVectorForPosition(int paramInt) {
    if (this.keylineStateList == null)
      return null; 
    paramInt = getOffsetToScrollToPosition(paramInt, getKeylineStateForPosition(paramInt));
    return isHorizontal() ? new PointF(paramInt, 0.0F) : new PointF(0.0F, paramInt);
  }
  
  public int computeVerticalScrollExtent(RecyclerView.State paramState) {
    if (getChildCount() == 0 || this.keylineStateList == null || getItemCount() <= 1)
      return 0; 
    float f = this.keylineStateList.getDefaultState().getItemSize() / computeVerticalScrollRange(paramState);
    return (int)(getHeight() * f);
  }
  
  public int computeVerticalScrollOffset(RecyclerView.State paramState) {
    return this.scrollOffset;
  }
  
  public int computeVerticalScrollRange(RecyclerView.State paramState) {
    return this.maxScroll - this.minScroll;
  }
  
  public RecyclerView.LayoutParams generateDefaultLayoutParams() {
    return new RecyclerView.LayoutParams(-2, -2);
  }
  
  public int getCarouselAlignment() {
    return this.carouselAlignment;
  }
  
  public int getContainerHeight() {
    return getHeight();
  }
  
  public int getContainerWidth() {
    return getWidth();
  }
  
  public void getDecoratedBoundsWithMargins(View paramView, Rect paramRect) {
    super.getDecoratedBoundsWithMargins(paramView, paramRect);
    float f1 = paramRect.centerY();
    if (isHorizontal())
      f1 = paramRect.centerX(); 
    float f3 = getMaskedItemSizeForLocOffset(f1, getSurroundingKeylineRange(this.currentKeylineState.getKeylines(), f1, true));
    boolean bool = isHorizontal();
    float f2 = 0.0F;
    if (bool) {
      f1 = (paramRect.width() - f3) / 2.0F;
    } else {
      f1 = 0.0F;
    } 
    if (!isHorizontal())
      f2 = (paramRect.height() - f3) / 2.0F; 
    paramRect.set((int)(paramRect.left + f1), (int)(paramRect.top + f2), (int)(paramRect.right - f1), (int)(paramRect.bottom - f2));
  }
  
  int getOffsetToScrollToPosition(int paramInt, KeylineState paramKeylineState) {
    return getScrollOffsetForPosition(paramInt, paramKeylineState) - this.scrollOffset;
  }
  
  int getOffsetToScrollToPositionForSnap(int paramInt, boolean paramBoolean) {
    int i = getOffsetToScrollToPosition(paramInt, this.keylineStateList.getShiftedState(this.scrollOffset, this.minScroll, this.maxScroll, true));
    if (this.keylineStatePositionMap != null) {
      paramInt = getOffsetToScrollToPosition(paramInt, getKeylineStateForPosition(paramInt));
    } else {
      paramInt = i;
    } 
    int j = i;
    if (paramBoolean) {
      j = i;
      if (Math.abs(paramInt) < Math.abs(i))
        j = paramInt; 
    } 
    return j;
  }
  
  public int getOrientation() {
    return this.orientationHelper.orientation;
  }
  
  public boolean isAutoMeasureEnabled() {
    return true;
  }
  
  public boolean isHorizontal() {
    boolean bool;
    if (this.orientationHelper.orientation == 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isLayoutRtl() {
    if (isHorizontal()) {
      int i = getLayoutDirection();
      boolean bool = true;
      if (i == 1)
        return bool; 
    } 
    return false;
  }
  
  public void measureChildWithMargins(View paramView, int paramInt1, int paramInt2) {
    if (paramView instanceof Maskable) {
      float f1;
      float f2;
      RecyclerView.LayoutParams layoutParams = (RecyclerView.LayoutParams)paramView.getLayoutParams();
      Rect rect = new Rect();
      calculateItemDecorationsForChild(paramView, rect);
      int m = rect.left;
      int k = rect.right;
      int i = rect.top;
      int j = rect.bottom;
      if (this.keylineStateList != null && this.orientationHelper.orientation == 0) {
        f1 = this.keylineStateList.getDefaultState().getItemSize();
      } else {
        f1 = layoutParams.width;
      } 
      if (this.keylineStateList != null && this.orientationHelper.orientation == 1) {
        f2 = this.keylineStateList.getDefaultState().getItemSize();
      } else {
        f2 = layoutParams.height;
      } 
      paramView.measure(getChildMeasureSpec(getWidth(), getWidthMode(), getPaddingLeft() + getPaddingRight() + layoutParams.leftMargin + layoutParams.rightMargin + paramInt1 + m + k, (int)f1, canScrollHorizontally()), getChildMeasureSpec(getHeight(), getHeightMode(), getPaddingTop() + getPaddingBottom() + layoutParams.topMargin + layoutParams.bottomMargin + paramInt2 + i + j, (int)f2, canScrollVertically()));
      return;
    } 
    throw new IllegalStateException("All children of a RecyclerView using CarouselLayoutManager must use MaskableFrameLayout as their root ViewGroup.");
  }
  
  public void notifyItemSizeChanged() {
    refreshKeylineState();
  }
  
  public void onAttachedToWindow(RecyclerView paramRecyclerView) {
    super.onAttachedToWindow(paramRecyclerView);
    this.carouselStrategy.initialize(paramRecyclerView.getContext());
    refreshKeylineState();
    paramRecyclerView.addOnLayoutChangeListener(this.recyclerViewSizeChangeListener);
  }
  
  public void onDetachedFromWindow(RecyclerView paramRecyclerView, RecyclerView.Recycler paramRecycler) {
    super.onDetachedFromWindow(paramRecyclerView, paramRecycler);
    paramRecyclerView.removeOnLayoutChangeListener(this.recyclerViewSizeChangeListener);
  }
  
  public View onFocusSearchFailed(View paramView, int paramInt, RecyclerView.Recycler paramRecycler, RecyclerView.State paramState) {
    if (getChildCount() == 0)
      return null; 
    paramInt = convertFocusDirectionToLayoutDirection(paramInt);
    if (paramInt == Integer.MIN_VALUE)
      return null; 
    if (paramInt == -1) {
      if (getPosition(paramView) == 0)
        return null; 
      addViewAtPosition(paramRecycler, getPosition(getChildAt(0)) - 1, 0);
      paramView = getChildClosestToStart();
    } else {
      if (getPosition(paramView) == getItemCount() - 1)
        return null; 
      addViewAtPosition(paramRecycler, getPosition(getChildAt(getChildCount() - 1)) + 1, -1);
      paramView = getChildClosestToEnd();
    } 
    return paramView;
  }
  
  public void onInitializeAccessibilityEvent(AccessibilityEvent paramAccessibilityEvent) {
    super.onInitializeAccessibilityEvent(paramAccessibilityEvent);
    if (getChildCount() > 0) {
      paramAccessibilityEvent.setFromIndex(getPosition(getChildAt(0)));
      paramAccessibilityEvent.setToIndex(getPosition(getChildAt(getChildCount() - 1)));
    } 
  }
  
  public void onItemsAdded(RecyclerView paramRecyclerView, int paramInt1, int paramInt2) {
    super.onItemsAdded(paramRecyclerView, paramInt1, paramInt2);
    updateItemCount();
  }
  
  public void onItemsChanged(RecyclerView paramRecyclerView) {
    super.onItemsChanged(paramRecyclerView);
    updateItemCount();
  }
  
  public void onItemsRemoved(RecyclerView paramRecyclerView, int paramInt1, int paramInt2) {
    super.onItemsRemoved(paramRecyclerView, paramInt1, paramInt2);
    updateItemCount();
  }
  
  public void onLayoutChildren(RecyclerView.Recycler paramRecycler, RecyclerView.State paramState) {
    int m;
    if (paramState.getItemCount() <= 0 || getContainerSize() <= 0.0F) {
      removeAndRecycleAllViews(paramRecycler);
      this.currentFillStartPosition = 0;
      return;
    } 
    boolean bool = isLayoutRtl();
    KeylineStateList keylineStateList = this.keylineStateList;
    if (keylineStateList == null) {
      i = 1;
    } else {
      i = 0;
    } 
    if (i || keylineStateList.getDefaultState().getCarouselSize() != getContainerSize())
      recalculateKeylineStateList(paramRecycler); 
    int j = calculateStartScroll(this.keylineStateList);
    int k = calculateEndScroll(paramState, this.keylineStateList);
    if (bool) {
      m = k;
    } else {
      m = j;
    } 
    this.minScroll = m;
    if (bool)
      k = j; 
    this.maxScroll = k;
    if (i) {
      this.scrollOffset = j;
      this.keylineStatePositionMap = this.keylineStateList.getKeylineStateForPositionMap(getItemCount(), this.minScroll, this.maxScroll, isLayoutRtl());
      i = this.currentEstimatedPosition;
      if (i != -1)
        this.scrollOffset = getScrollOffsetForPosition(i, getKeylineStateForPosition(i)); 
    } 
    int i = this.scrollOffset;
    this.scrollOffset = i + calculateShouldScrollBy(0, i, this.minScroll, this.maxScroll);
    this.currentFillStartPosition = MathUtils.clamp(this.currentFillStartPosition, 0, paramState.getItemCount());
    updateCurrentKeylineStateForScrollOffset(this.keylineStateList);
    detachAndScrapAttachedViews(paramRecycler);
    fill(paramRecycler, paramState);
    this.lastItemCount = getItemCount();
  }
  
  public void onLayoutCompleted(RecyclerView.State paramState) {
    super.onLayoutCompleted(paramState);
    if (getChildCount() == 0) {
      this.currentFillStartPosition = 0;
    } else {
      this.currentFillStartPosition = getPosition(getChildAt(0));
    } 
    validateChildOrderIfDebugging();
  }
  
  public boolean requestChildRectangleOnScreen(RecyclerView paramRecyclerView, View paramView, Rect paramRect, boolean paramBoolean1, boolean paramBoolean2) {
    if (this.keylineStateList == null)
      return false; 
    int i = getSmallestScrollOffsetToFocalKeyline(getPosition(paramView), getKeylineStateForPosition(getPosition(paramView)));
    if (i == 0)
      return false; 
    i = calculateShouldScrollBy(i, this.scrollOffset, this.minScroll, this.maxScroll);
    KeylineState keylineState = this.keylineStateList.getShiftedState((this.scrollOffset + i), this.minScroll, this.maxScroll);
    scrollBy(paramRecyclerView, getSmallestScrollOffsetToFocalKeyline(getPosition(paramView), keylineState));
    return true;
  }
  
  public int scrollHorizontallyBy(int paramInt, RecyclerView.Recycler paramRecycler, RecyclerView.State paramState) {
    if (canScrollHorizontally()) {
      paramInt = scrollBy(paramInt, paramRecycler, paramState);
    } else {
      paramInt = 0;
    } 
    return paramInt;
  }
  
  public void scrollToPosition(int paramInt) {
    this.currentEstimatedPosition = paramInt;
    if (this.keylineStateList == null)
      return; 
    this.scrollOffset = getScrollOffsetForPosition(paramInt, getKeylineStateForPosition(paramInt));
    this.currentFillStartPosition = MathUtils.clamp(paramInt, 0, Math.max(0, getItemCount() - 1));
    updateCurrentKeylineStateForScrollOffset(this.keylineStateList);
    requestLayout();
  }
  
  public int scrollVerticallyBy(int paramInt, RecyclerView.Recycler paramRecycler, RecyclerView.State paramState) {
    if (canScrollVertically()) {
      paramInt = scrollBy(paramInt, paramRecycler, paramState);
    } else {
      paramInt = 0;
    } 
    return paramInt;
  }
  
  public void setCarouselAlignment(int paramInt) {
    this.carouselAlignment = paramInt;
    refreshKeylineState();
  }
  
  public void setCarouselStrategy(CarouselStrategy paramCarouselStrategy) {
    this.carouselStrategy = paramCarouselStrategy;
    refreshKeylineState();
  }
  
  public void setDebuggingEnabled(RecyclerView paramRecyclerView, boolean paramBoolean) {
    this.isDebuggingEnabled = paramBoolean;
    paramRecyclerView.removeItemDecoration(this.debugItemDecoration);
    if (paramBoolean)
      paramRecyclerView.addItemDecoration(this.debugItemDecoration); 
    paramRecyclerView.invalidateItemDecorations();
  }
  
  public void setOrientation(int paramInt) {
    if (paramInt == 0 || paramInt == 1) {
      assertNotInLayoutOrScroll(null);
      CarouselOrientationHelper carouselOrientationHelper = this.orientationHelper;
      if (carouselOrientationHelper == null || paramInt != carouselOrientationHelper.orientation) {
        this.orientationHelper = CarouselOrientationHelper.createOrientationHelper(this, paramInt);
        refreshKeylineState();
      } 
      return;
    } 
    throw new IllegalArgumentException("invalid orientation:" + paramInt);
  }
  
  public void smoothScrollToPosition(RecyclerView paramRecyclerView, RecyclerView.State paramState, int paramInt) {
    LinearSmoothScroller linearSmoothScroller = new LinearSmoothScroller(paramRecyclerView.getContext()) {
        final CarouselLayoutManager this$0;
        
        public int calculateDxToMakeVisible(View param1View, int param1Int) {
          if (CarouselLayoutManager.this.keylineStateList == null || !CarouselLayoutManager.this.isHorizontal())
            return 0; 
          CarouselLayoutManager carouselLayoutManager = CarouselLayoutManager.this;
          return carouselLayoutManager.calculateScrollDeltaToMakePositionVisible(carouselLayoutManager.getPosition(param1View));
        }
        
        public int calculateDyToMakeVisible(View param1View, int param1Int) {
          if (CarouselLayoutManager.this.keylineStateList == null || CarouselLayoutManager.this.isHorizontal())
            return 0; 
          CarouselLayoutManager carouselLayoutManager = CarouselLayoutManager.this;
          return carouselLayoutManager.calculateScrollDeltaToMakePositionVisible(carouselLayoutManager.getPosition(param1View));
        }
        
        public PointF computeScrollVectorForPosition(int param1Int) {
          return CarouselLayoutManager.this.computeScrollVectorForPosition(param1Int);
        }
      };
    linearSmoothScroller.setTargetPosition(paramInt);
    startSmoothScroll((RecyclerView.SmoothScroller)linearSmoothScroller);
  }
  
  private static final class ChildCalculations {
    final float center;
    
    final View child;
    
    final float offsetCenter;
    
    final CarouselLayoutManager.KeylineRange range;
    
    ChildCalculations(View param1View, float param1Float1, float param1Float2, CarouselLayoutManager.KeylineRange param1KeylineRange) {
      this.child = param1View;
      this.center = param1Float1;
      this.offsetCenter = param1Float2;
      this.range = param1KeylineRange;
    }
  }
  
  private static class DebugItemDecoration extends RecyclerView.ItemDecoration {
    private List<KeylineState.Keyline> keylines;
    
    private final Paint linePaint;
    
    DebugItemDecoration() {
      Paint paint = new Paint();
      this.linePaint = paint;
      this.keylines = Collections.unmodifiableList(new ArrayList<>());
      paint.setStrokeWidth(5.0F);
      paint.setColor(-65281);
    }
    
    public void onDrawOver(Canvas param1Canvas, RecyclerView param1RecyclerView, RecyclerView.State param1State) {
      super.onDrawOver(param1Canvas, param1RecyclerView, param1State);
      this.linePaint.setStrokeWidth(param1RecyclerView.getResources().getDimension(R.dimen.m3_carousel_debug_keyline_width));
      for (KeylineState.Keyline keyline : this.keylines) {
        this.linePaint.setColor(ColorUtils.blendARGB(-65281, -16776961, keyline.mask));
        if (((CarouselLayoutManager)param1RecyclerView.getLayoutManager()).isHorizontal()) {
          param1Canvas.drawLine(keyline.locOffset, ((CarouselLayoutManager)param1RecyclerView.getLayoutManager()).getParentTop(), keyline.locOffset, ((CarouselLayoutManager)param1RecyclerView.getLayoutManager()).getParentBottom(), this.linePaint);
          continue;
        } 
        param1Canvas.drawLine(((CarouselLayoutManager)param1RecyclerView.getLayoutManager()).getParentLeft(), keyline.locOffset, ((CarouselLayoutManager)param1RecyclerView.getLayoutManager()).getParentRight(), keyline.locOffset, this.linePaint);
      } 
    }
    
    void setKeylines(List<KeylineState.Keyline> param1List) {
      this.keylines = Collections.unmodifiableList(param1List);
    }
  }
  
  private static class KeylineRange {
    final KeylineState.Keyline leftOrTop;
    
    final KeylineState.Keyline rightOrBottom;
    
    KeylineRange(KeylineState.Keyline param1Keyline1, KeylineState.Keyline param1Keyline2) {
      boolean bool;
      if (param1Keyline1.loc <= param1Keyline2.loc) {
        bool = true;
      } else {
        bool = false;
      } 
      Preconditions.checkArgument(bool);
      this.leftOrTop = param1Keyline1;
      this.rightOrBottom = param1Keyline2;
    }
  }
  
  private static class LayoutDirection {
    private static final int INVALID_LAYOUT = -2147483648;
    
    private static final int LAYOUT_END = 1;
    
    private static final int LAYOUT_START = -1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\carousel\CarouselLayoutManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */