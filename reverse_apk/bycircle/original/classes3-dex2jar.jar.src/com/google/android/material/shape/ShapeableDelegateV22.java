package com.google.android.material.shape;

import android.graphics.Outline;
import android.view.View;
import android.view.ViewOutlineProvider;

class ShapeableDelegateV22 extends ShapeableDelegate {
  private boolean canUseViewOutline = false;
  
  private float cornerRadius = 0.0F;
  
  ShapeableDelegateV22(View paramView) {
    initMaskOutlineProvider(paramView);
  }
  
  private float getDefaultCornerRadius() {
    return (this.shapeAppearanceModel == null || this.maskBounds == null) ? 0.0F : this.shapeAppearanceModel.topRightCornerSize.getCornerSize(this.maskBounds);
  }
  
  private void initMaskOutlineProvider(View paramView) {
    paramView.setOutlineProvider(new ViewOutlineProvider() {
          final ShapeableDelegateV22 this$0;
          
          public void getOutline(View param1View, Outline param1Outline) {
            if (ShapeableDelegateV22.this.shapeAppearanceModel != null && !ShapeableDelegateV22.this.maskBounds.isEmpty())
              param1Outline.setRoundRect((int)ShapeableDelegateV22.this.maskBounds.left, (int)ShapeableDelegateV22.this.maskBounds.top, (int)ShapeableDelegateV22.this.maskBounds.right, (int)ShapeableDelegateV22.this.maskBounds.bottom, ShapeableDelegateV22.this.cornerRadius); 
          }
        });
  }
  
  private boolean isShapeRoundRect() {
    return (this.maskBounds.isEmpty() || this.shapeAppearanceModel == null) ? false : this.shapeAppearanceModel.isRoundRect(this.maskBounds);
  }
  
  private boolean offsetZeroCornerEdgeBoundsIfPossible() {
    if (this.maskBounds.isEmpty() || this.shapeAppearanceModel == null || !this.offsetZeroCornerEdgeBoundsEnabled || this.shapeAppearanceModel.isRoundRect(this.maskBounds) || !shapeUsesAllRoundedCornerTreatments(this.shapeAppearanceModel))
      return false; 
    float f1 = this.shapeAppearanceModel.getTopLeftCornerSize().getCornerSize(this.maskBounds);
    float f2 = this.shapeAppearanceModel.getTopRightCornerSize().getCornerSize(this.maskBounds);
    float f3 = this.shapeAppearanceModel.getBottomLeftCornerSize().getCornerSize(this.maskBounds);
    float f4 = this.shapeAppearanceModel.getBottomRightCornerSize().getCornerSize(this.maskBounds);
    int i = f1 cmp 0.0F;
    if (i == 0 && f3 == 0.0F && f2 == f4) {
      this.maskBounds.set(this.maskBounds.left - f2, this.maskBounds.top, this.maskBounds.right, this.maskBounds.bottom);
      this.cornerRadius = f2;
    } else if (i == 0 && f2 == 0.0F && f3 == f4) {
      this.maskBounds.set(this.maskBounds.left, this.maskBounds.top - f3, this.maskBounds.right, this.maskBounds.bottom);
      this.cornerRadius = f3;
    } else if (f2 == 0.0F && f4 == 0.0F && f1 == f3) {
      this.maskBounds.set(this.maskBounds.left, this.maskBounds.top, this.maskBounds.right + f1, this.maskBounds.bottom);
      this.cornerRadius = f1;
    } else {
      if (f3 == 0.0F && f4 == 0.0F && f1 == f2) {
        this.maskBounds.set(this.maskBounds.left, this.maskBounds.top, this.maskBounds.right, this.maskBounds.bottom + f1);
        this.cornerRadius = f1;
        return true;
      } 
      return false;
    } 
    return true;
  }
  
  private static boolean shapeUsesAllRoundedCornerTreatments(ShapeAppearanceModel paramShapeAppearanceModel) {
    boolean bool;
    if (paramShapeAppearanceModel.getTopLeftCorner() instanceof RoundedCornerTreatment && paramShapeAppearanceModel.getTopRightCorner() instanceof RoundedCornerTreatment && paramShapeAppearanceModel.getBottomLeftCorner() instanceof RoundedCornerTreatment && paramShapeAppearanceModel.getBottomRightCorner() instanceof RoundedCornerTreatment) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  float getCornerRadius() {
    return this.cornerRadius;
  }
  
  void invalidateClippingMethod(View paramView) {
    boolean bool;
    this.cornerRadius = getDefaultCornerRadius();
    if (isShapeRoundRect() || offsetZeroCornerEdgeBoundsIfPossible()) {
      bool = true;
    } else {
      bool = false;
    } 
    this.canUseViewOutline = bool;
    paramView.setClipToOutline(shouldUseCompatClipping() ^ true);
    if (shouldUseCompatClipping()) {
      paramView.invalidate();
    } else {
      paramView.invalidateOutline();
    } 
  }
  
  boolean shouldUseCompatClipping() {
    return (!this.canUseViewOutline || this.forceCompatClippingEnabled);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\ShapeableDelegateV22.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */