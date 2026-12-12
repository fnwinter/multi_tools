package com.yalantis.ucrop.util;

import android.graphics.RectF;

public class RectUtils {
  public static float[] getCenterFromRect(RectF paramRectF) {
    return new float[] { paramRectF.centerX(), paramRectF.centerY() };
  }
  
  public static float[] getCornersFromRect(RectF paramRectF) {
    return new float[] { paramRectF.left, paramRectF.top, paramRectF.right, paramRectF.top, paramRectF.right, paramRectF.bottom, paramRectF.left, paramRectF.bottom };
  }
  
  public static float[] getRectSidesFromCorners(float[] paramArrayOffloat) {
    return new float[] { (float)Math.sqrt(Math.pow((paramArrayOffloat[0] - paramArrayOffloat[2]), 2.0D) + Math.pow((paramArrayOffloat[1] - paramArrayOffloat[3]), 2.0D)), (float)Math.sqrt(Math.pow((paramArrayOffloat[2] - paramArrayOffloat[4]), 2.0D) + Math.pow((paramArrayOffloat[3] - paramArrayOffloat[5]), 2.0D)) };
  }
  
  public static RectF trapToRect(float[] paramArrayOffloat) {
    RectF rectF = new RectF(Float.POSITIVE_INFINITY, Float.POSITIVE_INFINITY, Float.NEGATIVE_INFINITY, Float.NEGATIVE_INFINITY);
    for (byte b = 1; b < paramArrayOffloat.length; b += 2) {
      float f3;
      float f2 = Math.round(paramArrayOffloat[b - 1] * 10.0F) / 10.0F;
      float f1 = Math.round(paramArrayOffloat[b] * 10.0F) / 10.0F;
      if (f2 < rectF.left) {
        f3 = f2;
      } else {
        f3 = rectF.left;
      } 
      rectF.left = f3;
      if (f1 < rectF.top) {
        f3 = f1;
      } else {
        f3 = rectF.top;
      } 
      rectF.top = f3;
      if (f2 <= rectF.right)
        f2 = rectF.right; 
      rectF.right = f2;
      if (f1 <= rectF.bottom)
        f1 = rectF.bottom; 
      rectF.bottom = f1;
    } 
    rectF.sort();
    return rectF;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\RectUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */