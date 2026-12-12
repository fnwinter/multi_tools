package com.scwang.smart.refresh.layout.simple;

import android.graphics.PointF;
import android.view.View;
import com.scwang.smart.refresh.layout.listener.ScrollBoundaryDecider;
import com.scwang.smart.refresh.layout.util.SmartUtil;

public class SimpleBoundaryDecider implements ScrollBoundaryDecider {
  public ScrollBoundaryDecider boundary;
  
  public PointF mActionEvent;
  
  public boolean mEnableLoadMoreWhenContentNotFull = true;
  
  public boolean canLoadMore(View paramView) {
    ScrollBoundaryDecider scrollBoundaryDecider = this.boundary;
    return (scrollBoundaryDecider != null) ? scrollBoundaryDecider.canLoadMore(paramView) : SmartUtil.canLoadMore(paramView, this.mActionEvent, this.mEnableLoadMoreWhenContentNotFull);
  }
  
  public boolean canRefresh(View paramView) {
    ScrollBoundaryDecider scrollBoundaryDecider = this.boundary;
    return (scrollBoundaryDecider != null) ? scrollBoundaryDecider.canRefresh(paramView) : SmartUtil.canRefresh(paramView, this.mActionEvent);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\simple\SimpleBoundaryDecider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */