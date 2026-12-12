package com.lxj.xpopup.core;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.view.ViewGroup;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.ScrollScaleAnimator;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.enums.PopupPosition;
import com.lxj.xpopup.util.XPopupUtils;

public class HorizontalAttachPopupView extends AttachPopupView {
  float translationX = 0.0F;
  
  float translationY = 0.0F;
  
  public HorizontalAttachPopupView(Context paramContext) {
    super(paramContext);
  }
  
  private boolean isShowLeftToTarget() {
    boolean bool;
    if ((this.isShowLeft || this.popupInfo.popupPosition == PopupPosition.Left) && this.popupInfo.popupPosition != PopupPosition.Right) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void doAttach() {
    if (this.popupInfo == null)
      return; 
    final boolean isRTL = XPopupUtils.isLayoutRtl(getContext());
    final int w = getPopupContentView().getMeasuredWidth();
    final int h = getPopupContentView().getMeasuredHeight();
    PointF pointF = this.popupInfo.touchPoint;
    boolean bool2 = true;
    boolean bool1 = true;
    if (pointF != null) {
      float f;
      if (XPopup.longClickPoint != null)
        this.popupInfo.touchPoint = XPopup.longClickPoint; 
      pointF = this.popupInfo.touchPoint;
      pointF.x -= getActivityContentLeft();
      if (this.popupInfo.touchPoint.x <= XPopupUtils.getAppWidth(getContext()) / 2.0F)
        bool1 = false; 
      this.isShowLeft = bool1;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (bool) {
        if (this.isShowLeft) {
          f = this.popupInfo.touchPoint.x;
        } else {
          f = XPopupUtils.getAppWidth(getContext()) - this.popupInfo.touchPoint.x;
        } 
        k = this.overflow;
      } else {
        if (this.isShowLeft) {
          f = this.popupInfo.touchPoint.x;
        } else {
          f = XPopupUtils.getAppWidth(getContext()) - this.popupInfo.touchPoint.x;
        } 
        k = this.overflow;
      } 
      int k = (int)(f - k);
      if (getPopupContentView().getMeasuredWidth() > k)
        layoutParams.width = Math.max(k, getPopupWidth()); 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final HorizontalAttachPopupView this$0;
            
            final int val$h;
            
            final boolean val$isRTL;
            
            final int val$w;
            
            public void run() {
              if (isRTL) {
                float f;
                HorizontalAttachPopupView horizontalAttachPopupView1 = HorizontalAttachPopupView.this;
                if (horizontalAttachPopupView1.isShowLeft) {
                  f = XPopupUtils.getAppWidth(HorizontalAttachPopupView.this.getContext()) - HorizontalAttachPopupView.this.popupInfo.touchPoint.x + HorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  f = XPopupUtils.getAppWidth(HorizontalAttachPopupView.this.getContext()) - HorizontalAttachPopupView.this.popupInfo.touchPoint.x - HorizontalAttachPopupView.this.getPopupContentView().getMeasuredWidth() - HorizontalAttachPopupView.this.defaultOffsetX;
                } 
                horizontalAttachPopupView1.translationX = -f;
              } else {
                float f;
                HorizontalAttachPopupView horizontalAttachPopupView1 = HorizontalAttachPopupView.this;
                if (horizontalAttachPopupView1.isShowLeftToTarget()) {
                  f = HorizontalAttachPopupView.this.popupInfo.touchPoint.x - w - HorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  f = HorizontalAttachPopupView.this.popupInfo.touchPoint.x + HorizontalAttachPopupView.this.defaultOffsetX;
                } 
                horizontalAttachPopupView1.translationX = f;
              } 
              HorizontalAttachPopupView horizontalAttachPopupView = HorizontalAttachPopupView.this;
              horizontalAttachPopupView.translationY = horizontalAttachPopupView.popupInfo.touchPoint.y - h * 0.5F + HorizontalAttachPopupView.this.defaultOffsetY;
              HorizontalAttachPopupView.this.getPopupContentView().setTranslationX(HorizontalAttachPopupView.this.translationX);
              HorizontalAttachPopupView.this.getPopupContentView().setTranslationY(HorizontalAttachPopupView.this.translationY);
              HorizontalAttachPopupView.this.initAndStartAnimation();
            }
          });
    } else {
      int k;
      int m;
      final Rect rect = this.popupInfo.getAtViewRect();
      rect.left -= getActivityContentLeft();
      rect.right -= getActivityContentLeft();
      if ((rect.left + rect.right) / 2 > XPopupUtils.getAppWidth(getContext()) / 2) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      this.isShowLeft = bool1;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (bool) {
        if (this.isShowLeft) {
          k = rect.left;
        } else {
          k = XPopupUtils.getAppWidth(getContext()) - rect.right;
        } 
        m = this.overflow;
      } else {
        if (this.isShowLeft) {
          k = rect.left;
        } else {
          k = XPopupUtils.getAppWidth(getContext()) - rect.right;
        } 
        m = this.overflow;
      } 
      k -= m;
      if (getPopupContentView().getMeasuredWidth() > k)
        layoutParams.width = Math.max(k, getPopupWidth()); 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final HorizontalAttachPopupView this$0;
            
            final int val$h;
            
            final boolean val$isRTL;
            
            final Rect val$rect;
            
            final int val$w;
            
            public void run() {
              if (isRTL) {
                int i;
                HorizontalAttachPopupView horizontalAttachPopupView = HorizontalAttachPopupView.this;
                if (horizontalAttachPopupView.isShowLeft) {
                  i = XPopupUtils.getAppWidth(HorizontalAttachPopupView.this.getContext()) - rect.left + HorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  i = XPopupUtils.getAppWidth(HorizontalAttachPopupView.this.getContext()) - rect.right - HorizontalAttachPopupView.this.getPopupContentView().getMeasuredWidth() - HorizontalAttachPopupView.this.defaultOffsetX;
                } 
                horizontalAttachPopupView.translationX = -i;
              } else {
                int i;
                HorizontalAttachPopupView horizontalAttachPopupView = HorizontalAttachPopupView.this;
                if (horizontalAttachPopupView.isShowLeftToTarget()) {
                  i = rect.left - w - HorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  i = rect.right + HorizontalAttachPopupView.this.defaultOffsetX;
                } 
                horizontalAttachPopupView.translationX = i;
              } 
              HorizontalAttachPopupView.this.translationY = rect.top + (rect.height() - h) / 2.0F + HorizontalAttachPopupView.this.defaultOffsetY;
              HorizontalAttachPopupView.this.getPopupContentView().setTranslationX(HorizontalAttachPopupView.this.translationX);
              HorizontalAttachPopupView.this.getPopupContentView().setTranslationY(HorizontalAttachPopupView.this.translationY);
              HorizontalAttachPopupView.this.initAndStartAnimation();
            }
          });
    } 
  }
  
  protected PopupAnimator getPopupAnimator() {
    ScrollScaleAnimator scrollScaleAnimator;
    if (isShowLeftToTarget()) {
      scrollScaleAnimator = new ScrollScaleAnimator(getPopupContentView(), getAnimationDuration(), PopupAnimation.ScrollAlphaFromRight);
    } else {
      scrollScaleAnimator = new ScrollScaleAnimator(getPopupContentView(), getAnimationDuration(), PopupAnimation.ScrollAlphaFromLeft);
    } 
    return (PopupAnimator)scrollScaleAnimator;
  }
  
  protected void initPopupContent() {
    int i;
    super.initPopupContent();
    this.defaultOffsetY = this.popupInfo.offsetY;
    if (this.popupInfo.offsetX == 0) {
      i = XPopupUtils.dp2px(getContext(), 2.0F);
    } else {
      i = this.popupInfo.offsetX;
    } 
    this.defaultOffsetX = i;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\HorizontalAttachPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */