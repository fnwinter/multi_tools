package com.youth.banner.indicator;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;

public class RoundLinesIndicator extends BaseIndicator {
  public RoundLinesIndicator(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public RoundLinesIndicator(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public RoundLinesIndicator(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    this.mPaint.setStyle(Paint.Style.FILL);
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    if (this.config.getIndicatorSize() <= 1)
      return; 
    this.mPaint.setColor(this.config.getNormalColor());
    paramCanvas.drawRoundRect(new RectF(0.0F, 0.0F, paramCanvas.getWidth(), this.config.getHeight()), this.config.getRadius(), this.config.getRadius(), this.mPaint);
    this.mPaint.setColor(this.config.getSelectedColor());
    int i = this.config.getCurrentPosition() * this.config.getSelectedWidth();
    paramCanvas.drawRoundRect(new RectF(i, 0.0F, (i + this.config.getSelectedWidth()), this.config.getHeight()), this.config.getRadius(), this.config.getRadius(), this.mPaint);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    paramInt1 = this.config.getIndicatorSize();
    if (paramInt1 <= 1)
      return; 
    setMeasuredDimension(this.config.getSelectedWidth() * paramInt1, this.config.getHeight());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\indicator\RoundLinesIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */