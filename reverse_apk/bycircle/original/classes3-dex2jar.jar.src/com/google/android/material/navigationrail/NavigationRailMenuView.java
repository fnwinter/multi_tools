package com.google.android.material.navigationrail;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.google.android.material.navigation.NavigationBarItemView;
import com.google.android.material.navigation.NavigationBarMenuView;

public class NavigationRailMenuView extends NavigationBarMenuView {
  private int itemMinimumHeight = -1;
  
  private int itemSpacing = 0;
  
  private final FrameLayout.LayoutParams layoutParams;
  
  public NavigationRailMenuView(Context paramContext) {
    super(paramContext);
    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
    this.layoutParams = layoutParams;
    layoutParams.gravity = 49;
    setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    setItemActiveIndicatorResizeable(true);
  }
  
  private int makeSharedHeightSpec(int paramInt1, int paramInt2, int paramInt3) {
    paramInt3 = paramInt2 / Math.max(1, paramInt3);
    paramInt2 = this.itemMinimumHeight;
    if (paramInt2 != -1) {
      paramInt1 = paramInt2;
    } else {
      paramInt1 = View.MeasureSpec.getSize(paramInt1);
    } 
    return View.MeasureSpec.makeMeasureSpec(Math.min(paramInt1, paramInt3), 0);
  }
  
  private int measureChildHeight(View paramView, int paramInt1, int paramInt2) {
    paramView.measure(paramInt1, paramInt2);
    return (paramView.getVisibility() != 8) ? paramView.getMeasuredHeight() : 0;
  }
  
  private int measureSharedChildHeights(int paramInt1, int paramInt2, int paramInt3, View paramView) {
    int n = View.MeasureSpec.makeMeasureSpec(paramInt2, 0);
    int m = getChildCount();
    int j = 0;
    int k = 0;
    int i = paramInt2;
    paramInt2 = k;
    while (j < m) {
      View view = getChildAt(j);
      int i1 = paramInt2;
      k = i;
      if (!(view instanceof NavigationBarItemView)) {
        i1 = measureChildHeight(view, paramInt1, n);
        k = i - i1;
        i1 = paramInt2 + i1;
      } 
      j++;
      paramInt2 = i1;
      i = k;
    } 
    i = Math.max(i, 0);
    if (paramView == null) {
      paramInt3 = makeSharedHeightSpec(paramInt1, i, paramInt3);
    } else {
      paramInt3 = View.MeasureSpec.makeMeasureSpec(paramView.getMeasuredHeight(), 0);
    } 
    i = 0;
    k = 0;
    while (i < m) {
      View view = getChildAt(i);
      j = k;
      if (view.getVisibility() == 0)
        j = k + 1; 
      int i1 = paramInt2;
      if (view instanceof NavigationBarItemView) {
        i1 = paramInt2;
        if (view != paramView)
          i1 = paramInt2 + measureChildHeight(view, paramInt1, paramInt3); 
      } 
      i++;
      k = j;
      paramInt2 = i1;
    } 
    return paramInt2 + Math.max(0, k - 1) * this.itemSpacing;
  }
  
  private int measureShiftingChildHeights(int paramInt1, int paramInt2, int paramInt3) {
    int i;
    View view = getChildAt(getSelectedItemPosition());
    if (view != null) {
      i = measureChildHeight(view, paramInt1, makeSharedHeightSpec(paramInt1, paramInt2, paramInt3));
      int k = paramInt2 - i;
      int j = paramInt3 - 1;
      paramInt2 = i;
      paramInt3 = k;
      i = j;
    } else {
      boolean bool = false;
      i = paramInt3;
      paramInt3 = paramInt2;
      paramInt2 = bool;
    } 
    return paramInt2 + measureSharedChildHeights(paramInt1, paramInt3, i, view);
  }
  
  protected NavigationBarItemView createNavigationBarItemView(Context paramContext) {
    return new NavigationRailItemView(paramContext);
  }
  
  public int getItemMinimumHeight() {
    return this.itemMinimumHeight;
  }
  
  public int getItemSpacing() {
    return this.itemSpacing;
  }
  
  int getMenuGravity() {
    return this.layoutParams.gravity;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int k = getChildCount();
    paramInt4 = 0;
    paramInt2 = 0;
    int j = paramInt2;
    while (paramInt4 < k) {
      View view = getChildAt(paramInt4);
      int n = j;
      int m = paramInt2;
      if (view.getVisibility() != 8) {
        n = j + view.getMeasuredHeight();
        m = paramInt2 + 1;
      } 
      paramInt4++;
      j = n;
      paramInt2 = m;
    } 
    if (paramInt2 <= 1) {
      paramInt2 = 0;
    } else {
      paramInt2 = Math.max(0, Math.min((getMeasuredHeight() - j) / (paramInt2 - 1), this.itemSpacing));
    } 
    paramInt4 = 0;
    int i;
    for (i = 0; paramInt4 < k; i = m) {
      View view = getChildAt(paramInt4);
      int m = i;
      if (view.getVisibility() != 8) {
        m = view.getMeasuredHeight();
        view.layout(0, i, paramInt3 - paramInt1, m + i);
        m = i + m + paramInt2;
      } 
      paramInt4++;
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int j = View.MeasureSpec.getSize(paramInt2);
    int i = getCurrentVisibleContentItemCount();
    if (i > 1 && isShifting(getLabelVisibilityMode(), i)) {
      i = measureShiftingChildHeights(paramInt1, j, i);
    } else {
      i = measureSharedChildHeights(paramInt1, j, i, (View)null);
    } 
    setMeasuredDimension(View.MeasureSpec.getSize(paramInt1), View.resolveSizeAndState(i, paramInt2, 0));
  }
  
  public void setItemMinimumHeight(int paramInt) {
    if (this.itemMinimumHeight != paramInt) {
      this.itemMinimumHeight = paramInt;
      requestLayout();
    } 
  }
  
  public void setItemSpacing(int paramInt) {
    if (this.itemSpacing != paramInt) {
      this.itemSpacing = paramInt;
      requestLayout();
    } 
  }
  
  void setMenuGravity(int paramInt) {
    if (this.layoutParams.gravity != paramInt) {
      this.layoutParams.gravity = paramInt;
      setLayoutParams((ViewGroup.LayoutParams)this.layoutParams);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigationrail\NavigationRailMenuView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */