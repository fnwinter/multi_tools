package com.scwang.smart.drawable;

import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;

public class ProgressDrawable extends PaintDrawable implements Animatable, ValueAnimator.AnimatorUpdateListener {
  protected int mHeight = 0;
  
  protected Path mPath = new Path();
  
  protected int mProgressDegree = 0;
  
  protected ValueAnimator mValueAnimator;
  
  protected int mWidth = 0;
  
  public ProgressDrawable() {
    ValueAnimator valueAnimator = ValueAnimator.ofInt(new int[] { 30, 3600 });
    this.mValueAnimator = valueAnimator;
    valueAnimator.setDuration(10000L);
    this.mValueAnimator.setInterpolator(null);
    this.mValueAnimator.setRepeatCount(-1);
    this.mValueAnimator.setRepeatMode(1);
  }
  
  public void draw(Canvas paramCanvas) {
    Rect rect = getBounds();
    int j = rect.width();
    int i = rect.height();
    float f1 = j;
    float f4 = Math.max(1.0F, f1 / 22.0F);
    if (this.mWidth != j || this.mHeight != i) {
      this.mPath.reset();
      Path path = this.mPath;
      float f5 = f1 - f4;
      float f6 = i / 2.0F;
      path.addCircle(f5, f6, f4, Path.Direction.CW);
      path = this.mPath;
      float f7 = f1 - 5.0F * f4;
      path.addRect(f7, f6 - f4, f5, f6 + f4, Path.Direction.CW);
      this.mPath.addCircle(f7, f6, f4, Path.Direction.CW);
      this.mWidth = j;
      this.mHeight = i;
    } 
    paramCanvas.save();
    float f2 = this.mProgressDegree;
    f1 /= 2.0F;
    float f3 = i / 2.0F;
    paramCanvas.rotate(f2, f1, f3);
    for (i = 0; i < 12; i++) {
      this.mPaint.setAlpha((i + 5) * 17);
      paramCanvas.rotate(30.0F, f1, f3);
      paramCanvas.drawPath(this.mPath, this.mPaint);
    } 
    paramCanvas.restore();
  }
  
  public boolean isRunning() {
    return this.mValueAnimator.isRunning();
  }
  
  public void onAnimationUpdate(ValueAnimator paramValueAnimator) {
    this.mProgressDegree = ((Integer)paramValueAnimator.getAnimatedValue()).intValue() / 30 * 30;
    invalidateSelf();
  }
  
  public void start() {
    if (!this.mValueAnimator.isRunning()) {
      this.mValueAnimator.addUpdateListener(this);
      this.mValueAnimator.start();
    } 
  }
  
  public void stop() {
    if (this.mValueAnimator.isRunning()) {
      this.mValueAnimator.removeAllListeners();
      this.mValueAnimator.removeAllUpdateListeners();
      this.mValueAnimator.cancel();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\drawable\ProgressDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */