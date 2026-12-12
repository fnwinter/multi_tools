package com.google.android.material.textfield;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import com.google.android.material.shape.MaterialShapeDrawable;
import com.google.android.material.shape.ShapeAppearanceModel;

class CutoutDrawable extends MaterialShapeDrawable {
  CutoutDrawableState drawableState;
  
  private CutoutDrawable(CutoutDrawableState paramCutoutDrawableState) {
    super(paramCutoutDrawableState);
    this.drawableState = paramCutoutDrawableState;
  }
  
  static CutoutDrawable create(ShapeAppearanceModel paramShapeAppearanceModel) {
    if (paramShapeAppearanceModel == null)
      paramShapeAppearanceModel = new ShapeAppearanceModel(); 
    return create(new CutoutDrawableState(paramShapeAppearanceModel, new RectF()));
  }
  
  private static CutoutDrawable create(CutoutDrawableState paramCutoutDrawableState) {
    return new ImplApi18(paramCutoutDrawableState);
  }
  
  boolean hasCutout() {
    return this.drawableState.cutoutBounds.isEmpty() ^ true;
  }
  
  public Drawable mutate() {
    this.drawableState = new CutoutDrawableState(this.drawableState);
    return (Drawable)this;
  }
  
  void removeCutout() {
    setCutout(0.0F, 0.0F, 0.0F, 0.0F);
  }
  
  void setCutout(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    if (paramFloat1 != this.drawableState.cutoutBounds.left || paramFloat2 != this.drawableState.cutoutBounds.top || paramFloat3 != this.drawableState.cutoutBounds.right || paramFloat4 != this.drawableState.cutoutBounds.bottom) {
      this.drawableState.cutoutBounds.set(paramFloat1, paramFloat2, paramFloat3, paramFloat4);
      invalidateSelf();
    } 
  }
  
  void setCutout(RectF paramRectF) {
    setCutout(paramRectF.left, paramRectF.top, paramRectF.right, paramRectF.bottom);
  }
  
  private static final class CutoutDrawableState extends MaterialShapeDrawable.MaterialShapeDrawableState {
    private final RectF cutoutBounds;
    
    private CutoutDrawableState(ShapeAppearanceModel param1ShapeAppearanceModel, RectF param1RectF) {
      super(param1ShapeAppearanceModel, null);
      this.cutoutBounds = param1RectF;
    }
    
    private CutoutDrawableState(CutoutDrawableState param1CutoutDrawableState) {
      super(param1CutoutDrawableState);
      this.cutoutBounds = param1CutoutDrawableState.cutoutBounds;
    }
    
    public Drawable newDrawable() {
      CutoutDrawable cutoutDrawable = CutoutDrawable.create(this);
      cutoutDrawable.invalidateSelf();
      return (Drawable)cutoutDrawable;
    }
  }
  
  private static class ImplApi18 extends CutoutDrawable {
    ImplApi18(CutoutDrawable.CutoutDrawableState param1CutoutDrawableState) {
      super(param1CutoutDrawableState);
    }
    
    protected void drawStrokeShape(Canvas param1Canvas) {
      if (this.drawableState.cutoutBounds.isEmpty()) {
        super.drawStrokeShape(param1Canvas);
      } else {
        param1Canvas.save();
        param1Canvas.clipOutRect(this.drawableState.cutoutBounds);
        super.drawStrokeShape(param1Canvas);
        param1Canvas.restore();
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\CutoutDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */