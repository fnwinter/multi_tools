package com.scwang.smart.drawable;

import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;

public abstract class PaintDrawable extends Drawable {
  protected Paint mPaint;
  
  protected PaintDrawable() {
    Paint paint = new Paint();
    this.mPaint = paint;
    paint.setStyle(Paint.Style.FILL);
    this.mPaint.setAntiAlias(true);
    this.mPaint.setColor(-5592406);
  }
  
  public int getOpacity() {
    return -3;
  }
  
  public void setAlpha(int paramInt) {
    this.mPaint.setAlpha(paramInt);
  }
  
  public void setColor(int paramInt) {
    this.mPaint.setColor(paramInt);
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {
    this.mPaint.setColorFilter(paramColorFilter);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\drawable\PaintDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */