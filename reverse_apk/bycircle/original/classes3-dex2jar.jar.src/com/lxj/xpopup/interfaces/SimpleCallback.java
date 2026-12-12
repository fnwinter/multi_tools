package com.lxj.xpopup.interfaces;

import com.lxj.xpopup.core.BasePopupView;

public class SimpleCallback implements XPopupCallback {
  public void beforeDismiss(BasePopupView paramBasePopupView) {}
  
  public void beforeShow(BasePopupView paramBasePopupView) {}
  
  public boolean onBackPressed(BasePopupView paramBasePopupView) {
    return false;
  }
  
  public void onClickOutside(BasePopupView paramBasePopupView) {}
  
  public void onCreated(BasePopupView paramBasePopupView) {}
  
  public void onDismiss(BasePopupView paramBasePopupView) {}
  
  public void onDrag(BasePopupView paramBasePopupView, int paramInt, float paramFloat, boolean paramBoolean) {}
  
  public void onKeyBoardStateChanged(BasePopupView paramBasePopupView, int paramInt) {}
  
  public void onShow(BasePopupView paramBasePopupView) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\interfaces\SimpleCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */