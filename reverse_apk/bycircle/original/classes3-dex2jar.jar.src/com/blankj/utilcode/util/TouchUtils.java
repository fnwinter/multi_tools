package com.blankj.utilcode.util;

import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public class TouchUtils {
  public static final int DOWN = 8;
  
  public static final int LEFT = 1;
  
  public static final int RIGHT = 4;
  
  public static final int UNKNOWN = 0;
  
  public static final int UP = 2;
  
  private TouchUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void setOnTouchListener(View paramView, OnTouchUtilsListener paramOnTouchUtilsListener) {
    if (paramView != null && paramOnTouchUtilsListener != null)
      paramView.setOnTouchListener(paramOnTouchUtilsListener); 
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Direction {}
  
  public static abstract class OnTouchUtilsListener implements View.OnTouchListener {
    private static final int MIN_TAP_TIME = 1000;
    
    private static final int STATE_DOWN = 0;
    
    private static final int STATE_MOVE = 1;
    
    private static final int STATE_STOP = 2;
    
    private int direction;
    
    private int downX;
    
    private int downY;
    
    private int lastX;
    
    private int lastY;
    
    private int maximumFlingVelocity;
    
    private int minimumFlingVelocity;
    
    private int state;
    
    private int touchSlop;
    
    private VelocityTracker velocityTracker;
    
    public OnTouchUtilsListener() {
      resetTouch(-1, -1);
    }
    
    private void resetTouch(int param1Int1, int param1Int2) {
      this.downX = param1Int1;
      this.downY = param1Int2;
      this.lastX = param1Int1;
      this.lastY = param1Int2;
      this.state = 0;
      this.direction = 0;
      VelocityTracker velocityTracker = this.velocityTracker;
      if (velocityTracker != null)
        velocityTracker.clear(); 
    }
    
    public abstract boolean onDown(View param1View, int param1Int1, int param1Int2, MotionEvent param1MotionEvent);
    
    public abstract boolean onMove(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4, int param1Int5, int param1Int6, int param1Int7, MotionEvent param1MotionEvent);
    
    public abstract boolean onStop(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4, int param1Int5, int param1Int6, int param1Int7, MotionEvent param1MotionEvent);
    
    public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
      if (this.touchSlop == 0)
        this.touchSlop = ViewConfiguration.get(param1View.getContext()).getScaledTouchSlop(); 
      if (this.maximumFlingVelocity == 0)
        this.maximumFlingVelocity = ViewConfiguration.get(param1View.getContext()).getScaledMaximumFlingVelocity(); 
      if (this.minimumFlingVelocity == 0)
        this.minimumFlingVelocity = ViewConfiguration.get(param1View.getContext()).getScaledMinimumFlingVelocity(); 
      if (this.velocityTracker == null)
        this.velocityTracker = VelocityTracker.obtain(); 
      this.velocityTracker.addMovement(param1MotionEvent);
      int i = param1MotionEvent.getAction();
      if (i != 0) {
        if (i != 1)
          if (i != 2) {
            if (i != 3)
              return false; 
          } else {
            return onUtilsMove(param1View, param1MotionEvent);
          }  
        return onUtilsStop(param1View, param1MotionEvent);
      } 
      return onUtilsDown(param1View, param1MotionEvent);
    }
    
    public boolean onUtilsDown(View param1View, MotionEvent param1MotionEvent) {
      int i = (int)param1MotionEvent.getRawX();
      int j = (int)param1MotionEvent.getRawY();
      resetTouch(i, j);
      param1View.setPressed(true);
      return onDown(param1View, i, j, param1MotionEvent);
    }
    
    public boolean onUtilsMove(View param1View, MotionEvent param1MotionEvent) {
      int i = (int)param1MotionEvent.getRawX();
      int j = (int)param1MotionEvent.getRawY();
      if (this.downX == -1) {
        resetTouch(i, j);
        param1View.setPressed(true);
      } 
      if (this.state != 1) {
        if (Math.abs(i - this.lastX) < this.touchSlop && Math.abs(j - this.lastY) < this.touchSlop)
          return true; 
        this.state = 1;
        if (Math.abs(i - this.lastX) >= Math.abs(j - this.lastY)) {
          if (i - this.lastX < 0) {
            this.direction = 1;
          } else {
            this.direction = 4;
          } 
        } else if (j - this.lastY < 0) {
          this.direction = 2;
        } else {
          this.direction = 8;
        } 
      } 
      boolean bool = onMove(param1View, this.direction, i, j, i - this.lastX, j - this.lastY, i - this.downX, j - this.downY, param1MotionEvent);
      this.lastX = i;
      this.lastY = j;
      return bool;
    }
    
    public boolean onUtilsStop(View param1View, MotionEvent param1MotionEvent) {
      boolean bool1;
      boolean bool2;
      int i = (int)param1MotionEvent.getRawX();
      int j = (int)param1MotionEvent.getRawY();
      VelocityTracker velocityTracker = this.velocityTracker;
      if (velocityTracker != null) {
        velocityTracker.computeCurrentVelocity(1000, this.maximumFlingVelocity);
        bool2 = (int)this.velocityTracker.getXVelocity();
        int k = (int)this.velocityTracker.getYVelocity();
        this.velocityTracker.recycle();
        bool1 = bool2;
        if (Math.abs(bool2) < this.minimumFlingVelocity)
          bool1 = false; 
        bool2 = k;
        if (Math.abs(k) < this.minimumFlingVelocity)
          bool2 = false; 
        this.velocityTracker = null;
      } else {
        bool1 = false;
        bool2 = false;
      } 
      param1View.setPressed(false);
      boolean bool = onStop(param1View, this.direction, i, j, i - this.downX, j - this.downY, bool1, bool2, param1MotionEvent);
      if (param1MotionEvent.getAction() == 1 && this.state == 0)
        if (param1MotionEvent.getEventTime() - param1MotionEvent.getDownTime() <= 1000L) {
          param1View.performClick();
        } else {
          param1View.performLongClick();
        }  
      resetTouch(-1, -1);
      return bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\TouchUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */