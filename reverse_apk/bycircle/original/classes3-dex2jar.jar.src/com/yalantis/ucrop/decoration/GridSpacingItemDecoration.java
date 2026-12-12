package com.yalantis.ucrop.decoration;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

public class GridSpacingItemDecoration extends RecyclerView.ItemDecoration {
  private final boolean includeEdge;
  
  private final int spacing;
  
  private final int spanCount;
  
  public GridSpacingItemDecoration(int paramInt1, int paramInt2, boolean paramBoolean) {
    this.spanCount = paramInt1;
    this.spacing = paramInt2;
    this.includeEdge = paramBoolean;
  }
  
  public void getItemOffsets(Rect paramRect, View paramView, RecyclerView paramRecyclerView, RecyclerView.State paramState) {
    int i = paramRecyclerView.getChildAdapterPosition(paramView);
    int k = this.spanCount;
    int j = i % k;
    if (this.includeEdge) {
      int m = this.spacing;
      paramRect.left = m - j * m / k;
      paramRect.right = (j + 1) * this.spacing / this.spanCount;
    } else {
      paramRect.left = this.spacing * j / k;
      int m = this.spacing;
      paramRect.right = m - (j + 1) * m / this.spanCount;
    } 
    if (i < this.spanCount)
      paramRect.top = this.spacing; 
    paramRect.bottom = this.spacing;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\decoration\GridSpacingItemDecoration.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */