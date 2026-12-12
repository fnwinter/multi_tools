package com.lxj.xpopup.interfaces;

import com.lxj.xpopup.core.BasePopupView;

public interface XPopupCallback {
  void beforeDismiss(BasePopupView paramBasePopupView);
  
  void beforeShow(BasePopupView paramBasePopupView);
  
  boolean onBackPressed(BasePopupView paramBasePopupView);
  
  void onClickOutside(BasePopupView paramBasePopupView);
  
  void onCreated(BasePopupView paramBasePopupView);
  
  void onDismiss(BasePopupView paramBasePopupView);
  
  void onDrag(BasePopupView paramBasePopupView, int paramInt, float paramFloat, boolean paramBoolean);
  
  void onKeyBoardStateChanged(BasePopupView paramBasePopupView, int paramInt);
  
  void onShow(BasePopupView paramBasePopupView);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\interfaces\XPopupCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */