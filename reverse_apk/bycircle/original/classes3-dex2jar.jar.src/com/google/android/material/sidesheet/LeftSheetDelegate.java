package com.google.android.material.sidesheet;

import android.view.View;
import android.view.ViewGroup;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

final class LeftSheetDelegate extends SheetDelegate {
  final SideSheetBehavior<? extends View> sheetBehavior;
  
  LeftSheetDelegate(SideSheetBehavior<? extends View> paramSideSheetBehavior) {
    this.sheetBehavior = paramSideSheetBehavior;
  }
  
  int calculateInnerMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams) {
    return paramMarginLayoutParams.leftMargin;
  }
  
  float calculateSlideOffset(int paramInt) {
    float f2 = getHiddenOffset();
    float f1 = getExpandedOffset();
    return (paramInt - f2) / (f1 - f2);
  }
  
  int getCoplanarSiblingAdjacentMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams) {
    return paramMarginLayoutParams.leftMargin;
  }
  
  int getExpandedOffset() {
    return Math.max(0, this.sheetBehavior.getParentInnerEdge() + this.sheetBehavior.getInnerMargin());
  }
  
  int getHiddenOffset() {
    return -this.sheetBehavior.getChildWidth() - this.sheetBehavior.getInnerMargin();
  }
  
  int getMaxViewPositionHorizontal() {
    return this.sheetBehavior.getInnerMargin();
  }
  
  int getMinViewPositionHorizontal() {
    return -this.sheetBehavior.getChildWidth();
  }
  
  <V extends View> int getOuterEdge(V paramV) {
    return paramV.getRight() + this.sheetBehavior.getInnerMargin();
  }
  
  public int getParentInnerEdge(CoordinatorLayout paramCoordinatorLayout) {
    return paramCoordinatorLayout.getLeft();
  }
  
  int getSheetEdge() {
    return 1;
  }
  
  boolean isExpandingOutwards(float paramFloat) {
    boolean bool;
    if (paramFloat > 0.0F) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isReleasedCloseToInnerEdge(View paramView) {
    boolean bool;
    if (paramView.getRight() < (getExpandedOffset() - getHiddenOffset()) / 2) {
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
    if (Math.abs(paramView.getLeft() + paramFloat * this.sheetBehavior.getHideFriction()) > this.sheetBehavior.getHideThreshold()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void updateCoplanarSiblingAdjacentMargin(ViewGroup.MarginLayoutParams paramMarginLayoutParams, int paramInt) {
    paramMarginLayoutParams.leftMargin = paramInt;
  }
  
  void updateCoplanarSiblingLayoutParams(ViewGroup.MarginLayoutParams paramMarginLayoutParams, int paramInt1, int paramInt2) {
    if (paramInt1 <= this.sheetBehavior.getParentWidth())
      paramMarginLayoutParams.leftMargin = paramInt2; 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\LeftSheetDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */