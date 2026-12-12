package com.lxj.xpopup.core;

import android.app.Dialog;
import android.content.Context;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import com.lxj.xpopup.R;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.enums.PopupStatus;
import com.lxj.xpopup.util.KeyboardUtils;
import com.lxj.xpopup.util.XPermission;

public class FullScreenDialog extends Dialog {
  BasePopupView contentView;
  
  public FullScreenDialog(Context paramContext) {
    super(paramContext, R.style._XPopup_TransparentDialog);
  }
  
  private int getNavigationBarColor() {
    int i;
    if (this.contentView.popupInfo.navigationBarColor == 0) {
      i = XPopup.getNavigationBarColor();
    } else {
      i = this.contentView.popupInfo.navigationBarColor;
    } 
    return i;
  }
  
  private String getResNameById(int paramInt) {
    try {
      return getContext().getResources().getResourceEntryName(paramInt);
    } catch (Exception exception) {
      return "";
    } 
  }
  
  private void setStatusBarLightMode() {
    int i;
    if (!this.contentView.popupInfo.hasStatusBar.booleanValue()) {
      ViewGroup viewGroup = (ViewGroup)getWindow().getDecorView();
      getWindow().getDecorView().setSystemUiVisibility(viewGroup.getSystemUiVisibility() | 0x504);
      return;
    } 
    if (this.contentView.popupInfo.isLightStatusBar == 0) {
      i = XPopup.isLightStatusBar;
    } else {
      i = this.contentView.popupInfo.isLightStatusBar;
    } 
    if (i != 0) {
      View view = getWindow().getDecorView();
      int j = view.getSystemUiVisibility();
      if (i > 0) {
        i = j | 0x2000;
      } else {
        i = j & 0xFFFFDFFF;
      } 
      view.setSystemUiVisibility(i);
      getWindow().setStatusBarColor(this.contentView.popupInfo.statusBarBgColor);
    } 
  }
  
  public void hideNavigationBar() {
    ViewGroup viewGroup = (ViewGroup)getWindow().getDecorView();
    int i = viewGroup.getChildCount();
    for (byte b = 0; b < i; b++) {
      View view = viewGroup.getChildAt(b);
      int j = view.getId();
      if (j != -1 && "navigationBarBackground".equals(getResNameById(j)))
        view.setVisibility(4); 
    } 
    viewGroup.setSystemUiVisibility(viewGroup.getSystemUiVisibility() | 0x1202);
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    if (getWindow() != null) {
      BasePopupView basePopupView = this.contentView;
      if (basePopupView != null && basePopupView.popupInfo != null) {
        if (this.contentView.popupInfo.enableShowWhenAppBackground && XPermission.create(getContext(), new String[0]).isGrantedDrawOverlays())
          getWindow().setType(2038); 
        if (this.contentView.popupInfo.keepScreenOn)
          getWindow().addFlags(128); 
        getWindow().getDecorView().setPadding(0, 0, 0, 0);
        (getWindow().getAttributes()).format = -2;
        getWindow().setFlags(16777216, 16777216);
        getWindow().setSoftInputMode(16);
        getWindow().setLayout(-1, -1);
        getWindow().getDecorView().setSystemUiVisibility(1280);
        getWindow().setBackgroundDrawable(null);
        setWindowFlag(201326592, false);
        getWindow().setStatusBarColor(0);
        int i = getNavigationBarColor();
        if (i != 0)
          getWindow().setNavigationBarColor(i); 
        getWindow().addFlags(-2147483648);
        if (!this.contentView.popupInfo.isRequestFocus) {
          if (this.contentView.popupInfo.isCoverSoftInput.booleanValue()) {
            i = 131080;
          } else {
            i = 8;
          } 
          setWindowFlag(i, true);
        } else if (this.contentView.popupInfo.isCoverSoftInput.booleanValue()) {
          setWindowFlag(131072, true);
        } 
        setStatusBarLightMode();
        setNavBarLightMode();
        setContentView((View)this.contentView);
      } 
    } 
  }
  
  public void onWindowFocusChanged(boolean paramBoolean) {
    super.onWindowFocusChanged(paramBoolean);
    setStatusBarLightMode();
    setNavBarLightMode();
    if (paramBoolean) {
      BasePopupView basePopupView = this.contentView;
      if (basePopupView != null && basePopupView.hasMoveUp && this.contentView.popupStatus == PopupStatus.Show) {
        this.contentView.focusAndProcessBackPress();
        KeyboardUtils.showSoftInput((View)this.contentView);
      } 
    } 
  }
  
  public FullScreenDialog setContent(BasePopupView paramBasePopupView) {
    if (paramBasePopupView.getParent() != null)
      ((ViewGroup)paramBasePopupView.getParent()).removeView((View)paramBasePopupView); 
    this.contentView = paramBasePopupView;
    return this;
  }
  
  public void setNavBarLightMode() {
    int i;
    if (!this.contentView.popupInfo.hasNavigationBar.booleanValue())
      hideNavigationBar(); 
    if (this.contentView.popupInfo.isLightNavigationBar == 0) {
      i = XPopup.isLightNavigationBar;
    } else {
      i = this.contentView.popupInfo.isLightNavigationBar;
    } 
    if (i != 0) {
      View view = getWindow().getDecorView();
      int j = view.getSystemUiVisibility();
      if (i > 0) {
        i = j | 0x10;
      } else {
        i = j & 0xFFFFFFEF;
      } 
      view.setSystemUiVisibility(i);
    } 
  }
  
  public void setWindowFlag(int paramInt, boolean paramBoolean) {
    WindowManager.LayoutParams layoutParams = getWindow().getAttributes();
    if (paramBoolean) {
      layoutParams.flags = paramInt | layoutParams.flags;
    } else {
      layoutParams.flags = (paramInt ^ 0xFFFFFFFF) & layoutParams.flags;
    } 
    getWindow().setAttributes(layoutParams);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\core\FullScreenDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */