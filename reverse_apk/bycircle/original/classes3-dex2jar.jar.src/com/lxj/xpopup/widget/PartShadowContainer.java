package com.lxj.xpopup.widget;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.interfaces.OnClickOutsideListener;
import com.lxj.xpopup.util.XPopupUtils;
import java.util.ArrayList;

public class PartShadowContainer extends FrameLayout {
  private OnClickOutsideListener listener;
  
  public ArrayList<Rect> notDismissArea;
  
  public BasePopupView popupView;
  
  private float x;
  
  private float y;
  
  public PartShadowContainer(Context paramContext) {
    super(paramContext);
  }
  
  public PartShadowContainer(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public PartShadowContainer(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    View view = getChildAt(0);
    int[] arrayOfInt = new int[2];
    view.getLocationInWindow(arrayOfInt);
    int i = arrayOfInt[0];
    Rect rect = new Rect(i, arrayOfInt[1], view.getMeasuredWidth() + i, arrayOfInt[1] + view.getMeasuredHeight());
    if (!XPopupUtils.isInRect(paramMotionEvent.getRawX(), paramMotionEvent.getRawY(), rect)) {
      OnClickOutsideListener onClickOutsideListener;
      i = paramMotionEvent.getAction();
      if (i != 0) {
        if (i == 1 || i == 2 || i == 3) {
          float f4 = paramMotionEvent.getX();
          float f1 = this.x;
          float f2 = paramMotionEvent.getY();
          float f3 = this.y;
          if ((float)Math.sqrt(Math.pow((f4 - f1), 2.0D) + Math.pow((f2 - f3), 2.0D)) < ViewConfiguration.get(getContext()).getScaledTouchSlop()) {
            ArrayList<Rect> arrayList = this.notDismissArea;
            if (arrayList != null && !arrayList.isEmpty()) {
              for (Rect rect1 : this.notDismissArea) {
                if (XPopupUtils.isInRect(paramMotionEvent.getRawX(), paramMotionEvent.getRawY(), rect1))
                  // Byte code: goto -> 272 
              } 
              onClickOutsideListener = this.listener;
              if (onClickOutsideListener != null)
                onClickOutsideListener.onClickOutside(); 
            } else {
              onClickOutsideListener = this.listener;
              if (onClickOutsideListener != null)
                onClickOutsideListener.onClickOutside(); 
            } 
          } 
          this.x = 0.0F;
          this.y = 0.0F;
        } 
      } else {
        this.x = onClickOutsideListener.getX();
        this.y = onClickOutsideListener.getY();
      } 
    } 
    return true;
  }
  
  public void setOnClickOutsideListener(OnClickOutsideListener paramOnClickOutsideListener) {
    this.listener = paramOnClickOutsideListener;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\PartShadowContainer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */