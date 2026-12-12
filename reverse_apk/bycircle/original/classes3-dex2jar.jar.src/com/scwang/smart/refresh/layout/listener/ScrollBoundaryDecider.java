package com.scwang.smart.refresh.layout.listener;

import android.view.View;

public interface ScrollBoundaryDecider {
  boolean canLoadMore(View paramView);
  
  boolean canRefresh(View paramView);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\listener\ScrollBoundaryDecider.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */