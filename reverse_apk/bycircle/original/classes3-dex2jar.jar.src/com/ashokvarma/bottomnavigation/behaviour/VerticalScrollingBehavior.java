package com.ashokvarma.bottomnavigation.behaviour;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public abstract class VerticalScrollingBehavior<V extends View> extends CoordinatorLayout.Behavior<V> {
  private int mConsumedScrollDirection = 0;
  
  private int mPreScrollDirection = 0;
  
  private int mScrollDirection = 0;
  
  private int mTotalDy = -1;
  
  private int mTotalDyConsumed = -1;
  
  private int mTotalDyUnconsumed = -1;
  
  public VerticalScrollingBehavior() {}
  
  public VerticalScrollingBehavior(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public int getConsumedScrollDirection() {
    return this.mConsumedScrollDirection;
  }
  
  public int getPreScrollDirection() {
    return this.mPreScrollDirection;
  }
  
  public int getScrollDirection() {
    return this.mScrollDirection;
  }
  
  protected abstract boolean onNestedDirectionFling(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, float paramFloat1, float paramFloat2, boolean paramBoolean, int paramInt);
  
  public boolean onNestedFling(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    byte b;
    super.onNestedFling(paramCoordinatorLayout, (View)paramV, paramView, paramFloat1, paramFloat2, paramBoolean);
    if (paramFloat2 > 0.0F) {
      b = 1;
    } else {
      b = -1;
    } 
    return onNestedDirectionFling(paramCoordinatorLayout, paramV, paramView, paramFloat1, paramFloat2, paramBoolean, b);
  }
  
  public void onNestedPreScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int[] paramArrayOfint) {
    super.onNestedPreScroll(paramCoordinatorLayout, (View)paramV, paramView, paramInt1, paramInt2, paramArrayOfint);
    if (paramInt2 > 0 && this.mTotalDy < 0) {
      this.mTotalDy = 0;
      this.mPreScrollDirection = 1;
      onNestedVerticalPreScroll(paramCoordinatorLayout, paramV, paramView, paramInt1, paramInt2, paramArrayOfint, 1);
    } else if (paramInt2 < 0 && this.mTotalDy > 0) {
      this.mTotalDy = 0;
      this.mPreScrollDirection = -1;
      onNestedVerticalPreScroll(paramCoordinatorLayout, paramV, paramView, paramInt1, paramInt2, paramArrayOfint, -1);
    } 
    this.mTotalDy += paramInt2;
  }
  
  public void onNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onNestedScroll(paramCoordinatorLayout, (View)paramV, paramView, paramInt1, paramInt2, paramInt3, paramInt4);
    if (paramInt4 > 0 && this.mTotalDyUnconsumed < 0) {
      this.mTotalDyUnconsumed = 0;
      this.mScrollDirection = 1;
      onNestedVerticalScrollUnconsumed(paramCoordinatorLayout, paramV, 1, paramInt2, 0);
    } else if (paramInt4 < 0 && this.mTotalDyUnconsumed > 0) {
      this.mTotalDyUnconsumed = 0;
      this.mScrollDirection = -1;
      onNestedVerticalScrollUnconsumed(paramCoordinatorLayout, paramV, -1, paramInt2, 0);
    } 
    this.mTotalDyUnconsumed += paramInt4;
    if (paramInt2 > 0 && this.mTotalDyConsumed < 0) {
      this.mTotalDyConsumed = 0;
      this.mConsumedScrollDirection = 1;
      onNestedVerticalScrollConsumed(paramCoordinatorLayout, paramV, 1, paramInt2, 0);
    } else if (paramInt2 < 0 && this.mTotalDyConsumed > 0) {
      this.mTotalDyConsumed = 0;
      this.mConsumedScrollDirection = -1;
      onNestedVerticalScrollConsumed(paramCoordinatorLayout, paramV, -1, paramInt2, 0);
    } 
    this.mTotalDyConsumed += paramInt2;
  }
  
  public abstract void onNestedVerticalPreScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView, int paramInt1, int paramInt2, int[] paramArrayOfint, int paramInt3);
  
  public abstract void onNestedVerticalScrollConsumed(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3);
  
  public abstract void onNestedVerticalScrollUnconsumed(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3);
  
  public boolean onStartNestedScroll(CoordinatorLayout paramCoordinatorLayout, V paramV, View paramView1, View paramView2, int paramInt) {
    boolean bool;
    if ((paramInt & 0x2) != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ScrollDirection {
    public static final int SCROLL_DIRECTION_DOWN = -1;
    
    public static final int SCROLL_DIRECTION_UP = 1;
    
    public static final int SCROLL_NONE = 0;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\behaviour\VerticalScrollingBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */