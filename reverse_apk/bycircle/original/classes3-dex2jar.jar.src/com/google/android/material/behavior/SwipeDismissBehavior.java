package com.google.android.material.behavior;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.view.accessibility.AccessibilityViewCommand;
import androidx.customview.widget.ViewDragHelper;

public class SwipeDismissBehavior<V extends View> extends CoordinatorLayout.Behavior<V> {
  private static final float DEFAULT_ALPHA_END_DISTANCE = 0.5F;
  
  private static final float DEFAULT_ALPHA_START_DISTANCE = 0.0F;
  
  private static final float DEFAULT_DRAG_DISMISS_THRESHOLD = 0.5F;
  
  public static final int STATE_DRAGGING = 1;
  
  public static final int STATE_IDLE = 0;
  
  public static final int STATE_SETTLING = 2;
  
  public static final int SWIPE_DIRECTION_ANY = 2;
  
  public static final int SWIPE_DIRECTION_END_TO_START = 1;
  
  public static final int SWIPE_DIRECTION_START_TO_END = 0;
  
  float alphaEndSwipeDistance = 0.5F;
  
  float alphaStartSwipeDistance = 0.0F;
  
  private final ViewDragHelper.Callback dragCallback = new ViewDragHelper.Callback() {
      private static final int INVALID_POINTER_ID = -1;
      
      private int activePointerId = -1;
      
      private int originalCapturedViewLeft;
      
      final SwipeDismissBehavior this$0;
      
      private boolean shouldDismiss(View param1View, float param1Float) {
        int j = param1Float cmp 0.0F;
        boolean bool2 = false;
        boolean bool3 = false;
        boolean bool1 = false;
        if (j != 0) {
          boolean bool;
          if (param1View.getLayoutDirection() == 1) {
            bool = true;
          } else {
            bool = false;
          } 
          if (SwipeDismissBehavior.this.swipeDirection == 2)
            return true; 
          if (SwipeDismissBehavior.this.swipeDirection == 0) {
            if (bool ? (param1Float < 0.0F) : (j > 0))
              bool1 = true; 
            return bool1;
          } 
          bool1 = bool2;
          if (SwipeDismissBehavior.this.swipeDirection == 1)
            if (bool) {
              bool1 = bool2;
              if (j > 0)
                return true; 
            } else {
              bool1 = bool2;
              if (param1Float < 0.0F)
                return true; 
            }  
          return bool1;
        } 
        j = param1View.getLeft();
        int i = this.originalCapturedViewLeft;
        int k = Math.round(param1View.getWidth() * SwipeDismissBehavior.this.dragDismissThreshold);
        bool1 = bool3;
        if (Math.abs(j - i) >= k)
          bool1 = true; 
        return bool1;
      }
      
      public int clampViewPositionHorizontal(View param1View, int param1Int1, int param1Int2) {
        int i;
        if (param1View.getLayoutDirection() == 1) {
          param1Int2 = 1;
        } else {
          param1Int2 = 0;
        } 
        if (SwipeDismissBehavior.this.swipeDirection == 0) {
          if (param1Int2 != 0) {
            i = this.originalCapturedViewLeft - param1View.getWidth();
            param1Int2 = this.originalCapturedViewLeft;
          } else {
            i = this.originalCapturedViewLeft;
            param1Int2 = param1View.getWidth();
            param1Int2 += i;
          } 
        } else {
          if (SwipeDismissBehavior.this.swipeDirection == 1) {
            if (param1Int2 != 0) {
              i = this.originalCapturedViewLeft;
              param1Int2 = param1View.getWidth();
            } else {
              i = this.originalCapturedViewLeft - param1View.getWidth();
              param1Int2 = this.originalCapturedViewLeft;
              return SwipeDismissBehavior.clamp(i, param1Int1, param1Int2);
            } 
          } else {
            i = this.originalCapturedViewLeft - param1View.getWidth();
            param1Int2 = this.originalCapturedViewLeft;
            param1Int2 = param1View.getWidth() + param1Int2;
            return SwipeDismissBehavior.clamp(i, param1Int1, param1Int2);
          } 
          param1Int2 += i;
        } 
        return SwipeDismissBehavior.clamp(i, param1Int1, param1Int2);
      }
      
      public int clampViewPositionVertical(View param1View, int param1Int1, int param1Int2) {
        return param1View.getTop();
      }
      
      public int getViewHorizontalDragRange(View param1View) {
        return param1View.getWidth();
      }
      
      public void onViewCaptured(View param1View, int param1Int) {
        this.activePointerId = param1Int;
        this.originalCapturedViewLeft = param1View.getLeft();
        ViewParent viewParent = param1View.getParent();
        if (viewParent != null) {
          SwipeDismissBehavior.access$002(SwipeDismissBehavior.this, true);
          viewParent.requestDisallowInterceptTouchEvent(true);
          SwipeDismissBehavior.access$002(SwipeDismissBehavior.this, false);
        } 
      }
      
      public void onViewDragStateChanged(int param1Int) {
        if (SwipeDismissBehavior.this.listener != null)
          SwipeDismissBehavior.this.listener.onDragStateChanged(param1Int); 
      }
      
      public void onViewPositionChanged(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
        float f1 = param1View.getWidth() * SwipeDismissBehavior.this.alphaStartSwipeDistance;
        float f2 = param1View.getWidth() * SwipeDismissBehavior.this.alphaEndSwipeDistance;
        float f3 = Math.abs(param1Int1 - this.originalCapturedViewLeft);
        if (f3 <= f1) {
          param1View.setAlpha(1.0F);
        } else if (f3 >= f2) {
          param1View.setAlpha(0.0F);
        } else {
          param1View.setAlpha(SwipeDismissBehavior.clamp(0.0F, 1.0F - SwipeDismissBehavior.fraction(f1, f2, f3), 1.0F));
        } 
      }
      
      public void onViewReleased(View param1View, float param1Float1, float param1Float2) {
        // Byte code:
        //   0: aload_0
        //   1: iconst_m1
        //   2: putfield activePointerId : I
        //   5: aload_1
        //   6: invokevirtual getWidth : ()I
        //   9: istore #5
        //   11: aload_0
        //   12: aload_1
        //   13: fload_2
        //   14: invokespecial shouldDismiss : (Landroid/view/View;F)Z
        //   17: ifeq -> 73
        //   20: fload_2
        //   21: fconst_0
        //   22: fcmpg
        //   23: iflt -> 58
        //   26: aload_1
        //   27: invokevirtual getLeft : ()I
        //   30: istore #6
        //   32: aload_0
        //   33: getfield originalCapturedViewLeft : I
        //   36: istore #4
        //   38: iload #6
        //   40: iload #4
        //   42: if_icmpge -> 48
        //   45: goto -> 58
        //   48: iload #4
        //   50: iload #5
        //   52: iadd
        //   53: istore #4
        //   55: goto -> 67
        //   58: aload_0
        //   59: getfield originalCapturedViewLeft : I
        //   62: iload #5
        //   64: isub
        //   65: istore #4
        //   67: iconst_1
        //   68: istore #7
        //   70: goto -> 82
        //   73: aload_0
        //   74: getfield originalCapturedViewLeft : I
        //   77: istore #4
        //   79: iconst_0
        //   80: istore #7
        //   82: aload_0
        //   83: getfield this$0 : Lcom/google/android/material/behavior/SwipeDismissBehavior;
        //   86: getfield viewDragHelper : Landroidx/customview/widget/ViewDragHelper;
        //   89: iload #4
        //   91: aload_1
        //   92: invokevirtual getTop : ()I
        //   95: invokevirtual settleCapturedViewAt : (II)Z
        //   98: ifeq -> 122
        //   101: aload_1
        //   102: new com/google/android/material/behavior/SwipeDismissBehavior$SettleRunnable
        //   105: dup
        //   106: aload_0
        //   107: getfield this$0 : Lcom/google/android/material/behavior/SwipeDismissBehavior;
        //   110: aload_1
        //   111: iload #7
        //   113: invokespecial <init> : (Lcom/google/android/material/behavior/SwipeDismissBehavior;Landroid/view/View;Z)V
        //   116: invokevirtual postOnAnimation : (Ljava/lang/Runnable;)V
        //   119: goto -> 150
        //   122: iload #7
        //   124: ifeq -> 150
        //   127: aload_0
        //   128: getfield this$0 : Lcom/google/android/material/behavior/SwipeDismissBehavior;
        //   131: getfield listener : Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
        //   134: ifnull -> 150
        //   137: aload_0
        //   138: getfield this$0 : Lcom/google/android/material/behavior/SwipeDismissBehavior;
        //   141: getfield listener : Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
        //   144: aload_1
        //   145: invokeinterface onDismiss : (Landroid/view/View;)V
        //   150: return
      }
      
      public boolean tryCaptureView(View param1View, int param1Int) {
        boolean bool;
        int i = this.activePointerId;
        if ((i == -1 || i == param1Int) && SwipeDismissBehavior.this.canSwipeDismissView(param1View)) {
          bool = true;
        } else {
          bool = false;
        } 
        return bool;
      }
    };
  
  float dragDismissThreshold = 0.5F;
  
  private boolean interceptingEvents;
  
  OnDismissListener listener;
  
  private boolean requestingDisallowInterceptTouchEvent;
  
  private float sensitivity = 0.0F;
  
  private boolean sensitivitySet;
  
  int swipeDirection = 2;
  
  ViewDragHelper viewDragHelper;
  
  static float clamp(float paramFloat1, float paramFloat2, float paramFloat3) {
    return Math.min(Math.max(paramFloat1, paramFloat2), paramFloat3);
  }
  
  static int clamp(int paramInt1, int paramInt2, int paramInt3) {
    return Math.min(Math.max(paramInt1, paramInt2), paramInt3);
  }
  
  private void ensureViewDragHelper(ViewGroup paramViewGroup) {
    if (this.viewDragHelper == null) {
      ViewDragHelper viewDragHelper;
      if (this.sensitivitySet) {
        viewDragHelper = ViewDragHelper.create(paramViewGroup, this.sensitivity, this.dragCallback);
      } else {
        viewDragHelper = ViewDragHelper.create((ViewGroup)viewDragHelper, this.dragCallback);
      } 
      this.viewDragHelper = viewDragHelper;
    } 
  }
  
  static float fraction(float paramFloat1, float paramFloat2, float paramFloat3) {
    return (paramFloat3 - paramFloat1) / (paramFloat2 - paramFloat1);
  }
  
  private void updateAccessibilityActions(View paramView) {
    ViewCompat.removeAccessibilityAction(paramView, 1048576);
    if (canSwipeDismissView(paramView))
      ViewCompat.replaceAccessibilityAction(paramView, AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_DISMISS, null, new AccessibilityViewCommand() {
            final SwipeDismissBehavior this$0;
            
            public boolean perform(View param1View, AccessibilityViewCommand.CommandArguments param1CommandArguments) {
              boolean bool = SwipeDismissBehavior.this.canSwipeDismissView(param1View);
              int i = 0;
              if (bool) {
                if (param1View.getLayoutDirection() == 1)
                  i = 1; 
                if ((SwipeDismissBehavior.this.swipeDirection == 0 && i) || (SwipeDismissBehavior.this.swipeDirection == 1 && !i)) {
                  i = -param1View.getWidth();
                } else {
                  i = param1View.getWidth();
                } 
                ViewCompat.offsetLeftAndRight(param1View, i);
                param1View.setAlpha(0.0F);
                if (SwipeDismissBehavior.this.listener != null)
                  SwipeDismissBehavior.this.listener.onDismiss(param1View); 
                return true;
              } 
              return false;
            }
          }); 
  }
  
  public boolean canSwipeDismissView(View paramView) {
    return true;
  }
  
  public int getDragState() {
    boolean bool;
    ViewDragHelper viewDragHelper = this.viewDragHelper;
    if (viewDragHelper != null) {
      bool = viewDragHelper.getViewDragState();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public OnDismissListener getListener() {
    return this.listener;
  }
  
  public boolean onInterceptTouchEvent(CoordinatorLayout paramCoordinatorLayout, V paramV, MotionEvent paramMotionEvent) {
    boolean bool = this.interceptingEvents;
    int i = paramMotionEvent.getActionMasked();
    boolean bool1 = true;
    if (i != 0) {
      if (i == 1 || i == 3)
        this.interceptingEvents = false; 
    } else {
      bool = paramCoordinatorLayout.isPointInChildBounds((View)paramV, (int)paramMotionEvent.getX(), (int)paramMotionEvent.getY());
      this.interceptingEvents = bool;
    } 
    if (bool) {
      ensureViewDragHelper((ViewGroup)paramCoordinatorLayout);
      if (!this.requestingDisallowInterceptTouchEvent && this.viewDragHelper.shouldInterceptTouchEvent(paramMotionEvent)) {
        bool = bool1;
      } else {
        bool = false;
      } 
      return bool;
    } 
    return false;
  }
  
  public boolean onLayoutChild(CoordinatorLayout paramCoordinatorLayout, V paramV, int paramInt) {
    boolean bool = super.onLayoutChild(paramCoordinatorLayout, (View)paramV, paramInt);
    if (paramV.getImportantForAccessibility() == 0) {
      paramV.setImportantForAccessibility(1);
      updateAccessibilityActions((View)paramV);
    } 
    return bool;
  }
  
  public boolean onTouchEvent(CoordinatorLayout paramCoordinatorLayout, V paramV, MotionEvent paramMotionEvent) {
    if (this.viewDragHelper != null) {
      if (!this.requestingDisallowInterceptTouchEvent || paramMotionEvent.getActionMasked() != 3)
        this.viewDragHelper.processTouchEvent(paramMotionEvent); 
      return true;
    } 
    return false;
  }
  
  public void setDragDismissDistance(float paramFloat) {
    this.dragDismissThreshold = clamp(0.0F, paramFloat, 1.0F);
  }
  
  public void setEndAlphaSwipeDistance(float paramFloat) {
    this.alphaEndSwipeDistance = clamp(0.0F, paramFloat, 1.0F);
  }
  
  public void setListener(OnDismissListener paramOnDismissListener) {
    this.listener = paramOnDismissListener;
  }
  
  public void setSensitivity(float paramFloat) {
    this.sensitivity = paramFloat;
    this.sensitivitySet = true;
  }
  
  public void setStartAlphaSwipeDistance(float paramFloat) {
    this.alphaStartSwipeDistance = clamp(0.0F, paramFloat, 1.0F);
  }
  
  public void setSwipeDirection(int paramInt) {
    this.swipeDirection = paramInt;
  }
  
  public static interface OnDismissListener {
    void onDismiss(View param1View);
    
    void onDragStateChanged(int param1Int);
  }
  
  private class SettleRunnable implements Runnable {
    private final boolean dismiss;
    
    final SwipeDismissBehavior this$0;
    
    private final View view;
    
    SettleRunnable(View param1View, boolean param1Boolean) {
      this.view = param1View;
      this.dismiss = param1Boolean;
    }
    
    public void run() {
      if (SwipeDismissBehavior.this.viewDragHelper != null && SwipeDismissBehavior.this.viewDragHelper.continueSettling(true)) {
        this.view.postOnAnimation(this);
      } else if (this.dismiss && SwipeDismissBehavior.this.listener != null) {
        SwipeDismissBehavior.this.listener.onDismiss(this.view);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\behavior\SwipeDismissBehavior.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */