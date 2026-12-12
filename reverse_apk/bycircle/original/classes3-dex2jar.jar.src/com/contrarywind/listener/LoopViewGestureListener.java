package com.contrarywind.listener;

import android.view.GestureDetector;
import android.view.MotionEvent;
import com.contrarywind.view.WheelView;

public final class LoopViewGestureListener extends GestureDetector.SimpleOnGestureListener {
  private final WheelView wheelView;
  
  public LoopViewGestureListener(WheelView paramWheelView) {
    this.wheelView = paramWheelView;
  }
  
  public final boolean onFling(MotionEvent paramMotionEvent1, MotionEvent paramMotionEvent2, float paramFloat1, float paramFloat2) {
    this.wheelView.scrollBy(paramFloat2);
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\contrarywind\listener\LoopViewGestureListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */