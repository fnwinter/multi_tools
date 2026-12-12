package com.google.zxing;

import com.google.zxing.common.detector.MathUtils;

public class ResultPoint {
  private final float x;
  
  private final float y;
  
  public ResultPoint(float paramFloat1, float paramFloat2) {
    this.x = paramFloat1;
    this.y = paramFloat2;
  }
  
  private static float crossProductZ(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3) {
    float f1 = paramResultPoint2.x;
    float f2 = paramResultPoint2.y;
    return (paramResultPoint3.x - f1) * (paramResultPoint1.y - f2) - (paramResultPoint3.y - f2) * (paramResultPoint1.x - f1);
  }
  
  public static float distance(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2) {
    return MathUtils.distance(paramResultPoint1.x, paramResultPoint1.y, paramResultPoint2.x, paramResultPoint2.y);
  }
  
  public static void orderBestPatterns(ResultPoint[] paramArrayOfResultPoint) {
    ResultPoint resultPoint1;
    ResultPoint resultPoint2;
    ResultPoint resultPoint3;
    float f2 = distance(paramArrayOfResultPoint[0], paramArrayOfResultPoint[1]);
    float f3 = distance(paramArrayOfResultPoint[1], paramArrayOfResultPoint[2]);
    float f1 = distance(paramArrayOfResultPoint[0], paramArrayOfResultPoint[2]);
    if (f3 >= f2 && f3 >= f1) {
      resultPoint3 = paramArrayOfResultPoint[0];
      resultPoint1 = paramArrayOfResultPoint[1];
      resultPoint2 = paramArrayOfResultPoint[2];
    } else if (f1 >= f3 && f1 >= f2) {
      resultPoint3 = paramArrayOfResultPoint[1];
      resultPoint1 = paramArrayOfResultPoint[0];
      resultPoint2 = paramArrayOfResultPoint[2];
    } else {
      resultPoint3 = paramArrayOfResultPoint[2];
      resultPoint1 = paramArrayOfResultPoint[0];
      resultPoint2 = paramArrayOfResultPoint[1];
    } 
    ResultPoint resultPoint5 = resultPoint1;
    ResultPoint resultPoint4 = resultPoint2;
    if (crossProductZ(resultPoint1, resultPoint3, resultPoint2) < 0.0F) {
      resultPoint4 = resultPoint1;
      resultPoint5 = resultPoint2;
    } 
    paramArrayOfResultPoint[0] = resultPoint5;
    paramArrayOfResultPoint[1] = resultPoint3;
    paramArrayOfResultPoint[2] = resultPoint4;
  }
  
  public final boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof ResultPoint;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (bool) {
      paramObject = paramObject;
      bool1 = bool2;
      if (this.x == ((ResultPoint)paramObject).x) {
        bool1 = bool2;
        if (this.y == ((ResultPoint)paramObject).y)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  public final float getX() {
    return this.x;
  }
  
  public final float getY() {
    return this.y;
  }
  
  public final int hashCode() {
    return Float.floatToIntBits(this.x) * 31 + Float.floatToIntBits(this.y);
  }
  
  public final String toString() {
    return "(" + this.x + ',' + this.y + ')';
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\ResultPoint.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */