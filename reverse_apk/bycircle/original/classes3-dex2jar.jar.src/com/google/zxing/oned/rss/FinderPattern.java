package com.google.zxing.oned.rss;

import com.google.zxing.ResultPoint;

public final class FinderPattern {
  private final ResultPoint[] resultPoints;
  
  private final int[] startEnd;
  
  private final int value;
  
  public FinderPattern(int paramInt1, int[] paramArrayOfint, int paramInt2, int paramInt3, int paramInt4) {
    this.value = paramInt1;
    this.startEnd = paramArrayOfint;
    float f2 = paramInt2;
    float f1 = paramInt4;
    this.resultPoints = new ResultPoint[] { new ResultPoint(f2, f1), new ResultPoint(paramInt3, f1) };
  }
  
  public boolean equals(Object paramObject) {
    boolean bool1 = paramObject instanceof FinderPattern;
    boolean bool = false;
    if (!bool1)
      return false; 
    paramObject = paramObject;
    if (this.value == ((FinderPattern)paramObject).value)
      bool = true; 
    return bool;
  }
  
  public ResultPoint[] getResultPoints() {
    return this.resultPoints;
  }
  
  public int[] getStartEnd() {
    return this.startEnd;
  }
  
  public int getValue() {
    return this.value;
  }
  
  public int hashCode() {
    return this.value;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\FinderPattern.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */