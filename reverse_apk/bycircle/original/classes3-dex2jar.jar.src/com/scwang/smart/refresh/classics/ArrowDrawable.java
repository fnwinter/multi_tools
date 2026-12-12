package com.scwang.smart.refresh.classics;

import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.Rect;
import com.scwang.smart.drawable.PaintDrawable;

public class ArrowDrawable extends PaintDrawable {
  private int mHeight = 0;
  
  private final Path mPath = new Path();
  
  private int mWidth = 0;
  
  public void draw(Canvas paramCanvas) {
    Rect rect = getBounds();
    int j = rect.width();
    int i = rect.height();
    if (this.mWidth != j || this.mHeight != i) {
      int k = j * 30 / 225;
      this.mPath.reset();
      float f6 = k;
      float f4 = f6 * 0.70710677F;
      float f9 = f6 / 0.70710677F;
      Path path = this.mPath;
      float f3 = j;
      float f5 = f3 / 2.0F;
      float f7 = i;
      path.moveTo(f5, f7);
      path = this.mPath;
      float f1 = f7 / 2.0F;
      path.lineTo(0.0F, f1);
      path = this.mPath;
      float f2 = f1 - f4;
      path.lineTo(f4, f2);
      path = this.mPath;
      float f8 = f6 / 2.0F;
      f6 = f5 - f8;
      f7 = f7 - f9 - f8;
      path.lineTo(f6, f7);
      this.mPath.lineTo(f6, 0.0F);
      path = this.mPath;
      f5 += f8;
      path.lineTo(f5, 0.0F);
      this.mPath.lineTo(f5, f7);
      this.mPath.lineTo(f3 - f4, f2);
      this.mPath.lineTo(f3, f1);
      this.mPath.close();
      this.mWidth = j;
      this.mHeight = i;
    } 
    paramCanvas.drawPath(this.mPath, this.mPaint);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\classics\ArrowDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */