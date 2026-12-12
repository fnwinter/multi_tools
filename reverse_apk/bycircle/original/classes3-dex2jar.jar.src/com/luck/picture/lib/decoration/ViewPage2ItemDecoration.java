package com.luck.picture.lib.decoration;

import android.graphics.Rect;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

public class ViewPage2ItemDecoration extends RecyclerView.ItemDecoration {
  private final int spacing;
  
  private final int spanCount;
  
  public ViewPage2ItemDecoration(int paramInt1, int paramInt2) {
    this.spanCount = paramInt1;
    this.spacing = paramInt2;
  }
  
  public void getItemOffsets(Rect paramRect, View paramView, RecyclerView paramRecyclerView, RecyclerView.State paramState) {
    int j = paramRecyclerView.getChildAdapterPosition(paramView);
    int i = this.spanCount;
    int k = j % i;
    j = this.spacing;
    paramRect.left = j - k * j / i;
    paramRect.right = (k + 1) * this.spacing / this.spanCount;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\decoration\ViewPage2ItemDecoration.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */