package com.youth.banner.indicator;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import com.youth.banner.R;

public class DrawableIndicator extends BaseIndicator {
  private Bitmap normalBitmap;
  
  private Bitmap selectedBitmap;
  
  public DrawableIndicator(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public DrawableIndicator(Context paramContext, int paramInt1, int paramInt2) {
    super(paramContext);
    this.normalBitmap = BitmapFactory.decodeResource(getResources(), paramInt1);
    this.selectedBitmap = BitmapFactory.decodeResource(getResources(), paramInt2);
  }
  
  public DrawableIndicator(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public DrawableIndicator(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DrawableIndicator);
    if (typedArray != null) {
      BitmapDrawable bitmapDrawable1 = (BitmapDrawable)typedArray.getDrawable(R.styleable.DrawableIndicator_normal_drawable);
      BitmapDrawable bitmapDrawable2 = (BitmapDrawable)typedArray.getDrawable(R.styleable.DrawableIndicator_selected_drawable);
      this.normalBitmap = bitmapDrawable1.getBitmap();
      this.selectedBitmap = bitmapDrawable2.getBitmap();
    } 
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    int i = this.config.getIndicatorSize();
    if (i > 1 && this.normalBitmap != null && this.selectedBitmap != null) {
      byte b = 0;
      float f = 0.0F;
      while (b < i) {
        Bitmap bitmap;
        if (this.config.getCurrentPosition() == b) {
          bitmap = this.selectedBitmap;
        } else {
          bitmap = this.normalBitmap;
        } 
        paramCanvas.drawBitmap(bitmap, f, 0.0F, this.mPaint);
        f += (this.normalBitmap.getWidth() + this.config.getIndicatorSpace());
        b++;
      } 
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, paramInt2);
    paramInt2 = this.config.getIndicatorSize();
    if (paramInt2 <= 1)
      return; 
    paramInt1 = this.selectedBitmap.getWidth();
    setMeasuredDimension(paramInt1 * --paramInt2 + this.selectedBitmap.getWidth() + this.config.getIndicatorSpace() * paramInt2, Math.max(this.normalBitmap.getHeight(), this.selectedBitmap.getHeight()));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\indicator\DrawableIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */