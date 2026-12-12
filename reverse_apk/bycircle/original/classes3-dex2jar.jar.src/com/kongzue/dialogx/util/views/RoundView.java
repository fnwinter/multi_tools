package com.kongzue.dialogx.util.views;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.widget.RelativeLayout;

public class RoundView extends RelativeLayout {
  private Path mBoundPath = null;
  
  private float mRadius = 0.0F;
  
  public RoundView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public RoundView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public RoundView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    setWillNotDraw(false);
    this.mRadius = 50.0F;
  }
  
  private Path caculateRoundRectPath(Rect paramRect) {
    Path path = new Path();
    float f = getRadius();
    path.addRoundRect(new RectF(paramRect.left + 0.0F, paramRect.top + 0.0F, paramRect.right - 0.0F, paramRect.bottom - 0.0F), f, f, Path.Direction.CW);
    return path;
  }
  
  public void draw(Canvas paramCanvas) {
    Rect rect = new Rect();
    getLocalVisibleRect(rect);
    Path path = caculateRoundRectPath(rect);
    this.mBoundPath = path;
    paramCanvas.clipPath(path);
    super.draw(paramCanvas);
  }
  
  public float getRadius() {
    return this.mRadius;
  }
  
  public void setRadius(float paramFloat) {
    if (this.mRadius == paramFloat)
      return; 
    this.mRadius = paramFloat;
    postInvalidate();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\RoundView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */