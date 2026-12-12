package com.scwang.smart.refresh.header;

import android.content.Context;
import android.util.AttributeSet;
import com.scwang.smart.refresh.header.falsify.FalsifyAbstract;
import com.scwang.smart.refresh.layout.api.RefreshHeader;
import com.scwang.smart.refresh.layout.api.RefreshLayout;

public class FalsifyHeader extends FalsifyAbstract implements RefreshHeader {
  public FalsifyHeader(Context paramContext) {
    this(paramContext, null);
  }
  
  public FalsifyHeader(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet, 0);
  }
  
  public void onReleased(RefreshLayout paramRefreshLayout, int paramInt1, int paramInt2) {
    if (this.mRefreshKernel != null)
      paramRefreshLayout.closeHeaderOrFooter(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\header\FalsifyHeader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */