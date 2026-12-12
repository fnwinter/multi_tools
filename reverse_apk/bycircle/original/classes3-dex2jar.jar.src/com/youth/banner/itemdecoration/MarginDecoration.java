package com.youth.banner.itemdecoration;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

public class MarginDecoration extends RecyclerView.ItemDecoration {
  private int mMarginPx;
  
  public MarginDecoration(int paramInt) {
    this.mMarginPx = paramInt;
  }
  
  private LinearLayoutManager requireLinearLayoutManager(RecyclerView paramRecyclerView) {
    RecyclerView.LayoutManager layoutManager = paramRecyclerView.getLayoutManager();
    if (layoutManager instanceof LinearLayoutManager)
      return (LinearLayoutManager)layoutManager; 
    throw new IllegalStateException("The layoutManager must be LinearLayoutManager");
  }
  
  public void getItemOffsets(Rect paramRect, View paramView, RecyclerView paramRecyclerView, RecyclerView.State paramState) {
    if (requireLinearLayoutManager(paramRecyclerView).getOrientation() == 1) {
      paramRect.top = this.mMarginPx;
      paramRect.bottom = this.mMarginPx;
    } else {
      paramRect.left = this.mMarginPx;
      paramRect.right = this.mMarginPx;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\itemdecoration\MarginDecoration.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */