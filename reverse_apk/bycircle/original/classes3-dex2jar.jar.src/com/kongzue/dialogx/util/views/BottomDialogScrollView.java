package com.kongzue.dialogx.util.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ScrollView;
import com.kongzue.dialogx.interfaces.ScrollController;

public class BottomDialogScrollView extends ScrollView implements ScrollController {
  boolean lockScroll;
  
  public BottomDialogScrollView(Context paramContext) {
    super(paramContext);
  }
  
  public BottomDialogScrollView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public BottomDialogScrollView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public BottomDialogScrollView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  public int getScrollDistance() {
    return getScrollY();
  }
  
  public boolean isCanScroll() {
    boolean bool2 = false;
    View view = getChildAt(0);
    boolean bool1 = bool2;
    if (view != null) {
      int i = view.getHeight();
      bool1 = bool2;
      if (getHeight() < i)
        bool1 = true; 
    } 
    return bool1;
  }
  
  public boolean isLockScroll() {
    return this.lockScroll;
  }
  
  public void lockScroll(boolean paramBoolean) {
    this.lockScroll = paramBoolean;
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    return this.lockScroll ? false : super.onTouchEvent(paramMotionEvent);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\BottomDialogScrollView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */