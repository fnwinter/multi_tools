package com.scwang.smart.refresh.layout.listener;

import com.scwang.smart.refresh.layout.api.RefreshFooter;
import com.scwang.smart.refresh.layout.api.RefreshHeader;

public interface OnMultiListener extends OnRefreshLoadMoreListener, OnStateChangedListener {
  void onFooterFinish(RefreshFooter paramRefreshFooter, boolean paramBoolean);
  
  void onFooterMoving(RefreshFooter paramRefreshFooter, boolean paramBoolean, float paramFloat, int paramInt1, int paramInt2, int paramInt3);
  
  void onFooterReleased(RefreshFooter paramRefreshFooter, int paramInt1, int paramInt2);
  
  void onFooterStartAnimator(RefreshFooter paramRefreshFooter, int paramInt1, int paramInt2);
  
  void onHeaderFinish(RefreshHeader paramRefreshHeader, boolean paramBoolean);
  
  void onHeaderMoving(RefreshHeader paramRefreshHeader, boolean paramBoolean, float paramFloat, int paramInt1, int paramInt2, int paramInt3);
  
  void onHeaderReleased(RefreshHeader paramRefreshHeader, int paramInt1, int paramInt2);
  
  void onHeaderStartAnimator(RefreshHeader paramRefreshHeader, int paramInt1, int paramInt2);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\listener\OnMultiListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */