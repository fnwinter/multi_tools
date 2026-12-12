package com.lxj.xpopup.core;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.view.ViewGroup;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.enums.PopupPosition;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.BubbleLayout;

public class BubbleHorizontalAttachPopupView extends BubbleAttachPopupView {
  float translationX = 0.0F;
  
  float translationY = 0.0F;
  
  public BubbleHorizontalAttachPopupView(Context paramContext) {
    super(paramContext);
  }
  
  private void doBubble() {
    if (isShowLeftToTarget()) {
      this.bubbleContainer.setLook(BubbleLayout.Look.RIGHT);
    } else {
      this.bubbleContainer.setLook(BubbleLayout.Look.LEFT);
    } 
    if (this.defaultOffsetY == 0) {
      this.bubbleContainer.setLookPositionCenter(true);
    } else {
      this.bubbleContainer.setLookPosition(Math.max(0, (int)(this.bubbleContainer.getMeasuredHeight() / 2.0F - this.defaultOffsetY - (this.bubbleContainer.mLookLength / 2))));
    } 
    this.bubbleContainer.invalidate();
    getPopupContentView().setTranslationX(this.translationX);
    getPopupContentView().setTranslationY(this.translationY);
    initAndStartAnimation();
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
    final boolean isRTL = XPopupUtils.isLayoutRtl(getContext());
    PointF pointF = this.popupInfo.touchPoint;
    boolean bool1 = true;
    boolean bool2 = true;
    if (pointF != null) {
      float f;
      if (XPopup.longClickPoint != null)
        this.popupInfo.touchPoint = XPopup.longClickPoint; 
      pointF = this.popupInfo.touchPoint;
      pointF.x -= getActivityContentLeft();
      if (this.popupInfo.touchPoint.x > XPopupUtils.getAppWidth(getContext()) / 2.0F) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      this.isShowLeft = bool1;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (bool) {
        if (this.isShowLeft) {
          f = this.popupInfo.touchPoint.x;
        } else {
          f = XPopupUtils.getAppWidth(getContext()) - this.popupInfo.touchPoint.x;
        } 
        i = this.overflow;
      } else {
        if (this.isShowLeft) {
          f = this.popupInfo.touchPoint.x;
        } else {
          f = XPopupUtils.getAppWidth(getContext()) - this.popupInfo.touchPoint.x;
        } 
        i = this.overflow;
      } 
      int i = (int)(f - i);
      if (getPopupContentView().getMeasuredWidth() > i)
        layoutParams.width = Math.max(i, getPopupWidth()); 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final BubbleHorizontalAttachPopupView this$0;
            
            final boolean val$isRTL;
            
            public void run() {
              if (BubbleHorizontalAttachPopupView.this.popupInfo == null)
                return; 
              if (isRTL) {
                float f;
                BubbleHorizontalAttachPopupView bubbleHorizontalAttachPopupView1 = BubbleHorizontalAttachPopupView.this;
                if (bubbleHorizontalAttachPopupView1.isShowLeft) {
                  f = XPopupUtils.getAppWidth(BubbleHorizontalAttachPopupView.this.getContext()) - BubbleHorizontalAttachPopupView.this.popupInfo.touchPoint.x + BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  f = XPopupUtils.getAppWidth(BubbleHorizontalAttachPopupView.this.getContext()) - BubbleHorizontalAttachPopupView.this.popupInfo.touchPoint.x - BubbleHorizontalAttachPopupView.this.getPopupContentView().getMeasuredWidth() - BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } 
                bubbleHorizontalAttachPopupView1.translationX = -f;
              } else {
                float f;
                BubbleHorizontalAttachPopupView bubbleHorizontalAttachPopupView1 = BubbleHorizontalAttachPopupView.this;
                if (bubbleHorizontalAttachPopupView1.isShowLeftToTarget()) {
                  f = BubbleHorizontalAttachPopupView.this.popupInfo.touchPoint.x - BubbleHorizontalAttachPopupView.this.getPopupContentView().getMeasuredWidth() - BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  f = BubbleHorizontalAttachPopupView.this.popupInfo.touchPoint.x + BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } 
                bubbleHorizontalAttachPopupView1.translationX = f;
              } 
              BubbleHorizontalAttachPopupView bubbleHorizontalAttachPopupView = BubbleHorizontalAttachPopupView.this;
              bubbleHorizontalAttachPopupView.translationY = bubbleHorizontalAttachPopupView.popupInfo.touchPoint.y - BubbleHorizontalAttachPopupView.this.getPopupContentView().getMeasuredHeight() * 0.5F + BubbleHorizontalAttachPopupView.this.defaultOffsetY;
              BubbleHorizontalAttachPopupView.this.doBubble();
            }
          });
    } else {
      int i;
      int j;
      final Rect rect = this.popupInfo.getAtViewRect();
      rect.left -= getActivityContentLeft();
      rect.right -= getActivityContentLeft();
      if ((rect.left + rect.right) / 2 <= XPopupUtils.getAppWidth(getContext()) / 2)
        bool1 = false; 
      this.isShowLeft = bool1;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (bool) {
        if (this.isShowLeft) {
          i = rect.left;
        } else {
          i = XPopupUtils.getAppWidth(getContext()) - rect.right;
        } 
        j = this.overflow;
      } else {
        if (this.isShowLeft) {
          i = rect.left;
        } else {
          i = XPopupUtils.getAppWidth(getContext()) - rect.right;
        } 
        j = this.overflow;
      } 
      i -= j;
      if (getPopupContentView().getMeasuredWidth() > i)
        layoutParams.width = Math.max(i, getPopupWidth()); 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final BubbleHorizontalAttachPopupView this$0;
            
            final boolean val$isRTL;
            
            final Rect val$rect;
            
            public void run() {
              if (isRTL) {
                int i;
                BubbleHorizontalAttachPopupView bubbleHorizontalAttachPopupView = BubbleHorizontalAttachPopupView.this;
                if (bubbleHorizontalAttachPopupView.isShowLeft) {
                  i = XPopupUtils.getAppWidth(BubbleHorizontalAttachPopupView.this.getContext()) - rect.left + BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  i = XPopupUtils.getAppWidth(BubbleHorizontalAttachPopupView.this.getContext()) - rect.right - BubbleHorizontalAttachPopupView.this.getPopupContentView().getMeasuredWidth() - BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } 
                bubbleHorizontalAttachPopupView.translationX = -i;
              } else {
                int i;
                BubbleHorizontalAttachPopupView bubbleHorizontalAttachPopupView = BubbleHorizontalAttachPopupView.this;
                if (bubbleHorizontalAttachPopupView.isShowLeftToTarget()) {
                  i = rect.left - BubbleHorizontalAttachPopupView.this.getPopupContentView().getMeasuredWidth() - BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } else {
                  i = rect.right + BubbleHorizontalAttachPopupView.this.defaultOffsetX;
                } 
                bubbleHorizontalAttachPopupView.translationX = i;
              } 
              BubbleHorizontalAttachPopupView.this.translationY = rect.top + (rect.height() - BubbleHorizontalAttachPopupView.this.getPopupContentView().getMeasuredHeight()) / 2.0F + BubbleHorizontalAttachPopupView.this.defaultOffsetY;
              BubbleHorizontalAttachPopupView.this.doBubble();
            }
          });
    } 
  }
  
  protected void initPopupContent() {
    int i;
    this.bubbleContainer.setLook(BubbleLayout.Look.LEFT);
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\BubbleHorizontalAttachPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */