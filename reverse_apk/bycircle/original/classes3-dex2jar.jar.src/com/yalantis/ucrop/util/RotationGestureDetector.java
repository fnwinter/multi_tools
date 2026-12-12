package com.yalantis.ucrop.util;

import android.view.MotionEvent;

public class RotationGestureDetector {
  private static final int INVALID_POINTER_INDEX = -1;
  
  private float fX;
  
  private float fY;
  
  private float mAngle;
  
  private boolean mIsFirstTouch;
  
  private OnRotationGestureListener mListener;
  
  private int mPointerIndex1;
  
  private int mPointerIndex2;
  
  private float sX;
  
  private float sY;
  
  public RotationGestureDetector(OnRotationGestureListener paramOnRotationGestureListener) {
    this.mListener = paramOnRotationGestureListener;
    this.mPointerIndex1 = -1;
    this.mPointerIndex2 = -1;
  }
  
  private float calculateAngleBetweenLines(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float paramFloat5, float paramFloat6, float paramFloat7, float paramFloat8) {
    return calculateAngleDelta((float)Math.toDegrees((float)Math.atan2((paramFloat2 - paramFloat4), (paramFloat1 - paramFloat3))), (float)Math.toDegrees((float)Math.atan2((paramFloat6 - paramFloat8), (paramFloat5 - paramFloat7))));
  }
  
  private float calculateAngleDelta(float paramFloat1, float paramFloat2) {
    paramFloat1 = paramFloat2 % 360.0F - paramFloat1 % 360.0F;
    this.mAngle = paramFloat1;
    if (paramFloat1 < -180.0F) {
      this.mAngle = paramFloat1 + 360.0F;
    } else if (paramFloat1 > 180.0F) {
      this.mAngle = paramFloat1 - 360.0F;
    } 
    return this.mAngle;
  }
  
  public float getAngle() {
    return this.mAngle;
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    OnRotationGestureListener onRotationGestureListener;
    int i = paramMotionEvent.getActionMasked();
    if (i != 0) {
      if (i != 1) {
        if (i != 2) {
          if (i != 5) {
            if (i == 6)
              this.mPointerIndex2 = -1; 
          } else {
            this.fX = paramMotionEvent.getX();
            this.fY = paramMotionEvent.getY();
            this.mPointerIndex2 = paramMotionEvent.findPointerIndex(paramMotionEvent.getPointerId(paramMotionEvent.getActionIndex()));
            this.mAngle = 0.0F;
            this.mIsFirstTouch = true;
          } 
        } else if (this.mPointerIndex1 != -1 && this.mPointerIndex2 != -1 && paramMotionEvent.getPointerCount() > this.mPointerIndex2) {
          float f1 = paramMotionEvent.getX(this.mPointerIndex1);
          float f2 = paramMotionEvent.getY(this.mPointerIndex1);
          float f3 = paramMotionEvent.getX(this.mPointerIndex2);
          float f4 = paramMotionEvent.getY(this.mPointerIndex2);
          if (this.mIsFirstTouch) {
            this.mAngle = 0.0F;
            this.mIsFirstTouch = false;
          } else {
            calculateAngleBetweenLines(this.fX, this.fY, this.sX, this.sY, f3, f4, f1, f2);
          } 
          onRotationGestureListener = this.mListener;
          if (onRotationGestureListener != null)
            onRotationGestureListener.onRotation(this); 
          this.fX = f3;
          this.fY = f4;
          this.sX = f1;
          this.sY = f2;
        } 
      } else {
        this.mPointerIndex1 = -1;
      } 
    } else {
      this.sX = onRotationGestureListener.getX();
      this.sY = onRotationGestureListener.getY();
      this.mPointerIndex1 = onRotationGestureListener.findPointerIndex(onRotationGestureListener.getPointerId(0));
      this.mAngle = 0.0F;
      this.mIsFirstTouch = true;
    } 
    return true;
  }
  
  public static interface OnRotationGestureListener {
    boolean onRotation(RotationGestureDetector param1RotationGestureDetector);
  }
  
  public static class SimpleOnRotationGestureListener implements OnRotationGestureListener {
    public boolean onRotation(RotationGestureDetector param1RotationGestureDetector) {
      return false;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\RotationGestureDetector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */