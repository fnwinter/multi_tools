package com.lxj.xpopup.core;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.lxj.xpopup.R;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.ScaleAlphaAnimator;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.enums.PopupPosition;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.BubbleLayout;

public abstract class BubbleAttachPopupView extends BasePopupView {
  protected BubbleLayout bubbleContainer = (BubbleLayout)findViewById(R.id.bubbleContainer);
  
  float centerY = 0.0F;
  
  protected int defaultOffsetX = 0;
  
  protected int defaultOffsetY = 0;
  
  public boolean isShowLeft;
  
  public boolean isShowUp;
  
  float maxY = XPopupUtils.getAppHeight(getContext());
  
  int overflow = XPopupUtils.dp2px(getContext(), 10.0F);
  
  float translationX = 0.0F;
  
  float translationY = 0.0F;
  
  public BubbleAttachPopupView(Context paramContext) {
    super(paramContext);
  }
  
  protected void addInnerContent() {
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.bubbleContainer, false);
    this.bubbleContainer.addView(view);
  }
  
  public void doAttach() {
    if (this.popupInfo == null)
      return; 
    this.maxY = (XPopupUtils.getAppHeight(getContext()) - this.overflow);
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
      this.centerY = this.popupInfo.touchPoint.y;
      if (this.popupInfo.touchPoint.y + getPopupContentView().getMeasuredHeight() > this.maxY) {
        if (this.popupInfo.touchPoint.y > XPopupUtils.getScreenHeight(getContext()) / 2.0F) {
          bool1 = true;
        } else {
          bool1 = false;
        } 
        this.isShowUp = bool1;
      } else {
        this.isShowUp = false;
      } 
      if (this.popupInfo.touchPoint.x > XPopupUtils.getAppWidth(getContext()) / 2.0F) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      this.isShowLeft = bool1;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (isShowUpToTarget()) {
        f = this.popupInfo.touchPoint.y - getStatusBarHeight();
        i = this.overflow;
      } else {
        f = XPopupUtils.getScreenHeight(getContext()) - this.popupInfo.touchPoint.y;
        i = this.overflow;
      } 
      int j = (int)(f - i);
      if (this.isShowLeft) {
        f = this.popupInfo.touchPoint.x;
      } else {
        f = XPopupUtils.getAppWidth(getContext()) - this.popupInfo.touchPoint.x;
      } 
      int i = (int)(f - this.overflow);
      if (getPopupContentView().getMeasuredHeight() > j)
        layoutParams.height = j; 
      if (getPopupContentView().getMeasuredWidth() > i)
        layoutParams.width = i; 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final BubbleAttachPopupView this$0;
            
            final boolean val$isRTL;
            
            public void run() {
              if (BubbleAttachPopupView.this.popupInfo == null)
                return; 
              if (BubbleAttachPopupView.this.popupInfo.isCenterHorizontal) {
                BubbleAttachPopupView bubbleAttachPopupView = BubbleAttachPopupView.this;
                bubbleAttachPopupView.translationX = bubbleAttachPopupView.popupInfo.touchPoint.x + BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.getPopupContentView().getMeasuredWidth() / 2.0F;
              } else if (isRTL) {
                BubbleAttachPopupView bubbleAttachPopupView = BubbleAttachPopupView.this;
                bubbleAttachPopupView.translationX = -(XPopupUtils.getAppWidth(bubbleAttachPopupView.getContext()) - BubbleAttachPopupView.this.popupInfo.touchPoint.x - BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.getPopupContentView().getMeasuredWidth() / 2.0F);
              } else {
                BubbleAttachPopupView bubbleAttachPopupView = BubbleAttachPopupView.this;
                bubbleAttachPopupView.translationX = bubbleAttachPopupView.popupInfo.touchPoint.x + BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.getPopupContentView().getMeasuredWidth() + BubbleAttachPopupView.this.bubbleContainer.getShadowRadius();
              } 
              if (BubbleAttachPopupView.this.isShowUpToTarget()) {
                BubbleAttachPopupView bubbleAttachPopupView = BubbleAttachPopupView.this;
                bubbleAttachPopupView.translationY = bubbleAttachPopupView.popupInfo.touchPoint.y - BubbleAttachPopupView.this.getPopupContentView().getMeasuredHeight() - BubbleAttachPopupView.this.defaultOffsetY;
              } else {
                BubbleAttachPopupView bubbleAttachPopupView = BubbleAttachPopupView.this;
                bubbleAttachPopupView.translationY = bubbleAttachPopupView.popupInfo.touchPoint.y + BubbleAttachPopupView.this.defaultOffsetY;
              } 
              if (BubbleAttachPopupView.this.popupInfo.isCenterHorizontal) {
                BubbleAttachPopupView.this.bubbleContainer.setLookPositionCenter(true);
              } else if (BubbleAttachPopupView.this.isShowUpToTarget()) {
                BubbleAttachPopupView.this.bubbleContainer.setLook(BubbleLayout.Look.BOTTOM);
              } else {
                BubbleAttachPopupView.this.bubbleContainer.setLook(BubbleLayout.Look.TOP);
              } 
              BubbleAttachPopupView.this.bubbleContainer.setLookPosition(Math.max(0, (int)(BubbleAttachPopupView.this.popupInfo.touchPoint.x - BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.translationX - (BubbleAttachPopupView.this.bubbleContainer.mLookWidth / 2))));
              BubbleAttachPopupView.this.bubbleContainer.invalidate();
              BubbleAttachPopupView.this.getPopupContentView().setTranslationX(BubbleAttachPopupView.this.translationX);
              BubbleAttachPopupView.this.getPopupContentView().setTranslationY(BubbleAttachPopupView.this.translationY);
              BubbleAttachPopupView.this.initAndStartAnimation();
            }
          });
    } else {
      int i;
      final Rect rect = this.popupInfo.getAtViewRect();
      rect.left -= getActivityContentLeft();
      rect.right -= getActivityContentLeft();
      int j = (rect.left + rect.right) / 2;
      if ((rect.bottom + getPopupContentView().getMeasuredHeight()) > this.maxY) {
        i = 1;
      } else {
        i = 0;
      } 
      this.centerY = (rect.top + rect.bottom) / 2.0F;
      if (i) {
        this.isShowUp = true;
      } else {
        this.isShowUp = false;
      } 
      if (j <= XPopupUtils.getAppWidth(getContext()) / 2)
        bool1 = false; 
      this.isShowLeft = bool1;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (isShowUpToTarget()) {
        j = rect.top - getStatusBarHeight();
        i = this.overflow;
      } else {
        j = XPopupUtils.getScreenHeight(getContext()) - rect.bottom;
        i = this.overflow;
      } 
      j -= i;
      if (this.isShowLeft) {
        i = rect.right;
      } else {
        i = XPopupUtils.getAppWidth(getContext()) - rect.left;
      } 
      i -= this.overflow;
      if (getPopupContentView().getMeasuredHeight() > j)
        layoutParams.height = j; 
      if (getPopupContentView().getMeasuredWidth() > i)
        layoutParams.width = i; 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final BubbleAttachPopupView this$0;
            
            final boolean val$isRTL;
            
            final Rect val$rect;
            
            public void run() {
              if (BubbleAttachPopupView.this.popupInfo == null)
                return; 
              if (BubbleAttachPopupView.this.popupInfo.isCenterHorizontal) {
                BubbleAttachPopupView.this.translationX = (rect.left + rect.right) / 2.0F + BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.getPopupContentView().getMeasuredWidth() / 2.0F;
              } else if (isRTL) {
                if (BubbleAttachPopupView.this.isShowLeft) {
                  BubbleAttachPopupView bubbleAttachPopupView = BubbleAttachPopupView.this;
                  bubbleAttachPopupView.translationX = -(XPopupUtils.getAppWidth(bubbleAttachPopupView.getContext()) - rect.right - BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.bubbleContainer.getShadowRadius());
                } else {
                  BubbleAttachPopupView bubbleAttachPopupView = BubbleAttachPopupView.this;
                  bubbleAttachPopupView.translationX = -(XPopupUtils.getAppWidth(bubbleAttachPopupView.getContext()) - rect.left + BubbleAttachPopupView.this.defaultOffsetX + BubbleAttachPopupView.this.bubbleContainer.getShadowRadius() - BubbleAttachPopupView.this.getPopupContentView().getMeasuredWidth());
                } 
              } else if (BubbleAttachPopupView.this.isShowLeft) {
                BubbleAttachPopupView.this.translationX = (rect.right + BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.getPopupContentView().getMeasuredWidth() + BubbleAttachPopupView.this.bubbleContainer.getShadowRadius());
              } else {
                BubbleAttachPopupView.this.translationX = (rect.left + BubbleAttachPopupView.this.defaultOffsetX - BubbleAttachPopupView.this.bubbleContainer.getShadowRadius());
              } 
              if (BubbleAttachPopupView.this.isShowUpToTarget()) {
                BubbleAttachPopupView.this.translationY = (rect.top - BubbleAttachPopupView.this.getPopupContentView().getMeasuredHeight() - BubbleAttachPopupView.this.defaultOffsetY);
              } else {
                BubbleAttachPopupView.this.translationY = (rect.bottom + BubbleAttachPopupView.this.defaultOffsetY);
              } 
              if (BubbleAttachPopupView.this.isShowUpToTarget()) {
                BubbleAttachPopupView.this.bubbleContainer.setLook(BubbleLayout.Look.BOTTOM);
              } else {
                BubbleAttachPopupView.this.bubbleContainer.setLook(BubbleLayout.Look.TOP);
              } 
              if (BubbleAttachPopupView.this.popupInfo.isCenterHorizontal) {
                BubbleAttachPopupView.this.bubbleContainer.setLookPositionCenter(true);
              } else if (isRTL) {
                if (BubbleAttachPopupView.this.isShowLeft) {
                  BubbleAttachPopupView.this.bubbleContainer.setLookPosition(Math.max(0, (int)(-BubbleAttachPopupView.this.translationX - (rect.width() / 2) - BubbleAttachPopupView.this.defaultOffsetX + (BubbleAttachPopupView.this.bubbleContainer.mLookWidth / 2))));
                } else {
                  BubbleAttachPopupView.this.bubbleContainer.setLookPosition(Math.max(0, rect.width() / 2 - BubbleAttachPopupView.this.defaultOffsetX + BubbleAttachPopupView.this.bubbleContainer.mLookWidth / 2));
                } 
              } else {
                BubbleAttachPopupView.this.bubbleContainer.setLookPosition(Math.max(0, (int)((rect.right - rect.width() / 2) - BubbleAttachPopupView.this.translationX - (BubbleAttachPopupView.this.bubbleContainer.mLookWidth / 2))));
              } 
              BubbleAttachPopupView.this.bubbleContainer.invalidate();
              BubbleAttachPopupView.this.getPopupContentView().setTranslationX(BubbleAttachPopupView.this.translationX);
              BubbleAttachPopupView.this.getPopupContentView().setTranslationY(BubbleAttachPopupView.this.translationY);
              BubbleAttachPopupView.this.initAndStartAnimation();
            }
          });
    } 
  }
  
  protected void doMeasure() {
    super.doMeasure();
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
          final BubbleAttachPopupView this$0;
          
          public void run() {
            BubbleAttachPopupView.this.doAttach();
          }
        });
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_bubble_attach_popup_view;
  }
  
  protected PopupAnimator getPopupAnimator() {
    return (PopupAnimator)new ScaleAlphaAnimator(getPopupContentView(), getAnimationDuration(), PopupAnimation.ScaleAlphaFromCenter);
  }
  
  protected void initAndStartAnimation() {
    initAnimator();
    doShowAnimation();
    doAfterShow();
  }
  
  protected void initPopupContent() {
    super.initPopupContent();
    if (this.bubbleContainer.getChildCount() == 0)
      addInnerContent(); 
    if (this.popupInfo.atView != null || this.popupInfo.touchPoint != null) {
      this.bubbleContainer.setElevation(XPopupUtils.dp2px(getContext(), 10.0F));
      this.bubbleContainer.setShadowRadius(XPopupUtils.dp2px(getContext(), 0.0F));
      this.defaultOffsetY = this.popupInfo.offsetY;
      this.defaultOffsetX = this.popupInfo.offsetX;
      XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
            final BubbleAttachPopupView this$0;
            
            public void run() {
              BubbleAttachPopupView.this.doAttach();
            }
          });
      return;
    } 
    throw new IllegalArgumentException("atView() or watchView() must be called for BubbleAttachPopupView before show()！");
  }
  
  protected boolean isShowUpToTarget() {
    boolean bool = this.popupInfo.positionByWindowCenter;
    boolean bool1 = true;
    boolean bool2 = true;
    if (bool) {
      if (this.centerY > (XPopupUtils.getAppHeight(getContext()) / 2)) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if ((!this.isShowUp && this.popupInfo.popupPosition != PopupPosition.Top) || this.popupInfo.popupPosition == PopupPosition.Bottom)
      bool1 = false; 
    return bool1;
  }
  
  public BubbleAttachPopupView setArrowHeight(int paramInt) {
    this.bubbleContainer.setLookLength(paramInt);
    this.bubbleContainer.invalidate();
    return this;
  }
  
  public BubbleAttachPopupView setArrowRadius(int paramInt) {
    this.bubbleContainer.setArrowRadius(paramInt);
    this.bubbleContainer.invalidate();
    return this;
  }
  
  public BubbleAttachPopupView setArrowWidth(int paramInt) {
    this.bubbleContainer.setLookWidth(paramInt);
    this.bubbleContainer.invalidate();
    return this;
  }
  
  public BubbleAttachPopupView setBubbleBgColor(int paramInt) {
    this.bubbleContainer.setBubbleColor(paramInt);
    this.bubbleContainer.invalidate();
    return this;
  }
  
  public BubbleAttachPopupView setBubbleRadius(int paramInt) {
    this.bubbleContainer.setBubbleRadius(paramInt);
    this.bubbleContainer.invalidate();
    return this;
  }
  
  public BubbleAttachPopupView setBubbleShadowColor(int paramInt) {
    this.bubbleContainer.setShadowColor(paramInt);
    this.bubbleContainer.invalidate();
    return this;
  }
  
  public BubbleAttachPopupView setBubbleShadowSize(int paramInt) {
    this.bubbleContainer.setShadowRadius(paramInt);
    this.bubbleContainer.invalidate();
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\BubbleAttachPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */