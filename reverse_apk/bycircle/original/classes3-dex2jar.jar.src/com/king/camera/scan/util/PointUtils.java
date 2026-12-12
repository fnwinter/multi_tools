package com.king.camera.scan.util;

import android.graphics.Point;
import com.king.logx.LogX;

public final class PointUtils {
  private PointUtils() {
    throw new AssertionError();
  }
  
  public static Point transform(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    return transform(paramInt1, paramInt2, paramInt3, paramInt4, paramInt5, paramInt6, false);
  }
  
  public static Point transform(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6, boolean paramBoolean) {
    LogX.d("transform: %d,%d | %d,%d", new Object[] { Integer.valueOf(paramInt3), Integer.valueOf(paramInt4), Integer.valueOf(paramInt5), Integer.valueOf(paramInt6) });
    float f4 = paramInt5;
    float f3 = paramInt3;
    float f5 = f4 * 1.0F / f3;
    float f1 = paramInt6;
    float f2 = paramInt4;
    float f6 = 1.0F * f1 / f2;
    Point point = new Point();
    if (paramBoolean) {
      f5 = Math.min(f5, f6);
      f3 = Math.abs(f3 * f5 - f4) / 2.0F;
      f1 = Math.abs(f2 * f5 - f1) / 2.0F;
      point.x = (int)(paramInt1 * f5 + f3);
      point.y = (int)(paramInt2 * f5 + f1);
    } else {
      f5 = Math.max(f5, f6);
      f3 = Math.abs(f3 * f5 - f4) / 2.0F;
      f1 = Math.abs(f2 * f5 - f1) / 2.0F;
      point.x = (int)(paramInt1 * f5 - f3);
      point.y = (int)(paramInt2 * f5 - f1);
    } 
    return point;
  }
  
  public static Point transform(Point paramPoint, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    return transform(paramPoint, paramInt1, paramInt2, paramInt3, paramInt4, false);
  }
  
  public static Point transform(Point paramPoint, int paramInt1, int paramInt2, int paramInt3, int paramInt4, boolean paramBoolean) {
    return transform(paramPoint.x, paramPoint.y, paramInt1, paramInt2, paramInt3, paramInt4, paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\king\camera\sca\\util\PointUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */