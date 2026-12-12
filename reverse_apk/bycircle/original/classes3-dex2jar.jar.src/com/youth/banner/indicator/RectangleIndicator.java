package com.youth.banner.indicator;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;

public class RectangleIndicator extends BaseIndicator {
  RectF rectF = new RectF();
  
  public RectangleIndicator(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public RectangleIndicator(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public RectangleIndicator(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    int i = this.config.getIndicatorSize();
    if (i <= 1)
      return; 
    byte b = 0;
    float f = 0.0F;
    while (b < i) {
      int j;
      Paint paint = this.mPaint;
      if (this.config.getCurrentPosition() == b) {
        j = this.config.getSelectedColor();
      } else {
        j = this.config.getNormalColor();
      } 
      paint.setColor(j);
      if (this.config.getCurrentPosition() == b) {
        j = this.config.getSelectedWidth();
      } else {
        j = this.config.getNormalWidth();
      } 
      this.rectF.set(f, 0.0F, j + f, this.config.getHeight());
      f += (j + this.config.getIndicatorSpace());
      paramCanvas.drawRoundRect(this.rectF, this.config.getRadius(), this.config.getRadius(), this.mPaint);
      b++;
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    paramInt2 = this.config.getIndicatorSize();
    if (paramInt2 <= 1)
      return; 
    paramInt1 = this.config.getIndicatorSpace();
    setMeasuredDimension(paramInt1 * --paramInt2 + this.config.getNormalWidth() * paramInt2 + this.config.getSelectedWidth(), this.config.getHeight());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\indicator\RectangleIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */