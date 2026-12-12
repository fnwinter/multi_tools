package com.google.android.material.internal;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.widget.FrameLayout;

public class ClippableRoundedCornerLayout extends FrameLayout {
  private float[] cornerRadii = new float[] { 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F };
  
  private Path path;
  
  public ClippableRoundedCornerLayout(Context paramContext) {
    super(paramContext);
  }
  
  public ClippableRoundedCornerLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public ClippableRoundedCornerLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    if (this.path == null) {
      super.dispatchDraw(paramCanvas);
      return;
    } 
    int i = paramCanvas.save();
    paramCanvas.clipPath(this.path);
    super.dispatchDraw(paramCanvas);
    paramCanvas.restoreToCount(i);
  }
  
  public float[] getCornerRadii() {
    return this.cornerRadii;
  }
  
  public void resetClipBoundsAndCornerRadii() {
    this.path = null;
    this.cornerRadii = new float[] { 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F, 0.0F };
    invalidate();
  }
  
  public void updateClipBoundsAndCornerRadii(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4, float[] paramArrayOffloat) {
    updateClipBoundsAndCornerRadii(new RectF(paramFloat1, paramFloat2, paramFloat3, paramFloat4), paramArrayOffloat);
  }
  
  public void updateClipBoundsAndCornerRadii(Rect paramRect, float[] paramArrayOffloat) {
    updateClipBoundsAndCornerRadii(paramRect.left, paramRect.top, paramRect.right, paramRect.bottom, paramArrayOffloat);
  }
  
  public void updateClipBoundsAndCornerRadii(RectF paramRectF, float[] paramArrayOffloat) {
    if (this.path == null)
      this.path = new Path(); 
    this.cornerRadii = paramArrayOffloat;
    this.path.reset();
    this.path.addRoundRect(paramRectF, paramArrayOffloat, Path.Direction.CW);
    this.path.close();
    invalidate();
  }
  
  public void updateCornerRadii(float[] paramArrayOffloat) {
    updateClipBoundsAndCornerRadii(getLeft(), getTop(), getRight(), getBottom(), paramArrayOffloat);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\ClippableRoundedCornerLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */