package com.lxj.xpopup.core;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.lxj.xpopup.R;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.TranslateAnimator;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.enums.PopupStatus;
import com.lxj.xpopup.util.KeyboardUtils;
import com.lxj.xpopup.util.XPopupUtils;
import com.lxj.xpopup.widget.SmartDragLayout;

public class BottomPopupView extends BasePopupView {
  protected SmartDragLayout bottomPopupContainer = (SmartDragLayout)findViewById(R.id.bottomPopupContainer);
  
  private TranslateAnimator translateAnimator;
  
  public BottomPopupView(Context paramContext) {
    super(paramContext);
  }
  
  protected void addInnerContent() {
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.bottomPopupContainer, false);
    this.bottomPopupContainer.addView(view);
  }
  
  public void dismiss() {
    if (this.popupInfo == null)
      return; 
    if (this.popupInfo.enableDrag) {
      if (this.popupStatus == PopupStatus.Dismissing)
        return; 
      this.popupStatus = PopupStatus.Dismissing;
      if (this.popupInfo.autoOpenSoftInput.booleanValue())
        KeyboardUtils.hideSoftInput((View)this); 
      clearFocus();
      this.bottomPopupContainer.close();
    } else {
      super.dismiss();
    } 
  }
  
  protected void doAfterDismiss() {
    if (this.popupInfo == null)
      return; 
    if (this.popupInfo.enableDrag) {
      if (this.popupInfo.autoOpenSoftInput.booleanValue())
        KeyboardUtils.hideSoftInput((View)this); 
      this.handler.removeCallbacks(this.doAfterDismissTask);
      this.handler.postDelayed(this.doAfterDismissTask, 0L);
    } else {
      super.doAfterDismiss();
    } 
  }
  
  public void doDismissAnimation() {
    if (this.popupInfo == null)
      return; 
    if (this.popupInfo.enableDrag) {
      if (this.popupInfo.hasBlurBg.booleanValue() && this.blurAnimator != null)
        this.blurAnimator.animateDismiss(); 
      this.bottomPopupContainer.close();
    } else {
      super.doDismissAnimation();
    } 
  }
  
  protected void doMeasure() {
    super.doMeasure();
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), null);
  }
  
  public void doShowAnimation() {
    if (this.popupInfo == null)
      return; 
    if (this.popupInfo.enableDrag) {
      if (this.popupInfo.hasBlurBg.booleanValue() && this.blurAnimator != null)
        this.blurAnimator.animateShow(); 
      this.bottomPopupContainer.open();
    } else {
      super.doShowAnimation();
    } 
  }
  
  protected int getImplLayoutId() {
    return 0;
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_bottom_popup_view;
  }
  
  protected PopupAnimator getPopupAnimator() {
    PopupInfo popupInfo = this.popupInfo;
    TranslateAnimator translateAnimator = null;
    if (popupInfo == null)
      return null; 
    if (this.translateAnimator == null)
      this.translateAnimator = new TranslateAnimator(getPopupContentView(), getAnimationDuration(), PopupAnimation.TranslateFromBottom); 
    if (!this.popupInfo.enableDrag)
      translateAnimator = this.translateAnimator; 
    return (PopupAnimator)translateAnimator;
  }
  
  protected void initPopupContent() {
    super.initPopupContent();
    if (this.bottomPopupContainer.getChildCount() == 0)
      addInnerContent(); 
    this.bottomPopupContainer.setDuration(getAnimationDuration());
    this.bottomPopupContainer.enableDrag(this.popupInfo.enableDrag);
    if (this.popupInfo.enableDrag) {
      this.popupInfo.popupAnimation = null;
      getPopupImplView().setTranslationX(this.popupInfo.offsetX);
      getPopupImplView().setTranslationY(this.popupInfo.offsetY);
    } else {
      getPopupContentView().setTranslationX(this.popupInfo.offsetX);
      getPopupContentView().setTranslationY(this.popupInfo.offsetY);
    } 
    this.bottomPopupContainer.dismissOnTouchOutside(this.popupInfo.isDismissOnTouchOutside.booleanValue());
    this.bottomPopupContainer.isThreeDrag(this.popupInfo.isThreeDrag);
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), null);
    this.bottomPopupContainer.setOnCloseListener(new SmartDragLayout.OnCloseListener() {
          final BottomPopupView this$0;
          
          public void onClose() {
            BottomPopupView.this.beforeDismiss();
            if (BottomPopupView.this.popupInfo != null && BottomPopupView.this.popupInfo.xPopupCallback != null)
              BottomPopupView.this.popupInfo.xPopupCallback.beforeDismiss(BottomPopupView.this); 
            BottomPopupView.this.doAfterDismiss();
          }
          
          public void onDrag(int param1Int, float param1Float, boolean param1Boolean) {
            if (BottomPopupView.this.popupInfo == null)
              return; 
            if (BottomPopupView.this.popupInfo.xPopupCallback != null)
              BottomPopupView.this.popupInfo.xPopupCallback.onDrag(BottomPopupView.this, param1Int, param1Float, param1Boolean); 
            if (BottomPopupView.this.popupInfo.hasShadowBg.booleanValue() && !BottomPopupView.this.popupInfo.hasBlurBg.booleanValue()) {
              BottomPopupView bottomPopupView = BottomPopupView.this;
              bottomPopupView.setBackgroundColor(bottomPopupView.shadowBgAnimator.calculateBgColor(param1Float));
            } 
          }
          
          public void onOpen() {}
        });
    this.bottomPopupContainer.setOnClickListener(new View.OnClickListener() {
          final BottomPopupView this$0;
          
          public void onClick(View param1View) {
            if (BottomPopupView.this.popupInfo != null) {
              if (BottomPopupView.this.popupInfo.xPopupCallback != null)
                BottomPopupView.this.popupInfo.xPopupCallback.onClickOutside(BottomPopupView.this); 
              if (BottomPopupView.this.popupInfo.isDismissOnTouchOutside != null)
                BottomPopupView.this.dismiss(); 
            } 
          }
        });
  }
  
  protected void onDetachedFromWindow() {
    if (this.popupInfo != null && !this.popupInfo.enableDrag && this.translateAnimator != null) {
      getPopupContentView().setTranslationX(this.translateAnimator.startTranslationX);
      getPopupContentView().setTranslationY(this.translateAnimator.startTranslationY);
      this.translateAnimator.hasInit = true;
    } 
    super.onDetachedFromWindow();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\BottomPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */