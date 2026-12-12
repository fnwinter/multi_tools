package com.scwang.smart.refresh.header;

import android.content.Context;
import android.util.AttributeSet;
import com.scwang.smart.refresh.header.falsify.FalsifyAbstract;
import com.scwang.smart.refresh.layout.api.RefreshFooter;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.api.RefreshLayout;

public class FalsifyFooter extends FalsifyAbstract implements RefreshFooter {
  public FalsifyFooter(Context paramContext) {
    this(paramContext, null);
  }
  
  public FalsifyFooter(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet, 0);
  }
  
  public void onInitialized(RefreshKernel paramRefreshKernel, int paramInt1, int paramInt2) {
    this.mRefreshKernel = paramRefreshKernel;
    paramRefreshKernel.getRefreshLayout().setEnableAutoLoadMore(false);
  }
  
  public void onReleased(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    if (this.mRefreshKernel != null)
      paramRefreshLayout.closeHeaderOrFooter(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\header\FalsifyFooter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */