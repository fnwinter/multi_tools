package com.google.android.material.sidesheet;

import android.view.View;
import android.view.ViewGroup;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

final class RightSheetDelegate extends SheetDelegate {
  final SideSheetBehavior<? extends View> sheetBehavior;
  
  RightSheetDelegate(SideSheetBehavior<? extends View> paramSideSheetBehavior) {
    this.sheetBehavior = paramSideSheetBehavior;
  }
  
  int calculateInnerMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams) {
    return paramMarginLayoutParams.rightMargin;
  }
  
  float calculateSlideOffset(int paramInt) {
    float f1 = getHiddenOffset();
    float f2 = getExpandedOffset();
    return (f1 - paramInt) / (f1 - f2);
  }
  
  int getCoplanarSiblingAdjacentMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams) {
    return paramMarginLayoutParams.rightMargin;
  }
  
  int getExpandedOffset() {
    return Math.max(0, getHiddenOffset() - this.sheetBehavior.getChildWidth() - this.sheetBehavior.getInnerMargin());
  }
  
  int getHiddenOffset() {
    return this.sheetBehavior.getParentWidth();
  }
  
  int getMaxViewPositionHorizontal() {
    return this.sheetBehavior.getParentWidth();
  }
  
  int getMinViewPositionHorizontal() {
    return getExpandedOffset();
  }
  
  <V extends View> int getOuterEdge(V paramV) {
    return paramV.getLeft() - this.sheetBehavior.getInnerMargin();
  }
  
  public int getParentInnerEdge(CoordinatorLayout paramCoordinatorLayout) {
    return paramCoordinatorLayout.getRight();
  }
  
  int getSheetEdge() {
    return 0;
  }
  
  boolean isExpandingOutwards(float paramFloat) {
    boolean bool;
    if (paramFloat < 0.0F) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isReleasedCloseToInnerEdge(View paramView) {
    boolean bool;
    if (paramView.getLeft() > (getHiddenOffset() + getExpandedOffset()) / 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isSwipeSignificant(float paramFloat1, float paramFloat2) {
    boolean bool;
    if (SheetUtils.isSwipeMostlyHorizontal(paramFloat1, paramFloat2) && Math.abs(paramFloat1) > this.sheetBehavior.getSignificantVelocityThreshold()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean shouldHide(View paramView, float paramFloat) {
    boolean bool;
    if (Math.abs(paramView.getRight() + paramFloat * this.sheetBehavior.getHideFriction()) > this.sheetBehavior.getHideThreshold()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void updateCoplanarSiblingAdjacentMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams, int paramInt) {
    paramMarginLayoutParams.rightMargin = paramInt;
  }
  
  void updateCoplanarSiblingLayoutParams(ViewGroup.MarginLayoutParams paramMarginLayoutParams, int paramInt1, int paramInt2) {
    paramInt2 = this.sheetBehavior.getParentWidth();
    if (paramInt1 <= paramInt2)
      paramMarginLayoutParams.rightMargin = paramInt2 - paramInt1; 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\RightSheetDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */