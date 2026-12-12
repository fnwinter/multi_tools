package com.lxj.xpopup.core;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.lxj.xpopup.R;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.ScrollScaleAnimator;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.enums.PopupPosition;
import com.lxj.xpopup.util.XPopupUtils;

public abstract class AttachPopupView extends BasePopupView {
  protected FrameLayout attachPopupContainer = (FrameLayout)findViewById(R.id.attachPopupContainer);
  
  float centerY = 0.0F;
  
  protected int defaultOffsetX = 0;
  
  protected int defaultOffsetY = 0;
  
  public boolean isShowLeft;
  
  public boolean isShowUp;
  
  float maxY = XPopupUtils.getAppHeight(getContext());
  
  int overflow = XPopupUtils.dp2px(getContext(), 10.0F);
  
  float translationX = 0.0F;
  
  float translationY = 0.0F;
  
  public AttachPopupView(Context paramContext) {
    super(paramContext);
  }
  
  protected void addInnerContent() {
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.attachPopupContainer, false);
    this.attachPopupContainer.addView(view);
  }
  
  protected void applyBg() {
    if (!this.isCreated) {
      if (getPopupImplView().getBackground() != null) {
        Drawable.ConstantState constantState = getPopupImplView().getBackground().getConstantState();
        if (constantState != null) {
          Drawable drawable = constantState.newDrawable(getResources());
          this.attachPopupContainer.setBackground(drawable);
          getPopupImplView().setBackground(null);
        } 
      } 
      this.attachPopupContainer.setElevation(XPopupUtils.dp2px(getContext(), 10.0F));
    } 
  }
  
  public void doAttach() {
    if (this.popupInfo == null)
      return; 
    int i = getNavBarHeight();
    this.maxY = (XPopupUtils.getAppHeight(getContext()) - this.overflow - i);
    final boolean isRTL = XPopupUtils.isLayoutRtl(getContext());
    PointF pointF = this.popupInfo.touchPoint;
    boolean bool1 = true;
    boolean bool2 = true;
    if (pointF != null) {
      float f;
      boolean bool3;
      if (XPopup.longClickPoint != null)
        this.popupInfo.touchPoint = XPopup.longClickPoint; 
      pointF = this.popupInfo.touchPoint;
      pointF.x -= getActivityContentLeft();
      this.centerY = this.popupInfo.touchPoint.y;
      if (this.popupInfo.touchPoint.y + getPopupContentView().getMeasuredHeight() > this.maxY) {
        if (this.popupInfo.touchPoint.y > XPopupUtils.getScreenHeight(getContext()) / 2.0F) {
          bool3 = true;
        } else {
          bool3 = false;
        } 
        this.isShowUp = bool3;
      } else {
        this.isShowUp = false;
      } 
      if (this.popupInfo.touchPoint.x < XPopupUtils.getAppWidth(getContext()) / 2.0F) {
        bool3 = bool2;
      } else {
        bool3 = false;
      } 
      this.isShowLeft = bool3;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (isShowUpToTarget()) {
        f = this.popupInfo.touchPoint.y - getStatusBarHeight() - this.overflow;
      } else {
        f = XPopupUtils.getScreenHeight(getContext()) - this.popupInfo.touchPoint.y - this.overflow - i;
      } 
      int k = (int)f;
      if (this.isShowLeft) {
        f = XPopupUtils.getAppWidth(getContext()) - this.popupInfo.touchPoint.x;
      } else {
        f = this.popupInfo.touchPoint.x;
      } 
      int j = (int)(f - this.overflow);
      if (getPopupContentView().getMeasuredHeight() > k)
        layoutParams.height = k; 
      if (getPopupContentView().getMeasuredWidth() > j)
        layoutParams.width = Math.max(j, getPopupWidth()); 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final AttachPopupView this$0;
            
            final boolean val$isRTL;
            
            public void run() {
              if (AttachPopupView.this.popupInfo == null)
                return; 
              if (isRTL) {
                float f;
                AttachPopupView attachPopupView = AttachPopupView.this;
                if (attachPopupView.isShowLeft) {
                  f = XPopupUtils.getAppWidth(AttachPopupView.this.getContext()) - AttachPopupView.this.popupInfo.touchPoint.x - AttachPopupView.this.getPopupContentView().getMeasuredWidth() - AttachPopupView.this.defaultOffsetX;
                } else {
                  f = XPopupUtils.getAppWidth(AttachPopupView.this.getContext()) - AttachPopupView.this.popupInfo.touchPoint.x + AttachPopupView.this.defaultOffsetX;
                } 
                attachPopupView.translationX = -f;
              } else {
                float f;
                AttachPopupView attachPopupView = AttachPopupView.this;
                if (attachPopupView.isShowLeft) {
                  f = AttachPopupView.this.popupInfo.touchPoint.x + AttachPopupView.this.defaultOffsetX;
                } else {
                  f = AttachPopupView.this.popupInfo.touchPoint.x - AttachPopupView.this.getPopupContentView().getMeasuredWidth() - AttachPopupView.this.defaultOffsetX;
                } 
                attachPopupView.translationX = f;
              } 
              if (AttachPopupView.this.popupInfo.isCenterHorizontal)
                if (AttachPopupView.this.isShowLeft) {
                  if (isRTL) {
                    AttachPopupView attachPopupView = AttachPopupView.this;
                    attachPopupView.translationX += AttachPopupView.this.getPopupContentView().getMeasuredWidth() / 2.0F;
                  } else {
                    AttachPopupView attachPopupView = AttachPopupView.this;
                    attachPopupView.translationX -= AttachPopupView.this.getPopupContentView().getMeasuredWidth() / 2.0F;
                  } 
                } else if (isRTL) {
                  AttachPopupView attachPopupView = AttachPopupView.this;
                  attachPopupView.translationX -= AttachPopupView.this.getPopupContentView().getMeasuredWidth() / 2.0F;
                } else {
                  AttachPopupView attachPopupView = AttachPopupView.this;
                  attachPopupView.translationX += AttachPopupView.this.getPopupContentView().getMeasuredWidth() / 2.0F;
                }  
              if (AttachPopupView.this.isShowUpToTarget()) {
                AttachPopupView attachPopupView = AttachPopupView.this;
                attachPopupView.translationY = attachPopupView.popupInfo.touchPoint.y - AttachPopupView.this.getPopupContentView().getMeasuredHeight() - AttachPopupView.this.defaultOffsetY;
              } else {
                AttachPopupView attachPopupView = AttachPopupView.this;
                attachPopupView.translationY = attachPopupView.popupInfo.touchPoint.y + AttachPopupView.this.defaultOffsetY;
              } 
              AttachPopupView.this.getPopupContentView().setTranslationX(AttachPopupView.this.translationX);
              AttachPopupView.this.getPopupContentView().setTranslationY(AttachPopupView.this.translationY);
              AttachPopupView.this.initAndStartAnimation();
            }
          });
    } else {
      int j;
      boolean bool3;
      final Rect rect = this.popupInfo.getAtViewRect();
      rect.left -= getActivityContentLeft();
      rect.right -= getActivityContentLeft();
      int k = (rect.left + rect.right) / 2;
      if ((rect.bottom + getPopupContentView().getMeasuredHeight()) > this.maxY) {
        j = 1;
      } else {
        j = 0;
      } 
      this.centerY = (rect.top + rect.bottom) / 2.0F;
      if (j) {
        j = rect.top - getStatusBarHeight() - this.overflow;
        if (getPopupContentView().getMeasuredHeight() > j) {
          if (j > this.maxY - rect.bottom) {
            bool3 = true;
          } else {
            bool3 = false;
          } 
          this.isShowUp = bool3;
        } else {
          this.isShowUp = true;
        } 
      } else {
        this.isShowUp = false;
      } 
      if (k < XPopupUtils.getAppWidth(getContext()) / 2) {
        bool3 = bool1;
      } else {
        bool3 = false;
      } 
      this.isShowLeft = bool3;
      ViewGroup.LayoutParams layoutParams = getPopupContentView().getLayoutParams();
      if (isShowUpToTarget()) {
        j = rect.top - getStatusBarHeight() - this.overflow;
      } else {
        j = XPopupUtils.getScreenHeight(getContext()) - rect.bottom - this.overflow - i;
      } 
      if (this.isShowLeft) {
        k = XPopupUtils.getAppWidth(getContext()) - rect.left;
      } else {
        k = rect.right;
      } 
      k -= this.overflow;
      if (getPopupContentView().getMeasuredHeight() > j)
        layoutParams.height = j; 
      if (getPopupContentView().getMeasuredWidth() > k)
        layoutParams.width = Math.max(k, getPopupWidth()); 
      getPopupContentView().setLayoutParams(layoutParams);
      getPopupContentView().post(new Runnable() {
            final AttachPopupView this$0;
            
            final boolean val$isRTL;
            
            final Rect val$rect;
            
            public void run() {
              if (AttachPopupView.this.popupInfo == null)
                return; 
              if (isRTL) {
                int i;
                AttachPopupView attachPopupView = AttachPopupView.this;
                if (attachPopupView.isShowLeft) {
                  i = XPopupUtils.getAppWidth(AttachPopupView.this.getContext()) - rect.left - AttachPopupView.this.getPopupContentView().getMeasuredWidth() - AttachPopupView.this.defaultOffsetX;
                } else {
                  i = XPopupUtils.getAppWidth(AttachPopupView.this.getContext()) - rect.right + AttachPopupView.this.defaultOffsetX;
                } 
                attachPopupView.translationX = -i;
              } else {
                int i;
                AttachPopupView attachPopupView = AttachPopupView.this;
                if (attachPopupView.isShowLeft) {
                  i = rect.left + AttachPopupView.this.defaultOffsetX;
                } else {
                  i = rect.right - AttachPopupView.this.getPopupContentView().getMeasuredWidth() - AttachPopupView.this.defaultOffsetX;
                } 
                attachPopupView.translationX = i;
              } 
              if (AttachPopupView.this.popupInfo.isCenterHorizontal)
                if (AttachPopupView.this.isShowLeft) {
                  if (isRTL) {
                    AttachPopupView attachPopupView = AttachPopupView.this;
                    attachPopupView.translationX -= (rect.width() - AttachPopupView.this.getPopupContentView().getMeasuredWidth()) / 2.0F;
                  } else {
                    AttachPopupView attachPopupView = AttachPopupView.this;
                    attachPopupView.translationX += (rect.width() - AttachPopupView.this.getPopupContentView().getMeasuredWidth()) / 2.0F;
                  } 
                } else if (isRTL) {
                  AttachPopupView attachPopupView = AttachPopupView.this;
                  attachPopupView.translationX += (rect.width() - AttachPopupView.this.getPopupContentView().getMeasuredWidth()) / 2.0F;
                } else {
                  AttachPopupView attachPopupView = AttachPopupView.this;
                  attachPopupView.translationX -= (rect.width() - AttachPopupView.this.getPopupContentView().getMeasuredWidth()) / 2.0F;
                }  
              if (AttachPopupView.this.isShowUpToTarget()) {
                AttachPopupView.this.translationY = (rect.top - AttachPopupView.this.getPopupContentView().getMeasuredHeight() - AttachPopupView.this.defaultOffsetY);
              } else {
                AttachPopupView.this.translationY = (rect.bottom + AttachPopupView.this.defaultOffsetY);
              } 
              AttachPopupView.this.getPopupContentView().setTranslationX(AttachPopupView.this.translationX);
              AttachPopupView.this.getPopupContentView().setTranslationY(AttachPopupView.this.translationY);
              AttachPopupView.this.initAndStartAnimation();
            }
          });
    } 
  }
  
  protected void doMeasure() {
    super.doMeasure();
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
          final AttachPopupView this$0;
          
          public void run() {
            AttachPopupView.this.doAttach();
          }
        });
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_attach_popup_view;
  }
  
  protected PopupAnimator getPopupAnimator() {
    ScrollScaleAnimator scrollScaleAnimator;
    if (isShowUpToTarget()) {
      PopupAnimation popupAnimation;
      View view = getPopupContentView();
      int i = getAnimationDuration();
      if (this.isShowLeft) {
        popupAnimation = PopupAnimation.ScrollAlphaFromLeftBottom;
      } else {
        popupAnimation = PopupAnimation.ScrollAlphaFromRightBottom;
      } 
      scrollScaleAnimator = new ScrollScaleAnimator(view, i, popupAnimation);
    } else {
      PopupAnimation popupAnimation;
      View view = getPopupContentView();
      int i = getAnimationDuration();
      if (this.isShowLeft) {
        popupAnimation = PopupAnimation.ScrollAlphaFromLeftTop;
      } else {
        popupAnimation = PopupAnimation.ScrollAlphaFromRightTop;
      } 
      scrollScaleAnimator = new ScrollScaleAnimator(view, i, popupAnimation);
    } 
    return (PopupAnimator)scrollScaleAnimator;
  }
  
  protected void initAndStartAnimation() {
    initAnimator();
    doShowAnimation();
    doAfterShow();
  }
  
  protected void initPopupContent() {
    super.initPopupContent();
    if (this.attachPopupContainer.getChildCount() == 0)
      addInnerContent(); 
    if (this.popupInfo.atView != null || this.popupInfo.touchPoint != null) {
      this.defaultOffsetY = this.popupInfo.offsetY;
      this.defaultOffsetX = this.popupInfo.offsetX;
      this.attachPopupContainer.setTranslationX(this.popupInfo.offsetX);
      this.attachPopupContainer.setTranslationY(this.popupInfo.offsetY);
      applyBg();
      XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
            final AttachPopupView this$0;
            
            public void run() {
              AttachPopupView.this.doAttach();
            }
          });
      return;
    } 
    throw new IllegalArgumentException("atView() or watchView() must be called for AttachPopupView before show()！");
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
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\AttachPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */