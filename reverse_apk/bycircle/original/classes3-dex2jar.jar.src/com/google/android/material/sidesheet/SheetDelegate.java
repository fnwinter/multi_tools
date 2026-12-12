package com.google.android.material.sidesheet;

import android.view.View;
import android.view.ViewGroup;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

abstract class SheetDelegate {
  abstract int calculateInnerMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams);
  
  abstract float calculateSlideOffset(int paramInt);
  
  abstract int getCoplanarSiblingAdjacentMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams);
  
  abstract int getExpandedOffset();
  
  abstract int getHiddenOffset();
  
  abstract int getMaxViewPositionHorizontal();
  
  abstract int getMinViewPositionHorizontal();
  
  abstract <V extends View> int getOuterEdge(V paramV);
  
  abstract int getParentInnerEdge(CoordinatorLayout paramCoordinatorLayout);
  
  abstract int getSheetEdge();
  
  abstract boolean isExpandingOutwards(float paramFloat);
  
  abstract boolean isReleasedCloseToInnerEdge(View paramView);
  
  abstract boolean isSwipeSignificant(float paramFloat1, float paramFloat2);
  
  abstract boolean shouldHide(View paramView, float paramFloat);
  
  abstract void updateCoplanarSiblingAdjacentMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams, int paramInt);
  
  abstract void updateCoplanarSiblingLayoutParams(ViewGroup.MarginLayoutParams paramMarginLayoutParams, int paramInt1, int paramInt2);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\SheetDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */