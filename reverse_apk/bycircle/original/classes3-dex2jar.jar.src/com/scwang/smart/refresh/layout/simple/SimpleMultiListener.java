package com.scwang.smart.refresh.layout.simple;

import com.scwang.smart.refresh.layout.api.RefreshFooter;
import com.scwang.smart.refresh.layout.api.RefreshHeader;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.listener.OnMultiListener;

public class SimpleMultiListener implements OnMultiListener {
  public void onFooterFinish(RefreshFooter paramRefreshFooter, boolean paramBoolean) {}
  
  public void onFooterMoving(RefreshFooter paramRefreshFooter, boolean paramBoolean, float paramFloat, int paramInt1, int paramInt2, int paramInt3) {}
  
  public void onFooterReleased(RefreshFooter paramRefreshFooter, int paramInt1, int paramInt2) {}
  
  public void onFooterStartAnimator(RefreshFooter paramRefreshFooter, int paramInt1, int paramInt2) {}
  
  public void onHeaderFinish(RefreshHeader paramRefreshHeader, boolean paramBoolean) {}
  
  public void onHeaderMoving(RefreshHeader paramRefreshHeader, boolean paramBoolean, float paramFloat, int paramInt1, int paramInt2, int paramInt3) {}
  
  public void onHeaderReleased(RefreshHeader paramRefreshHeader, int paramInt1, int paramInt2) {}
  
  public void onHeaderStartAnimator(RefreshHeader paramRefreshHeader, int paramInt1, int paramInt2) {}
  
  public void onLoadMore(RefreshLayout paramRefreshLayout) {}
  
  public void onRefresh(RefreshLayout paramRefreshLayout) {}
  
  public void onStateChanged(RefreshLayout paramRefreshLayout, RefreshState paramRefreshState1, RefreshState paramRefreshState2) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\simple\SimpleMultiListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */