package com.scwang.smart.refresh.layout.api;

import android.animation.ValueAnimator;
import android.view.MotionEvent;
import android.view.View;
import com.scwang.smart.refresh.layout.listener.ScrollBoundaryDecider;

public interface RefreshContent {
  boolean canLoadMore();
  
  boolean canRefresh();
  
  View getScrollableView();
  
  View getView();
  
  void moveSpinner(int paramInt1, int paramInt2, int paramInt3);
  
  void onActionDown(MotionEvent paramMotionEvent);
  
  ValueAnimator.AnimatorUpdateListener scrollContentWhenFinished(int paramInt);
  
  void setEnableLoadMoreWhenContentNotFull(boolean paramBoolean);
  
  void setScrollBoundaryDecider(ScrollBoundaryDecider paramScrollBoundaryDecider);
  
  void setUpComponent(RefreshKernel paramRefreshKernel, View paramView1, View paramView2);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\api\RefreshContent.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */