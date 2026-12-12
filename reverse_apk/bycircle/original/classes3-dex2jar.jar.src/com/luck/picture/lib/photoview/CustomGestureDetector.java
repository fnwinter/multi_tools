package com.luck.picture.lib.photoview;

import android.content.Context;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;

class CustomGestureDetector {
  private static final int INVALID_POINTER_ID = -1;
  
  private int mActivePointerId = -1;
  
  private int mActivePointerIndex = 0;
  
  private final ScaleGestureDetector mDetector;
  
  private boolean mIsDragging;
  
  private float mLastTouchX;
  
  private float mLastTouchY;
  
  private OnGestureListener mListener;
  
  private final float mMinimumVelocity;
  
  private final float mTouchSlop;
  
  private VelocityTracker mVelocityTracker;
  
  CustomGestureDetector(Context paramContext, OnGestureListener paramOnGestureListener) {
    ViewConfiguration viewConfiguration = ViewConfiguration.get(paramContext);
    this.mMinimumVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
    this.mTouchSlop = viewConfiguration.getScaledTouchSlop();
    this.mListener = paramOnGestureListener;
    this.mDetector = new ScaleGestureDetector(paramContext, new ScaleGestureDetector.OnScaleGestureListener() {
          private float lastFocusX;
          
          private float lastFocusY = 0.0F;
          
          final CustomGestureDetector this$0;
          
          public boolean onScale(ScaleGestureDetector param1ScaleGestureDetector) {
            float f = param1ScaleGestureDetector.getScaleFactor();
            if (Float.isNaN(f) || Float.isInfinite(f))
              return false; 
            if (f >= 0.0F) {
              CustomGestureDetector.this.mListener.onScale(f, param1ScaleGestureDetector.getFocusX(), param1ScaleGestureDetector.getFocusY(), param1ScaleGestureDetector.getFocusX() - this.lastFocusX, param1ScaleGestureDetector.getFocusY() - this.lastFocusY);
              this.lastFocusX = param1ScaleGestureDetector.getFocusX();
              this.lastFocusY = param1ScaleGestureDetector.getFocusY();
            } 
            return true;
          }
          
          public boolean onScaleBegin(ScaleGestureDetector param1ScaleGestureDetector) {
            this.lastFocusX = param1ScaleGestureDetector.getFocusX();
            this.lastFocusY = param1ScaleGestureDetector.getFocusY();
            return true;
          }
          
          public void onScaleEnd(ScaleGestureDetector param1ScaleGestureDetector) {}
        });
  }
  
  private float getActiveX(MotionEvent paramMotionEvent) {
    try {
      return paramMotionEvent.getX(this.mActivePointerIndex);
    } catch (Exception exception) {
      return paramMotionEvent.getX();
    } 
  }
  
  private float getActiveY(MotionEvent paramMotionEvent) {
    try {
      return paramMotionEvent.getY(this.mActivePointerIndex);
    } catch (Exception exception) {
      return paramMotionEvent.getY();
    } 
  }
  
  private boolean processTouchEvent(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getAction() & 0xFF;
    boolean bool = false;
    if (i != 0) {
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i == 6) {
              i = Util.getPointerIndex(paramMotionEvent.getAction());
              if (paramMotionEvent.getPointerId(i) == this.mActivePointerId) {
                if (i == 0) {
                  i = 1;
                } else {
                  i = 0;
                } 
                this.mActivePointerId = paramMotionEvent.getPointerId(i);
                this.mLastTouchX = paramMotionEvent.getX(i);
                this.mLastTouchY = paramMotionEvent.getY(i);
              } 
            } 
          } else {
            this.mActivePointerId = -1;
            VelocityTracker velocityTracker = this.mVelocityTracker;
            if (velocityTracker != null) {
              velocityTracker.recycle();
              this.mVelocityTracker = null;
            } 
          } 
        } else {
          float f3 = getActiveX(paramMotionEvent);
          float f4 = getActiveY(paramMotionEvent);
          float f2 = f3 - this.mLastTouchX;
          float f1 = f4 - this.mLastTouchY;
          if (!this.mIsDragging) {
            boolean bool1;
            if (Math.sqrt((f2 * f2 + f1 * f1)) >= this.mTouchSlop) {
              bool1 = true;
            } else {
              bool1 = false;
            } 
            this.mIsDragging = bool1;
          } 
          if (this.mIsDragging) {
            this.mListener.onDrag(f2, f1);
            this.mLastTouchX = f3;
            this.mLastTouchY = f4;
            VelocityTracker velocityTracker = this.mVelocityTracker;
            if (velocityTracker != null)
              velocityTracker.addMovement(paramMotionEvent); 
          } 
        } 
      } else {
        this.mActivePointerId = -1;
        if (this.mIsDragging && this.mVelocityTracker != null) {
          this.mLastTouchX = getActiveX(paramMotionEvent);
          this.mLastTouchY = getActiveY(paramMotionEvent);
          this.mVelocityTracker.addMovement(paramMotionEvent);
          this.mVelocityTracker.computeCurrentVelocity(1000);
          float f2 = this.mVelocityTracker.getXVelocity();
          float f1 = this.mVelocityTracker.getYVelocity();
          if (Math.max(Math.abs(f2), Math.abs(f1)) >= this.mMinimumVelocity)
            this.mListener.onFling(this.mLastTouchX, this.mLastTouchY, -f2, -f1); 
        } 
        VelocityTracker velocityTracker = this.mVelocityTracker;
        if (velocityTracker != null) {
          velocityTracker.recycle();
          this.mVelocityTracker = null;
        } 
      } 
    } else {
      this.mActivePointerId = paramMotionEvent.getPointerId(0);
      VelocityTracker velocityTracker = VelocityTracker.obtain();
      this.mVelocityTracker = velocityTracker;
      if (velocityTracker != null)
        velocityTracker.addMovement(paramMotionEvent); 
      this.mLastTouchX = getActiveX(paramMotionEvent);
      this.mLastTouchY = getActiveY(paramMotionEvent);
      this.mIsDragging = false;
    } 
    int j = this.mActivePointerId;
    i = bool;
    if (j != -1)
      i = j; 
    this.mActivePointerIndex = paramMotionEvent.findPointerIndex(i);
    return true;
  }
  
  public boolean isDragging() {
    return this.mIsDragging;
  }
  
  public boolean isScaling() {
    return this.mDetector.isInProgress();
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    try {
      this.mDetector.onTouchEvent(paramMotionEvent);
      return processTouchEvent(paramMotionEvent);
    } catch (IllegalArgumentException illegalArgumentException) {
      return true;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\photoview\CustomGestureDetector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */