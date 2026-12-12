package com.google.android.material.navigationrail;

import android.content.Context;
import android.view.View;
import android.widget.FrameLayout;

public class NavigationRailFrameLayout extends FrameLayout {
  int paddingTop = 0;
  
  boolean scrollingEnabled = false;
  
  public NavigationRailFrameLayout(Context paramContext) {
    super(paramContext);
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onLayout(paramBoolean, paramInt1, paramInt2, paramInt3, paramInt4);
    paramInt3 = getChildCount();
    paramInt2 = this.paddingTop;
    for (paramInt1 = 0; paramInt1 < paramInt3; paramInt1++) {
      View view = getChildAt(paramInt1);
      FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)view.getLayoutParams();
      paramInt2 = Math.max(paramInt2, view.getTop()) + layoutParams.topMargin;
      view.layout(view.getLeft(), paramInt2, view.getRight(), view.getMeasuredHeight() + paramInt2);
      paramInt2 += view.getMeasuredHeight() + layoutParams.bottomMargin;
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    int k = getChildCount();
    int i = 0;
    View view = getChildAt(0);
    int m = View.MeasureSpec.getSize(paramInt2);
    int j = paramInt2;
    if (k > 1) {
      view = getChildAt(0);
      measureChild(view, paramInt1, paramInt2);
      FrameLayout.LayoutParams layoutParams1 = (FrameLayout.LayoutParams)view.getLayoutParams();
      j = view.getMeasuredHeight();
      i = layoutParams1.bottomMargin;
      k = layoutParams1.topMargin + j + i;
      int n = this.paddingTop;
      View view1 = getChildAt(1);
      i = k;
      view = view1;
      j = paramInt2;
      if (!this.scrollingEnabled) {
        j = View.MeasureSpec.makeMeasureSpec(m - k - n, -2147483648);
        view = view1;
        i = k;
      } 
    } 
    FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)view.getLayoutParams();
    measureChild(view, paramInt1, j);
    paramInt2 = view.getMeasuredHeight();
    paramInt1 = layoutParams.bottomMargin;
    j = layoutParams.topMargin;
    paramInt1 = Math.max(m, this.paddingTop + i + paramInt2 + paramInt1 + j);
    setMeasuredDimension(getMeasuredWidth(), paramInt1);
  }
  
  public void setPaddingTop(int paramInt) {
    this.paddingTop = paramInt;
  }
  
  public void setScrollingEnabled(boolean paramBoolean) {
    this.scrollingEnabled = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigationrail\NavigationRailFrameLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */