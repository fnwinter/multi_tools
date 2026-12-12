package com.youth.banner.indicator;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;

public class CircleIndicator extends BaseIndicator {
  private int mNormalRadius = this.config.getNormalWidth() / 2;
  
  private int mSelectedRadius = this.config.getSelectedWidth() / 2;
  
  private int maxRadius;
  
  public CircleIndicator(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public CircleIndicator(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public CircleIndicator(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    int i = this.config.getIndicatorSize();
    if (i <= 1)
      return; 
    float f = 0.0F;
    for (byte b = 0; b < i; b++) {
      int j;
      int k;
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
      if (this.config.getCurrentPosition() == b) {
        k = this.mSelectedRadius;
      } else {
        k = this.mNormalRadius;
      } 
      float f1 = k;
      paramCanvas.drawCircle(f + f1, this.maxRadius, f1, this.mPaint);
      f += (j + this.config.getIndicatorSpace());
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    paramInt2 = this.config.getIndicatorSize();
    if (paramInt2 <= 1)
      return; 
    this.mNormalRadius = this.config.getNormalWidth() / 2;
    paramInt1 = this.config.getSelectedWidth() / 2;
    this.mSelectedRadius = paramInt1;
    this.maxRadius = Math.max(paramInt1, this.mNormalRadius);
    paramInt1 = paramInt2 - 1;
    setMeasuredDimension(this.config.getIndicatorSpace() * paramInt1 + this.config.getSelectedWidth() + this.config.getNormalWidth() * paramInt1, Math.max(this.config.getNormalWidth(), this.config.getSelectedWidth()));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\indicator\CircleIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */