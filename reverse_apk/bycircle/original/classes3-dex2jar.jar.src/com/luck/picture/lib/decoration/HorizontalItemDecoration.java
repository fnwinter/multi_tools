package com.luck.picture.lib.decoration;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

public class HorizontalItemDecoration extends RecyclerView.ItemDecoration {
  private final int spacing;
  
  private final int spanCount;
  
  public HorizontalItemDecoration(int paramInt1, int paramInt2) {
    this.spanCount = paramInt1;
    this.spacing = paramInt2;
  }
  
  public void getItemOffsets(Rect paramRect, View paramView, RecyclerView paramRecyclerView, RecyclerView.State paramState) {
    int i = paramRecyclerView.getChildAdapterPosition(paramView);
    int k = this.spanCount;
    int j = i % k;
    if (i == 0) {
      int m = this.spacing;
      paramRect.left = m - j * m / k;
    } else {
      paramRect.left = this.spacing * j / k;
    } 
    k = this.spacing;
    paramRect.right = k - (j + 1) * k / this.spanCount;
    if (i < this.spanCount)
      paramRect.top = this.spacing; 
    paramRect.bottom = this.spacing;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\decoration\HorizontalItemDecoration.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */