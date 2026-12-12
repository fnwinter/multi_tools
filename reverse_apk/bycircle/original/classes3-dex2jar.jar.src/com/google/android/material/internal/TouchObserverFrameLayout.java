package com.google.android.material.internal;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;

public class TouchObserverFrameLayout extends FrameLayout {
  private View.OnTouchListener onTouchListener;
  
  public TouchObserverFrameLayout(Context paramContext) {
    super(paramContext);
  }
  
  public TouchObserverFrameLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public TouchObserverFrameLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    View.OnTouchListener onTouchListener = this.onTouchListener;
    if (onTouchListener != null)
      onTouchListener.onTouch((View)this, paramMotionEvent); 
    return super.onInterceptTouchEvent(paramMotionEvent);
  }
  
  public void setOnTouchListener(View.OnTouchListener paramOnTouchListener) {
    this.onTouchListener = paramOnTouchListener;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\TouchObserverFrameLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */