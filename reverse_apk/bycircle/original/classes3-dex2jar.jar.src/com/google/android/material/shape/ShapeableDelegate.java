package com.google.android.material.shape;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.os.Build;
import android.view.View;
import com.google.android.material.canvas.CanvasCompat;

public abstract class ShapeableDelegate {
  boolean forceCompatClippingEnabled = false;
  
  RectF maskBounds = new RectF();
  
  boolean offsetZeroCornerEdgeBoundsEnabled = false;
  
  ShapeAppearanceModel shapeAppearanceModel;
  
  final Path shapePath = new Path();
  
  public static ShapeableDelegate create(View paramView) {
    return (ShapeableDelegate)((Build.VERSION.SDK_INT >= 33) ? new ShapeableDelegateV33(paramView) : new ShapeableDelegateV22(paramView));
  }
  
  private boolean isMaskBoundsValid() {
    boolean bool;
    if (this.maskBounds.left <= this.maskBounds.right && this.maskBounds.top <= this.maskBounds.bottom) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void updateShapePath() {
    if (isMaskBoundsValid() && this.shapeAppearanceModel != null)
      ShapeAppearancePathProvider.getInstance().calculatePath(this.shapeAppearanceModel, 1.0F, this.maskBounds, this.shapePath); 
  }
  
  abstract void invalidateClippingMethod(View paramView);
  
  public boolean isForceCompatClippingEnabled() {
    return this.forceCompatClippingEnabled;
  }
  
  public void maybeClip(Canvas paramCanvas, CanvasCompat.CanvasOperation paramCanvasOperation) {
    if (shouldUseCompatClipping() && !this.shapePath.isEmpty()) {
      paramCanvas.save();
      paramCanvas.clipPath(this.shapePath);
      paramCanvasOperation.run(paramCanvas);
      paramCanvas.restore();
    } else {
      paramCanvasOperation.run(paramCanvas);
    } 
  }
  
  public void onMaskChanged(View paramView, RectF paramRectF) {
    this.maskBounds = paramRectF;
    updateShapePath();
    invalidateClippingMethod(paramView);
  }
  
  public void onShapeAppearanceChanged(View paramView, ShapeAppearanceModel paramShapeAppearanceModel) {
    this.shapeAppearanceModel = paramShapeAppearanceModel;
    updateShapePath();
    invalidateClippingMethod(paramView);
  }
  
  public void setForceCompatClippingEnabled(View paramView, boolean paramBoolean) {
    if (paramBoolean != this.forceCompatClippingEnabled) {
      this.forceCompatClippingEnabled = paramBoolean;
      invalidateClippingMethod(paramView);
    } 
  }
  
  public void setOffsetZeroCornerEdgeBoundsEnabled(View paramView, boolean paramBoolean) {
    this.offsetZeroCornerEdgeBoundsEnabled = paramBoolean;
    invalidateClippingMethod(paramView);
  }
  
  abstract boolean shouldUseCompatClipping();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\ShapeableDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */