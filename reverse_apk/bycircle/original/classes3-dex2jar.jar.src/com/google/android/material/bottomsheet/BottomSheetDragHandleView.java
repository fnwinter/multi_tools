package com.google.android.material.bottomsheet;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import androidx.core.view.accessibility.AccessibilityViewCommand;
import com.google.android.material.R;
import com.google.android.material.theme.overlay.MaterialThemeOverlay;

public class BottomSheetDragHandleView extends AppCompatImageView implements AccessibilityManager.AccessibilityStateChangeListener {
  private static final int DEF_STYLE_RES = R.style.Widget_Material3_BottomSheet_DragHandle;
  
  private final AccessibilityManager accessibilityManager;
  
  private BottomSheetBehavior<?> bottomSheetBehavior;
  
  private final BottomSheetBehavior.BottomSheetCallback bottomSheetCallback = new BottomSheetBehavior.BottomSheetCallback() {
      final BottomSheetDragHandleView this$0;
      
      public void onSlide(View param1View, float param1Float) {}
      
      public void onStateChanged(View param1View, int param1Int) {
        BottomSheetDragHandleView.this.onBottomSheetStateChanged(param1Int);
      }
    };
  
  private final String clickToCollapseActionLabel = getResources().getString(R.string.bottomsheet_action_collapse);
  
  private boolean clickToExpand;
  
  private final String clickToExpandActionLabel = getResources().getString(R.string.bottomsheet_action_expand);
  
  private final GestureDetector gestureDetector;
  
  private final GestureDetector.OnGestureListener gestureListener;
  
  private boolean hasClickListener = false;
  
  private boolean hasTouchListener = false;
  
  public BottomSheetDragHandleView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BottomSheetDragHandleView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.bottomSheetDragHandleStyle);
  }
  
  public BottomSheetDragHandleView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(MaterialThemeOverlay.wrap(paramContext, paramAttributeSet, paramInt, DEF_STYLE_RES), paramAttributeSet, paramInt);
    GestureDetector.SimpleOnGestureListener simpleOnGestureListener = new GestureDetector.SimpleOnGestureListener() {
        final BottomSheetDragHandleView this$0;
        
        public boolean onDoubleTap(MotionEvent param1MotionEvent) {
          if (BottomSheetDragHandleView.this.bottomSheetBehavior != null && BottomSheetDragHandleView.this.bottomSheetBehavior.isHideable()) {
            BottomSheetDragHandleView.this.bottomSheetBehavior.setState(5);
            return true;
          } 
          return super.onDoubleTap(param1MotionEvent);
        }
        
        public boolean onDown(MotionEvent param1MotionEvent) {
          return BottomSheetDragHandleView.this.isClickable();
        }
        
        public boolean onSingleTapConfirmed(MotionEvent param1MotionEvent) {
          return BottomSheetDragHandleView.this.expandOrCollapseBottomSheetIfPossible();
        }
      };
    this.gestureListener = (GestureDetector.OnGestureListener)simpleOnGestureListener;
    paramContext = getContext();
    this.gestureDetector = new GestureDetector(paramContext, (GestureDetector.OnGestureListener)simpleOnGestureListener, new Handler(Looper.getMainLooper()));
    this.accessibilityManager = (AccessibilityManager)paramContext.getSystemService("accessibility");
    ViewCompat.setAccessibilityDelegate((View)this, new AccessibilityDelegateCompat() {
          final BottomSheetDragHandleView this$0;
          
          public void onPopulateAccessibilityEvent(View param1View, AccessibilityEvent param1AccessibilityEvent) {
            super.onPopulateAccessibilityEvent(param1View, param1AccessibilityEvent);
            if (param1AccessibilityEvent.getEventType() == 1)
              BottomSheetDragHandleView.this.expandOrCollapseBottomSheetIfPossible(); 
          }
        });
  }
  
  private boolean expandOrCollapseBottomSheetIfPossible() {
    boolean bool = hasAttachedBehavior();
    byte b1 = 0;
    if (!bool)
      return false; 
    byte b2 = b1;
    if (!this.bottomSheetBehavior.isFitToContents()) {
      b2 = b1;
      if (!this.bottomSheetBehavior.shouldSkipHalfExpandedStateWhenDragging())
        b2 = 1; 
    } 
    int i = this.bottomSheetBehavior.getState();
    byte b3 = 6;
    b1 = 3;
    if (i == 4) {
      if (b2 != 0)
        b1 = b3; 
    } else if (i == 3) {
      if (b2 != 0) {
        b1 = b3;
      } else {
        b1 = 4;
      } 
    } else if (!this.clickToExpand) {
      b1 = 4;
    } 
    this.bottomSheetBehavior.setState(b1);
    return true;
  }
  
  private BottomSheetBehavior<?> findParentBottomSheetBehavior() {
    BottomSheetDragHandleView bottomSheetDragHandleView = this;
    while (true) {
      View view = getParentView((View)bottomSheetDragHandleView);
      if (view != null) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        View view1 = view;
        if (layoutParams instanceof CoordinatorLayout.LayoutParams) {
          CoordinatorLayout.Behavior behavior = ((CoordinatorLayout.LayoutParams)layoutParams).getBehavior();
          view1 = view;
          if (behavior instanceof BottomSheetBehavior)
            return (BottomSheetBehavior)behavior; 
        } 
        continue;
      } 
      return null;
    } 
  }
  
  private static View getParentView(View paramView) {
    ViewParent viewParent = paramView.getParent();
    if (viewParent instanceof View) {
      View view = (View)viewParent;
    } else {
      viewParent = null;
    } 
    return (View)viewParent;
  }
  
  private boolean hasAttachedBehavior() {
    boolean bool;
    if (this.bottomSheetBehavior != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void onBottomSheetStateChanged(int paramInt) {
    String str;
    if (paramInt == 4) {
      this.clickToExpand = true;
    } else if (paramInt == 3) {
      this.clickToExpand = false;
    } 
    AccessibilityNodeInfoCompat.AccessibilityActionCompat accessibilityActionCompat = AccessibilityNodeInfoCompat.AccessibilityActionCompat.ACTION_CLICK;
    if (this.clickToExpand) {
      str = this.clickToExpandActionLabel;
    } else {
      str = this.clickToCollapseActionLabel;
    } 
    ViewCompat.replaceAccessibilityAction((View)this, accessibilityActionCompat, str, new BottomSheetDragHandleView$$ExternalSyntheticLambda0(this));
  }
  
  private void setBottomSheetBehavior(BottomSheetBehavior<?> paramBottomSheetBehavior) {
    BottomSheetBehavior<?> bottomSheetBehavior = this.bottomSheetBehavior;
    if (bottomSheetBehavior != null) {
      bottomSheetBehavior.removeBottomSheetCallback(this.bottomSheetCallback);
      this.bottomSheetBehavior.setAccessibilityDelegateView(null);
      this.bottomSheetBehavior.setDragHandleView(null);
    } 
    this.bottomSheetBehavior = paramBottomSheetBehavior;
    if (paramBottomSheetBehavior != null) {
      paramBottomSheetBehavior.setAccessibilityDelegateView((View)this);
      this.bottomSheetBehavior.setDragHandleView(this);
      onBottomSheetStateChanged(this.bottomSheetBehavior.getState());
      this.bottomSheetBehavior.addBottomSheetCallback(this.bottomSheetCallback);
    } 
    setClickable(hasAttachedBehavior());
  }
  
  public void onAccessibilityStateChanged(boolean paramBoolean) {}
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    setBottomSheetBehavior(findParentBottomSheetBehavior());
    AccessibilityManager accessibilityManager = this.accessibilityManager;
    if (accessibilityManager != null) {
      accessibilityManager.addAccessibilityStateChangeListener(this);
      onAccessibilityStateChanged(this.accessibilityManager.isEnabled());
    } 
  }
  
  protected void onDetachedFromWindow() {
    AccessibilityManager accessibilityManager = this.accessibilityManager;
    if (accessibilityManager != null)
      accessibilityManager.removeAccessibilityStateChangeListener(this); 
    setBottomSheetBehavior((BottomSheetBehavior<?>)null);
    super.onDetachedFromWindow();
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    return (this.hasClickListener || this.hasTouchListener) ? super.onTouchEvent(paramMotionEvent) : this.gestureDetector.onTouchEvent(paramMotionEvent);
  }
  
  public void setOnClickListener(View.OnClickListener paramOnClickListener) {
    boolean bool;
    if (paramOnClickListener != null) {
      bool = true;
    } else {
      bool = false;
    } 
    this.hasClickListener = bool;
    super.setOnClickListener(paramOnClickListener);
  }
  
  public void setOnTouchListener(View.OnTouchListener paramOnTouchListener) {
    boolean bool;
    if (paramOnTouchListener != null) {
      bool = true;
    } else {
      bool = false;
    } 
    this.hasTouchListener = bool;
    super.setOnTouchListener(paramOnTouchListener);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\bottomsheet\BottomSheetDragHandleView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */