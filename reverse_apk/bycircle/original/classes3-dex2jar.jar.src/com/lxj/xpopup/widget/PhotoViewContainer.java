package com.lxj.xpopup.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.core.view.ViewCompat;
import androidx.customview.widget.ViewDragHelper;
import androidx.viewpager.widget.ViewPager;
import com.lxj.xpopup.interfaces.OnDragChangeListener;
import com.lxj.xpopup.photoview.PhotoView;

public class PhotoViewContainer extends FrameLayout {
  private static final String TAG = "PhotoViewContainer";
  
  private int HideTopThreshold = 80;
  
  ViewDragHelper.Callback cb = new ViewDragHelper.Callback() {
      final PhotoViewContainer this$0;
      
      public int clampViewPositionVertical(View param1View, int param1Int1, int param1Int2) {
        param1Int1 = PhotoViewContainer.this.viewPager.getTop() + param1Int2 / 2;
        return (param1Int1 >= 0) ? Math.min(param1Int1, PhotoViewContainer.this.maxOffset) : -Math.min(-param1Int1, PhotoViewContainer.this.maxOffset);
      }
      
      public int getViewVerticalDragRange(View param1View) {
        return 1;
      }
      
      public void onViewPositionChanged(View param1View, int param1Int1, int param1Int2, int param1Int3, int param1Int4) {
        super.onViewPositionChanged(param1View, param1Int1, param1Int2, param1Int3, param1Int4);
        if (param1View != PhotoViewContainer.this.viewPager)
          PhotoViewContainer.this.viewPager.offsetTopAndBottom(param1Int4); 
        float f1 = Math.abs(param1Int2) * 1.0F / PhotoViewContainer.this.maxOffset;
        float f2 = 1.0F - 0.2F * f1;
        PhotoViewContainer.this.viewPager.setScaleX(f2);
        PhotoViewContainer.this.viewPager.setScaleY(f2);
        param1View.setScaleX(f2);
        param1View.setScaleY(f2);
        if (PhotoViewContainer.this.dragChangeListener != null)
          PhotoViewContainer.this.dragChangeListener.onDragChange(param1Int4, f2, f1); 
      }
      
      public void onViewReleased(View param1View, float param1Float1, float param1Float2) {
        super.onViewReleased(param1View, param1Float1, param1Float2);
        if (Math.abs(param1View.getTop()) > PhotoViewContainer.this.HideTopThreshold) {
          if (PhotoViewContainer.this.dragChangeListener != null)
            PhotoViewContainer.this.dragChangeListener.onRelease(); 
        } else {
          PhotoViewContainer.this.dragHelper.smoothSlideViewTo((View)PhotoViewContainer.this.viewPager, 0, 0);
          PhotoViewContainer.this.dragHelper.smoothSlideViewTo(param1View, 0, 0);
          ViewCompat.postInvalidateOnAnimation((View)PhotoViewContainer.this);
        } 
      }
      
      public boolean tryCaptureView(View param1View, int param1Int) {
        return PhotoViewContainer.this.isReleasing ^ true;
      }
    };
  
  private OnDragChangeListener dragChangeListener;
  
  private ViewDragHelper dragHelper;
  
  public boolean isReleasing = false;
  
  boolean isVertical = false;
  
  private int maxOffset;
  
  private float touchX;
  
  private float touchY;
  
  public ViewPager viewPager;
  
  public PhotoViewContainer(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public PhotoViewContainer(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public PhotoViewContainer(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private View getCurrentImageView() {
    ViewPager viewPager = this.viewPager;
    FrameLayout frameLayout = (FrameLayout)viewPager.getChildAt(viewPager.getCurrentItem());
    return (frameLayout == null) ? null : frameLayout.getChildAt(0);
  }
  
  private void init() {
    this.HideTopThreshold = dip2px(this.HideTopThreshold);
    this.dragHelper = ViewDragHelper.create((ViewGroup)this, this.cb);
    setBackgroundColor(0);
  }
  
  private boolean isTopOrBottomEnd() {
    View view = getCurrentImageView();
    boolean bool1 = view instanceof PhotoView;
    boolean bool = false;
    null = bool;
    if (bool1) {
      PhotoView photoView = (PhotoView)view;
      if (!photoView.attacher.isTopEnd) {
        null = bool;
        return photoView.attacher.isBottomEnd ? true : null;
      } 
    } else {
      return null;
    } 
    return true;
  }
  
  public void computeScroll() {
    super.computeScroll();
    if (this.dragHelper.continueSettling(false))
      ViewCompat.postInvalidateOnAnimation((View)this); 
  }
  
  public int dip2px(float paramFloat) {
    return (int)(paramFloat * (getContext().getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    int i = paramMotionEvent.getPointerCount();
    boolean bool = true;
    if (i > 1)
      return super.dispatchTouchEvent(paramMotionEvent); 
    try {
      i = paramMotionEvent.getAction();
      if (i != 0) {
        if (i != 1)
          if (i != 2) {
            if (i != 3)
              return super.dispatchTouchEvent(paramMotionEvent); 
          } else {
            float f3 = paramMotionEvent.getX();
            float f4 = this.touchX;
            float f1 = paramMotionEvent.getY();
            float f2 = this.touchY;
            this.viewPager.dispatchTouchEvent(paramMotionEvent);
            if (Math.abs(f1 - f2) <= Math.abs(f3 - f4))
              bool = false; 
            this.isVertical = bool;
            this.touchX = paramMotionEvent.getX();
            this.touchY = paramMotionEvent.getY();
            return super.dispatchTouchEvent(paramMotionEvent);
          }  
        this.touchX = 0.0F;
        this.touchY = 0.0F;
        this.isVertical = false;
      } else {
        this.touchX = paramMotionEvent.getX();
        this.touchY = paramMotionEvent.getY();
      } 
    } catch (Exception exception) {}
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    this.isReleasing = false;
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    this.viewPager = (ViewPager)getChildAt(0);
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    boolean bool = this.dragHelper.shouldInterceptTouchEvent(paramMotionEvent);
    int i = paramMotionEvent.getPointerCount();
    boolean bool2 = false;
    if (i > 1 && paramMotionEvent.getAction() == 2)
      return false; 
    if (isTopOrBottomEnd() && this.isVertical)
      return true; 
    boolean bool1 = bool2;
    if (bool) {
      bool1 = bool2;
      if (this.isVertical)
        bool1 = true; 
    } 
    return bool1;
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.maxOffset = getHeight() / 3;
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    if (paramMotionEvent.getPointerCount() > 1)
      return false; 
    try {
      this.dragHelper.processTouchEvent(paramMotionEvent);
    } catch (Exception exception) {}
    return true;
  }
  
  public void setOnDragChangeListener(OnDragChangeListener paramOnDragChangeListener) {
    this.dragChangeListener = paramOnDragChangeListener;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\widget\PhotoViewContainer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */