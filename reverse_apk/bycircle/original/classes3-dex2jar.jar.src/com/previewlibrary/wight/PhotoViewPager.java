package com.previewlibrary.wight;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import androidx.viewpager.widget.ViewPager;

public class PhotoViewPager extends ViewPager {
  public PhotoViewPager(Context paramContext) {
    super(paramContext);
  }
  
  public PhotoViewPager(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    try {
      return super.onInterceptTouchEvent(paramMotionEvent);
    } catch (IllegalArgumentException illegalArgumentException) {
      illegalArgumentException.printStackTrace();
      return false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\wight\PhotoViewPager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */