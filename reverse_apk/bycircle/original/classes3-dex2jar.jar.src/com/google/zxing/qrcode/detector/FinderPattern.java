package com.google.zxing.qrcode.detector;

import com.google.zxing.ResultPoint;

public final class FinderPattern extends ResultPoint {
  private final int count;
  
  private final float estimatedModuleSize;
  
  FinderPattern(float paramFloat1, float paramFloat2, float paramFloat3) {
    this(paramFloat1, paramFloat2, paramFloat3, 1);
  }
  
  private FinderPattern(float paramFloat1, float paramFloat2, float paramFloat3, int paramInt) {
    super(paramFloat1, paramFloat2);
    this.estimatedModuleSize = paramFloat3;
    this.count = paramInt;
  }
  
  boolean aboutEquals(float paramFloat1, float paramFloat2, float paramFloat3) {
    paramFloat2 = Math.abs(paramFloat2 - getY());
    boolean bool = false;
    null = bool;
    if (paramFloat2 <= paramFloat1) {
      null = bool;
      if (Math.abs(paramFloat3 - getX()) <= paramFloat1) {
        paramFloat1 = Math.abs(paramFloat1 - this.estimatedModuleSize);
        if (paramFloat1 > 1.0F) {
          null = bool;
          return (paramFloat1 <= this.estimatedModuleSize) ? true : null;
        } 
      } else {
        return null;
      } 
    } else {
      return null;
    } 
    return true;
  }
  
  FinderPattern combineEstimate(float paramFloat1, float paramFloat2, float paramFloat3) {
    int j = this.count;
    int i = j + 1;
    float f1 = j;
    float f2 = getX();
    float f3 = i;
    return new FinderPattern((f1 * f2 + paramFloat2) / f3, (this.count * getY() + paramFloat1) / f3, (this.count * this.estimatedModuleSize + paramFloat3) / f3, i);
  }
  
  public int getCount() {
    return this.count;
  }
  
  public float getEstimatedModuleSize() {
    return this.estimatedModuleSize;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\detector\FinderPattern.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */