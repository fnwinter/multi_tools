package com.lxj.xpopup.impl;

import android.content.Context;
import android.graphics.Rect;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.lxj.xpopup.R;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.TranslateAnimator;
import com.lxj.xpopup.core.BasePopupView;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.enums.PopupPosition;
import com.lxj.xpopup.interfaces.OnClickOutsideListener;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.PartShadowContainer;

public abstract class PartShadowPopupView extends BasePopupView {
  protected PartShadowContainer attachPopupContainer;
  
  private boolean hasInit = false;
  
  public boolean isShowUp;
  
  public PartShadowPopupView(Context paramContext) {
    super(paramContext);
    PartShadowContainer partShadowContainer = (PartShadowContainer)findViewById(R.id.attachPopupContainer);
    this.attachPopupContainer = partShadowContainer;
    partShadowContainer.popupView = this;
  }
  
  private void initAndStartAnimation() {
    if (this.hasInit)
      return; 
    this.hasInit = true;
    initAnimator();
    doShowAnimation();
    doAfterShow();
  }
  
  protected void addInnerContent() {
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.attachPopupContainer, false);
    this.attachPopupContainer.addView(view);
  }
  
  public void doAttach() {
    if (this.popupInfo.atView != null) {
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)getPopupContentView().getLayoutParams();
      Rect rect = this.popupInfo.getAtViewRect();
      int j = rect.top;
      int i = rect.height() / 2;
      View view = getPopupImplView();
      FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams)view.getLayoutParams();
      FrameLayout.LayoutParams layoutParams1 = layoutParams2;
      if (layoutParams2 == null)
        layoutParams1 = new FrameLayout.LayoutParams(-2, -2); 
      if ((j + i > getMeasuredHeight() / 2 || this.popupInfo.popupPosition == PopupPosition.Top) && this.popupInfo.popupPosition != PopupPosition.Bottom) {
        marginLayoutParams.height = rect.top;
        this.isShowUp = true;
        layoutParams1.gravity = 80;
        if (getMaxHeight() > 0)
          layoutParams1.height = Math.min(view.getMeasuredHeight(), getMaxHeight()); 
      } else {
        marginLayoutParams.height = getMeasuredHeight() - rect.bottom;
        this.isShowUp = false;
        marginLayoutParams.topMargin = rect.bottom;
        layoutParams1.gravity = 48;
        if (getMaxHeight() > 0)
          layoutParams1.height = Math.min(view.getMeasuredHeight(), getMaxHeight()); 
      } 
      getPopupContentView().setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams);
      view.setLayoutParams((ViewGroup.LayoutParams)layoutParams1);
      getPopupContentView().post(new Runnable() {
            final PartShadowPopupView this$0;
            
            public void run() {
              PartShadowPopupView.this.initAndStartAnimation();
              PartShadowPopupView.this.getPopupImplView().setAlpha(1.0F);
            }
          });
      this.attachPopupContainer.notDismissArea = this.popupInfo.notDismissWhenTouchInArea;
      this.attachPopupContainer.setOnClickOutsideListener(new OnClickOutsideListener() {
            final PartShadowPopupView this$0;
            
            public void onClickOutside() {
              if (PartShadowPopupView.this.popupInfo.isDismissOnTouchOutside.booleanValue())
                PartShadowPopupView.this.dismiss(); 
            }
          });
      return;
    } 
    throw new IllegalArgumentException("atView() must be called before show()！");
  }
  
  protected void doMeasure() {
    super.doMeasure();
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
          final PartShadowPopupView this$0;
          
          public void run() {
            PartShadowPopupView.this.doAttach();
          }
        });
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_partshadow_popup_view;
  }
  
  protected PopupAnimator getPopupAnimator() {
    PopupAnimation popupAnimation;
    View view = getPopupImplView();
    int i = getAnimationDuration();
    if (this.isShowUp) {
      popupAnimation = PopupAnimation.TranslateFromBottom;
    } else {
      popupAnimation = PopupAnimation.TranslateFromTop;
    } 
    return (PopupAnimator)new TranslateAnimator(view, i, popupAnimation);
  }
  
  protected void initPopupContent() {
    if (this.attachPopupContainer.getChildCount() == 0)
      addInnerContent(); 
    if (this.popupInfo.hasShadowBg.booleanValue())
      this.shadowBgAnimator.targetView = getPopupContentView(); 
    getPopupImplView().setTranslationX(this.popupInfo.offsetX);
    getPopupImplView().setTranslationY(this.popupInfo.offsetY);
    getPopupImplView().setAlpha(0.0F);
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), new Runnable() {
          final PartShadowPopupView this$0;
          
          public void run() {
            PartShadowPopupView.this.doAttach();
          }
        });
  }
  
  protected void onDismiss() {
    super.onDismiss();
    this.hasInit = false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\PartShadowPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */