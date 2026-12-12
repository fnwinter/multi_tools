package com.lxj.xpopup.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.core.view.ViewCompat;
import androidx.customview.widget.ViewDragHelper;
import com.lxj.xpopup.enums.DragOrientation;

public class PositionPopupContainer extends FrameLayout {
  private static final String TAG = "PositionPopupContainer";
  
  boolean canIntercept = false;
  
  ViewDragHelper.Callback cb = new ViewDragHelper.Callback() {
      final PositionPopupContainer this$0;
      
      public int clampViewPositionHorizontal(View param1View, int param1Int1, int param1Int2) {
        if (PositionPopupContainer.this.dragOrientation == DragOrientation.DragToLeft) {
          if (param1Int2 >= 0)
            param1Int1 = 0; 
          return param1Int1;
        } 
        if (PositionPopupContainer.this.dragOrientation != DragOrientation.DragToRight || param1Int2 <= 0)
          param1Int1 = 0; 
        return param1Int1;
      }
      
      public int clampViewPositionVertical(View param1View, int param1Int1, int param1Int2) {
        if (PositionPopupContainer.this.dragOrientation == DragOrientation.DragToUp) {
          if (param1Int2 >= 0)
            param1Int1 = 0; 
          return param1Int1;
        } 
        if (PositionPopupContainer.this.dragOrientation != DragOrientation.DragToBottom || param1Int2 <= 0)
          param1Int1 = 0; 
        return param1Int1;
      }
      
      public int getViewHorizontalDragRange(View param1View) {
        return (PositionPopupContainer.this.dragOrientation == DragOrientation.DragToLeft || PositionPopupContainer.this.dragOrientation == DragOrientation.DragToRight) ? 1 : 0;
      }
      
      public int getViewVerticalDragRange(View param1View) {
        return (PositionPopupContainer.this.dragOrientation == DragOrientation.DragToUp || PositionPopupContainer.this.dragOrientation == DragOrientation.DragToBottom) ? 1 : 0;
      }
      
      public void onViewPositionChanged(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
        super.onViewPositionChanged(param1View, param1Int1, param1Int2, param1Int3, param1Int4);
      }
      
      public void onViewReleased(View param1View, float param1Float1, float param1Float2) {
        super.onViewReleased(param1View, param1Float1, param1Float2);
        param1Float1 = param1View.getMeasuredWidth() * PositionPopupContainer.this.dragRatio;
        param1Float2 = param1View.getMeasuredHeight() * PositionPopupContainer.this.dragRatio;
        if ((PositionPopupContainer.this.dragOrientation == DragOrientation.DragToLeft && param1View.getLeft() < -param1Float1) || (PositionPopupContainer.this.dragOrientation == DragOrientation.DragToRight && param1View.getRight() > param1View.getMeasuredWidth() + param1Float1) || (PositionPopupContainer.this.dragOrientation == DragOrientation.DragToUp && param1View.getTop() < -param1Float2) || (PositionPopupContainer.this.dragOrientation == DragOrientation.DragToBottom && param1View.getBottom() > param1View.getMeasuredHeight() + param1Float2)) {
          PositionPopupContainer.this.positionDragListener.onDismiss();
        } else {
          PositionPopupContainer.this.dragHelper.smoothSlideViewTo(param1View, 0, 0);
          ViewCompat.postInvalidateOnAnimation((View)PositionPopupContainer.this);
        } 
      }
      
      public boolean tryCaptureView(View param1View, int param1Int) {
        boolean bool;
        if (param1View == PositionPopupContainer.this.child && PositionPopupContainer.this.enableDrag) {
          bool = true;
        } else {
          bool = false;
        } 
        return bool;
      }
    };
  
  public View child;
  
  private ViewDragHelper dragHelper;
  
  public DragOrientation dragOrientation = DragOrientation.DragToUp;
  
  public float dragRatio = 0.2F;
  
  public boolean enableDrag = false;
  
  private OnPositionDragListener positionDragListener;
  
  int touchSlop;
  
  private float touchX;
  
  private float touchY;
  
  public PositionPopupContainer(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public PositionPopupContainer(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public PositionPopupContainer(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void init() {
    this.dragHelper = ViewDragHelper.create((ViewGroup)this, this.cb);
    this.touchSlop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
  }
  
  public void computeScroll() {
    super.computeScroll();
    if (this.dragHelper.continueSettling(false))
      ViewCompat.postInvalidateOnAnimation((View)this); 
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getPointerCount();
    boolean bool = true;
    if (i > 1 || !this.enableDrag)
      return super.dispatchTouchEvent(paramMotionEvent); 
    try {
      i = paramMotionEvent.getAction();
      if (i != 0) {
        if (i != 1)
          if (i != 2) {
            if (i != 3)
              return super.dispatchTouchEvent(paramMotionEvent); 
          } else {
            float f4 = paramMotionEvent.getX();
            float f1 = this.touchX;
            float f2 = paramMotionEvent.getY();
            float f3 = this.touchY;
            if (Math.sqrt(Math.pow((f4 - f1), 2.0D) + Math.pow((f2 - f3), 2.0D)) <= this.touchSlop)
              bool = false; 
            this.canIntercept = bool;
            this.touchX = paramMotionEvent.getX();
            this.touchY = paramMotionEvent.getY();
            return super.dispatchTouchEvent(paramMotionEvent);
          }  
        this.touchX = 0.0F;
        this.touchY = 0.0F;
      } else {
        this.touchX = paramMotionEvent.getX();
        this.touchY = paramMotionEvent.getY();
      } 
    } catch (Exception exception) {}
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    if (!this.enableDrag)
      return super.onInterceptTouchEvent(paramMotionEvent); 
    this.dragHelper.shouldInterceptTouchEvent(paramMotionEvent);
    return (this.dragHelper.shouldInterceptTouchEvent(paramMotionEvent) || this.canIntercept);
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.child = getChildAt(0);
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    if (paramMotionEvent.getPointerCount() > 1 || !this.enableDrag)
      return false; 
    try {
      this.dragHelper.processTouchEvent(paramMotionEvent);
    } catch (Exception exception) {}
    return true;
  }
  
  public void setOnPositionDragChangeListener(OnPositionDragListener paramOnPositionDragListener) {
    this.positionDragListener = paramOnPositionDragListener;
  }
  
  public static interface OnPositionDragListener {
    void onDismiss();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\PositionPopupContainer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */