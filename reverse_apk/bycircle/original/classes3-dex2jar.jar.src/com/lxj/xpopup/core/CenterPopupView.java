package com.lxj.xpopup.core;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.lxj.xpopup.R;
import com.lxj.xpopup.animator.PopupAnimator;
import com.lxj.xpopup.animator.ScaleAlphaAnimator;
import com.lxj.xpopup.enums.PopupAnimation;
import com.lxj.xpopup.util.XPopupUtils;

public class CenterPopupView extends BasePopupView {
  protected int bindItemLayoutId;
  
  protected int bindLayoutId;
  
  protected FrameLayout centerPopupContainer = (FrameLayout)findViewById(R.id.centerPopupContainer);
  
  protected View contentView;
  
  public CenterPopupView(Context paramContext) {
    super(paramContext);
  }
  
  protected void addInnerContent() {
    View view = LayoutInflater.from(getContext()).inflate(getImplLayoutId(), (ViewGroup)this.centerPopupContainer, false);
    this.contentView = view;
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)view.getLayoutParams();
    layoutParams.gravity = 17;
    this.centerPopupContainer.addView(this.contentView, (ViewGroup.LayoutParams)layoutParams);
  }
  
  protected void applyDarkTheme() {
    super.applyDarkTheme();
    this.centerPopupContainer.setBackground(XPopupUtils.createDrawable(getResources().getColor(R.color._xpopup_dark_color), this.popupInfo.borderRadius));
  }
  
  protected void applyLightTheme() {
    super.applyLightTheme();
    this.centerPopupContainer.setBackground(XPopupUtils.createDrawable(getResources().getColor(R.color._xpopup_light_color), this.popupInfo.borderRadius));
  }
  
  protected void applyTheme() {
    if (this.bindLayoutId == 0)
      if (this.popupInfo.isDarkTheme) {
        applyDarkTheme();
      } else {
        applyLightTheme();
      }  
  }
  
  protected void doMeasure() {
    super.doMeasure();
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), null);
  }
  
  protected int getImplLayoutId() {
    return 0;
  }
  
  protected final int getInnerLayoutId() {
    return R.layout._xpopup_center_popup_view;
  }
  
  protected int getMaxWidth() {
    int i;
    if (this.popupInfo == null)
      return 0; 
    if (this.popupInfo.maxWidth == 0) {
      i = (int)(XPopupUtils.getAppWidth(getContext()) * 0.85F);
    } else {
      i = this.popupInfo.maxWidth;
    } 
    return i;
  }
  
  protected PopupAnimator getPopupAnimator() {
    return (PopupAnimator)new ScaleAlphaAnimator(getPopupContentView(), getAnimationDuration(), PopupAnimation.ScaleAlphaFromCenter);
  }
  
  protected void initPopupContent() {
    super.initPopupContent();
    if (this.centerPopupContainer.getChildCount() == 0)
      addInnerContent(); 
    getPopupContentView().setTranslationX(this.popupInfo.offsetX);
    getPopupContentView().setTranslationY(this.popupInfo.offsetY);
    XPopupUtils.applyPopupSize((ViewGroup)getPopupContentView(), getMaxWidth(), getMaxHeight(), getPopupWidth(), getPopupHeight(), null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\CenterPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */