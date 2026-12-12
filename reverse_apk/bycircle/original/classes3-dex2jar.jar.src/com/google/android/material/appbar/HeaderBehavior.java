package com.google.android.material.appbar;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.OverScroller;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.math.MathUtils;

abstract class HeaderBehavior<V extends View> extends ViewOffsetBehavior<V> {
  private static final int INVALID_POINTER = -1;
  
  private int activePointerId = -1;
  
  private Runnable flingRunnable;
  
  private boolean isBeingDragged;
  
  private int lastMotionY;
  
  OverScroller scroller;
  
  private int touchSlop = -1;
  
  private VelocityTracker velocityTracker;
  
  public HeaderBehavior() {}
  
  public HeaderBehavior(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  private void ensureVelocityTracker() {
    if (this.velocityTracker == null)
      this.velocityTracker = VelocityTracker.obtain(); 
  }
  
  boolean canDragView(V paramV) {
    return false;
  }
  
  final boolean fling(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, float paramFloat) {
    FlingRunnable flingRunnable;
    Runnable runnable = this.flingRunnable;
    if (runnable != null) {
      paramV.removeCallbacks(runnable);
      this.flingRunnable = null;
    } 
    if (this.scroller == null)
      this.scroller = new OverScroller(paramV.getContext()); 
    this.scroller.fling(0, getTopAndBottomOffset(), 0, Math.round(paramFloat), 0, 0, paramInt1, paramInt2);
    if (this.scroller.computeScrollOffset()) {
      flingRunnable = new FlingRunnable(paramCoordinatorLayout, paramV);
      this.flingRunnable = flingRunnable;
      paramV.postOnAnimation(flingRunnable);
      return true;
    } 
    onFlingFinished((CoordinatorLayout)flingRunnable, paramV);
    return false;
  }
  
  int getMaxDragOffset(V paramV) {
    return -paramV.getHeight();
  }
  
  int getScrollRangeForDragFling(V paramV) {
    return paramV.getHeight();
  }
  
  int getTopBottomOffsetForScrollingSibling() {
    return getTopAndBottomOffset();
  }
  
  void onFlingFinished(CoordinatorLayout paramCoordinatorLayout, V paramV) {}
  
  public boolean onInterceptTouchEvent(CoordinatorLayout paramCoordinatorLayout, V paramV, MotionEvent paramMotionEvent) {
    if (this.touchSlop < 0)
      this.touchSlop = ViewConfiguration.get(paramCoordinatorLayout.getContext()).getScaledTouchSlop(); 
    if (paramMotionEvent.getActionMasked() == 2 && this.isBeingDragged) {
      int i = this.activePointerId;
      if (i == -1)
        return false; 
      i = paramMotionEvent.findPointerIndex(i);
      if (i == -1)
        return false; 
      i = (int)paramMotionEvent.getY(i);
      if (Math.abs(i - this.lastMotionY) > this.touchSlop) {
        this.lastMotionY = i;
        return true;
      } 
    } 
    if (paramMotionEvent.getActionMasked() == 0) {
      boolean bool;
      this.activePointerId = -1;
      int i = (int)paramMotionEvent.getX();
      int j = (int)paramMotionEvent.getY();
      if (canDragView(paramV) && paramCoordinatorLayout.isPointInChildBounds((View)paramV, i, j)) {
        bool = true;
      } else {
        bool = false;
      } 
      this.isBeingDragged = bool;
      if (bool) {
        this.lastMotionY = j;
        this.activePointerId = paramMotionEvent.getPointerId(0);
        ensureVelocityTracker();
        OverScroller overScroller = this.scroller;
        if (overScroller != null && !overScroller.isFinished()) {
          this.scroller.abortAnimation();
          return true;
        } 
      } 
    } 
    VelocityTracker velocityTracker = this.velocityTracker;
    if (velocityTracker != null)
      velocityTracker.addMovement(paramMotionEvent); 
    return false;
  }
  
  public boolean onTouchEvent(CoordinatorLayout paramCoordinatorLayout, V paramV, MotionEvent paramMotionEvent) {
    // Byte code:
    //   0: aload_3
    //   1: invokevirtual getActionMasked : ()I
    //   4: istore #5
    //   6: iconst_1
    //   7: istore #8
    //   9: iload #5
    //   11: iconst_1
    //   12: if_icmpeq -> 143
    //   15: iload #5
    //   17: iconst_2
    //   18: if_icmpeq -> 80
    //   21: iload #5
    //   23: iconst_3
    //   24: if_icmpeq -> 205
    //   27: iload #5
    //   29: bipush #6
    //   31: if_icmpeq -> 37
    //   34: goto -> 137
    //   37: aload_3
    //   38: invokevirtual getActionIndex : ()I
    //   41: ifne -> 50
    //   44: iconst_1
    //   45: istore #5
    //   47: goto -> 53
    //   50: iconst_0
    //   51: istore #5
    //   53: aload_0
    //   54: aload_3
    //   55: iload #5
    //   57: invokevirtual getPointerId : (I)I
    //   60: putfield activePointerId : I
    //   63: aload_0
    //   64: aload_3
    //   65: iload #5
    //   67: invokevirtual getY : (I)F
    //   70: ldc 0.5
    //   72: fadd
    //   73: f2i
    //   74: putfield lastMotionY : I
    //   77: goto -> 137
    //   80: aload_3
    //   81: aload_0
    //   82: getfield activePointerId : I
    //   85: invokevirtual findPointerIndex : (I)I
    //   88: istore #5
    //   90: iload #5
    //   92: iconst_m1
    //   93: if_icmpne -> 98
    //   96: iconst_0
    //   97: ireturn
    //   98: aload_3
    //   99: iload #5
    //   101: invokevirtual getY : (I)F
    //   104: f2i
    //   105: istore #6
    //   107: aload_0
    //   108: getfield lastMotionY : I
    //   111: istore #5
    //   113: aload_0
    //   114: iload #6
    //   116: putfield lastMotionY : I
    //   119: aload_0
    //   120: aload_1
    //   121: aload_2
    //   122: iload #5
    //   124: iload #6
    //   126: isub
    //   127: aload_0
    //   128: aload_2
    //   129: invokevirtual getMaxDragOffset : (Landroid/view/View;)I
    //   132: iconst_0
    //   133: invokevirtual scroll : (Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
    //   136: pop
    //   137: iconst_0
    //   138: istore #6
    //   140: goto -> 244
    //   143: aload_0
    //   144: getfield velocityTracker : Landroid/view/VelocityTracker;
    //   147: astore #9
    //   149: aload #9
    //   151: ifnull -> 205
    //   154: aload #9
    //   156: aload_3
    //   157: invokevirtual addMovement : (Landroid/view/MotionEvent;)V
    //   160: aload_0
    //   161: getfield velocityTracker : Landroid/view/VelocityTracker;
    //   164: sipush #1000
    //   167: invokevirtual computeCurrentVelocity : (I)V
    //   170: aload_0
    //   171: getfield velocityTracker : Landroid/view/VelocityTracker;
    //   174: aload_0
    //   175: getfield activePointerId : I
    //   178: invokevirtual getYVelocity : (I)F
    //   181: fstore #4
    //   183: aload_0
    //   184: aload_1
    //   185: aload_2
    //   186: aload_0
    //   187: aload_2
    //   188: invokevirtual getScrollRangeForDragFling : (Landroid/view/View;)I
    //   191: ineg
    //   192: iconst_0
    //   193: fload #4
    //   195: invokevirtual fling : (Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIF)Z
    //   198: pop
    //   199: iconst_1
    //   200: istore #5
    //   202: goto -> 208
    //   205: iconst_0
    //   206: istore #5
    //   208: aload_0
    //   209: iconst_0
    //   210: putfield isBeingDragged : Z
    //   213: aload_0
    //   214: iconst_m1
    //   215: putfield activePointerId : I
    //   218: aload_0
    //   219: getfield velocityTracker : Landroid/view/VelocityTracker;
    //   222: astore_1
    //   223: iload #5
    //   225: istore #6
    //   227: aload_1
    //   228: ifnull -> 244
    //   231: aload_1
    //   232: invokevirtual recycle : ()V
    //   235: aload_0
    //   236: aconst_null
    //   237: putfield velocityTracker : Landroid/view/VelocityTracker;
    //   240: iload #5
    //   242: istore #6
    //   244: aload_0
    //   245: getfield velocityTracker : Landroid/view/VelocityTracker;
    //   248: astore_1
    //   249: aload_1
    //   250: ifnull -> 258
    //   253: aload_1
    //   254: aload_3
    //   255: invokevirtual addMovement : (Landroid/view/MotionEvent;)V
    //   258: iload #8
    //   260: istore #7
    //   262: aload_0
    //   263: getfield isBeingDragged : Z
    //   266: ifne -> 284
    //   269: iload #6
    //   271: ifeq -> 281
    //   274: iload #8
    //   276: istore #7
    //   278: goto -> 284
    //   281: iconst_0
    //   282: istore #7
    //   284: iload #7
    //   286: ireturn
  }
  
  final int scroll(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3) {
    return setHeaderTopBottomOffset(paramCoordinatorLayout, paramV, getTopBottomOffsetForScrollingSibling() - paramInt1, paramInt2, paramInt3);
  }
  
  int setHeaderTopBottomOffset(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt) {
    return setHeaderTopBottomOffset(paramCoordinatorLayout, paramV, paramInt, -2147483648, 2147483647);
  }
  
  int setHeaderTopBottomOffset(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt1, int paramInt2, int paramInt3) {
    int i = getTopAndBottomOffset();
    if (paramInt2 != 0 && i >= paramInt2 && i <= paramInt3) {
      paramInt1 = MathUtils.clamp(paramInt1, paramInt2, paramInt3);
      if (i != paramInt1) {
        setTopAndBottomOffset(paramInt1);
        return i - paramInt1;
      } 
    } 
    return 0;
  }
  
  private class FlingRunnable implements Runnable {
    private final V layout;
    
    private final CoordinatorLayout parent;
    
    final HeaderBehavior this$0;
    
    FlingRunnable(CoordinatorLayout param1CoordinatorLayout, V param1V) {
      this.parent = param1CoordinatorLayout;
      this.layout = param1V;
    }
    
    public void run() {
      if (this.layout != null && HeaderBehavior.this.scroller != null)
        if (HeaderBehavior.this.scroller.computeScrollOffset()) {
          HeaderBehavior<V> headerBehavior = HeaderBehavior.this;
          headerBehavior.setHeaderTopBottomOffset(this.parent, this.layout, headerBehavior.scroller.getCurrY());
          this.layout.postOnAnimation(this);
        } else {
          HeaderBehavior.this.onFlingFinished(this.parent, this.layout);
        }  
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\appbar\HeaderBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */