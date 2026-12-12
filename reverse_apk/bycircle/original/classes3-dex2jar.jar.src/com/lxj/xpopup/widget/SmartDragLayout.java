package com.lxj.xpopup.widget;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.LinearLayout;
import android.widget.OverScroller;
import androidx.core.view.NestedScrollingParent;
import androidx.core.view.ViewCompat;
import com.lxj.xpopup.enums.LayoutStatus;
import com.lxj.xpopup.util.XPopupUtils;

public class SmartDragLayout extends LinearLayout implements NestedScrollingParent {
  private View child;
  
  boolean dismissOnTouchOutside = true;
  
  int duration = 400;
  
  boolean enableDrag = true;
  
  boolean isScrollUp;
  
  boolean isThreeDrag = false;
  
  boolean isUserClose = false;
  
  int lastHeight;
  
  private OnCloseListener listener;
  
  int maxY;
  
  int minY;
  
  OverScroller scroller;
  
  LayoutStatus status = LayoutStatus.Close;
  
  float touchX;
  
  float touchY;
  
  VelocityTracker tracker;
  
  public SmartDragLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public SmartDragLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public SmartDragLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    if (this.enableDrag)
      this.scroller = new OverScroller(paramContext); 
  }
  
  private void finishScroll() {
    if (this.enableDrag) {
      int i;
      if (this.isScrollUp) {
        i = this.maxY - this.minY;
      } else {
        i = (this.maxY - this.minY) * 2;
      } 
      i /= 3;
      if (getScrollY() > i) {
        i = this.maxY;
      } else {
        i = this.minY;
      } 
      i -= getScrollY();
      if (this.isThreeDrag) {
        int j;
        i = this.maxY / 3;
        float f1 = getScrollY();
        float f3 = i;
        float f2 = 2.5F * f3;
        if (f1 > f2) {
          i = this.maxY;
          j = getScrollY();
        } else if (getScrollY() <= f2 && getScrollY() > f3 * 1.5F) {
          i *= 2;
          j = getScrollY();
        } else if (getScrollY() > i) {
          j = getScrollY();
        } else {
          i = this.minY;
          j = getScrollY();
        } 
        i -= j;
      } 
      this.scroller.startScroll(getScrollX(), getScrollY(), 0, i, this.duration);
      ViewCompat.postInvalidateOnAnimation((View)this);
    } 
  }
  
  private void smoothScroll(int paramInt, boolean paramBoolean) {
    float f;
    OverScroller overScroller = this.scroller;
    int i = getScrollX();
    int j = getScrollY();
    if (paramBoolean) {
      f = this.duration;
    } else {
      f = this.duration * 0.8F;
    } 
    overScroller.startScroll(i, j, 0, paramInt, (int)f);
    ViewCompat.postInvalidateOnAnimation((View)this);
  }
  
  public void close() {
    this.isUserClose = true;
    post(new Runnable() {
          final SmartDragLayout this$0;
          
          public void run() {
            SmartDragLayout.this.scroller.abortAnimation();
            SmartDragLayout smartDragLayout = SmartDragLayout.this;
            smartDragLayout.smoothScroll(smartDragLayout.minY - SmartDragLayout.this.getScrollY(), false);
            SmartDragLayout.this.status = LayoutStatus.Closing;
          }
        });
  }
  
  public void computeScroll() {
    super.computeScroll();
    if (this.scroller.computeScrollOffset()) {
      scrollTo(this.scroller.getCurrX(), this.scroller.getCurrY());
      ViewCompat.postInvalidateOnAnimation((View)this);
    } 
  }
  
  public void dismissOnTouchOutside(boolean paramBoolean) {
    this.dismissOnTouchOutside = paramBoolean;
  }
  
  public void enableDrag(boolean paramBoolean) {
    this.enableDrag = paramBoolean;
  }
  
  public int getNestedScrollAxes() {
    return 2;
  }
  
  public void isThreeDrag(boolean paramBoolean) {
    this.isThreeDrag = paramBoolean;
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    this.isScrollUp = false;
    this.isUserClose = false;
    setTranslationY(0.0F);
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    this.isUserClose = true;
    return (this.status == LayoutStatus.Closing || this.status == LayoutStatus.Opening) ? false : super.onInterceptTouchEvent(paramMotionEvent);
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (this.enableDrag) {
      View view = this.child;
      if (view == null)
        return; 
      this.maxY = view.getMeasuredHeight();
      this.minY = 0;
      paramInt1 = getMeasuredWidth() / 2 - this.child.getMeasuredWidth() / 2;
      this.child.layout(paramInt1, getMeasuredHeight(), this.child.getMeasuredWidth() + paramInt1, getMeasuredHeight() + this.maxY);
      if (this.status == LayoutStatus.Open)
        if (this.isThreeDrag) {
          scrollTo(getScrollX(), getScrollY() - this.lastHeight - this.maxY);
        } else {
          scrollTo(getScrollX(), getScrollY() - this.lastHeight - this.maxY);
        }  
      this.lastHeight = this.maxY;
    } else {
      paramInt1 = getMeasuredWidth() / 2 - this.child.getMeasuredWidth() / 2;
      this.child.layout(paramInt1, getMeasuredHeight() - this.child.getMeasuredHeight(), this.child.getMeasuredWidth() + paramInt1, getMeasuredHeight());
    } 
  }
  
  public boolean onNestedFling(View paramView, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    if (getScrollY() > this.minY && getScrollY() < this.maxY && paramFloat2 < -1500.0F && !this.isThreeDrag)
      close(); 
    return false;
  }
  
  public boolean onNestedPreFling(View paramView, float paramFloat1, float paramFloat2) {
    return false;
  }
  
  public void onNestedPreScroll(View paramView, int paramInt1, int paramInt2, int[] paramArrayOfint) {
    if (paramInt2 > 0) {
      paramInt1 = getScrollY() + paramInt2;
      if (paramInt1 < this.maxY)
        paramArrayOfint[1] = paramInt2; 
      scrollTo(getScrollX(), paramInt1);
    } 
  }
  
  public void onNestedScroll(View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    scrollTo(getScrollX(), getScrollY() + paramInt4);
  }
  
  public void onNestedScrollAccepted(View paramView1, View paramView2, int paramInt) {
    this.scroller.abortAnimation();
  }
  
  public boolean onStartNestedScroll(View paramView1, View paramView2, int paramInt) {
    boolean bool;
    if (paramInt == 2 && this.enableDrag) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void onStopNestedScroll(View paramView) {
    finishScroll();
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    VelocityTracker velocityTracker;
    if (this.status == LayoutStatus.Closing || this.status == LayoutStatus.Opening)
      return false; 
    if (this.enableDrag && (this.scroller.computeScrollOffset() || this.status == LayoutStatus.Close)) {
      this.touchX = 0.0F;
      this.touchY = 0.0F;
      return true;
    } 
    int i = paramMotionEvent.getAction();
    if (i != 0) {
      if (i != 1)
        if (i != 2) {
          if (i != 3)
            return this.enableDrag; 
        } else {
          if (this.enableDrag) {
            VelocityTracker velocityTracker1 = this.tracker;
            if (velocityTracker1 != null) {
              velocityTracker1.addMovement(paramMotionEvent);
              this.tracker.computeCurrentVelocity(1000);
              i = (int)(paramMotionEvent.getY() - this.touchY);
              scrollTo(getScrollX(), getScrollY() - i);
              this.touchY = paramMotionEvent.getY();
            } 
          } 
          return this.enableDrag;
        }  
      Rect rect = new Rect();
      this.child.getGlobalVisibleRect(rect);
      if (!XPopupUtils.isInRect(paramMotionEvent.getRawX(), paramMotionEvent.getRawY(), rect) && this.dismissOnTouchOutside && (float)Math.sqrt(Math.pow((paramMotionEvent.getX() - this.touchX), 2.0D) + Math.pow((paramMotionEvent.getY() - this.touchY), 2.0D)) < ViewConfiguration.get(getContext()).getScaledTouchSlop())
        performClick(); 
      if (this.enableDrag) {
        velocityTracker = this.tracker;
        if (velocityTracker != null) {
          if (velocityTracker.getYVelocity() > 1500.0F && !this.isThreeDrag) {
            close();
          } else {
            finishScroll();
          } 
          this.tracker = null;
        } 
      } 
    } else {
      if (this.enableDrag) {
        VelocityTracker velocityTracker1 = this.tracker;
        if (velocityTracker1 != null)
          velocityTracker1.clear(); 
        this.tracker = VelocityTracker.obtain();
      } 
      this.touchX = velocityTracker.getX();
      this.touchY = velocityTracker.getY();
    } 
    return this.enableDrag;
  }
  
  public void onViewAdded(View paramView) {
    super.onViewAdded(paramView);
    this.child = paramView;
  }
  
  public void open() {
    post(new Runnable() {
          final SmartDragLayout this$0;
          
          public void run() {
            int j = SmartDragLayout.this.maxY - SmartDragLayout.this.getScrollY();
            SmartDragLayout smartDragLayout = SmartDragLayout.this;
            int i = j;
            if (smartDragLayout.enableDrag) {
              i = j;
              if (SmartDragLayout.this.isThreeDrag)
                i = j / 3; 
            } 
            smartDragLayout.smoothScroll(i, true);
            SmartDragLayout.this.status = LayoutStatus.Opening;
          }
        });
  }
  
  public void scrollTo(int paramInt1, int paramInt2) {
    boolean bool;
    int j = this.maxY;
    int i = paramInt2;
    if (paramInt2 > j)
      i = j; 
    int k = this.minY;
    paramInt2 = i;
    if (i < k)
      paramInt2 = k; 
    float f = (paramInt2 - k) * 1.0F / (j - k);
    if (paramInt2 > getScrollY()) {
      bool = true;
    } else {
      bool = false;
    } 
    this.isScrollUp = bool;
    if (this.listener != null) {
      if (this.isUserClose && f == 0.0F && this.status != LayoutStatus.Close) {
        this.status = LayoutStatus.Close;
        this.listener.onClose();
      } else if (f == 1.0F && this.status != LayoutStatus.Open) {
        this.status = LayoutStatus.Open;
        this.listener.onOpen();
      } 
      this.listener.onDrag(paramInt2, f, this.isScrollUp);
    } 
    super.scrollTo(paramInt1, paramInt2);
  }
  
  public void setDuration(int paramInt) {
    this.duration = paramInt;
  }
  
  public void setOnCloseListener(OnCloseListener paramOnCloseListener) {
    this.listener = paramOnCloseListener;
  }
  
  public static interface OnCloseListener {
    void onClose();
    
    void onDrag(int param1Int, float param1Float, boolean param1Boolean);
    
    void onOpen();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\SmartDragLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */