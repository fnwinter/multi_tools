package com.google.android.material.shape;

import android.graphics.RectF;
import java.util.Arrays;

public final class RelativeCornerSize implements CornerSize {
  private final float percent;
  
  public RelativeCornerSize(float paramFloat) {
    this.percent = paramFloat;
  }
  
  public static RelativeCornerSize createFromCornerSize(RectF paramRectF, CornerSize paramCornerSize) {
    RelativeCornerSize relativeCornerSize;
    if (paramCornerSize instanceof RelativeCornerSize) {
      relativeCornerSize = (RelativeCornerSize)paramCornerSize;
    } else {
      relativeCornerSize = new RelativeCornerSize(paramCornerSize.getCornerSize((RectF)relativeCornerSize) / getMaxCornerSize((RectF)relativeCornerSize));
    } 
    return relativeCornerSize;
  }
  
  private static float getMaxCornerSize(RectF paramRectF) {
    return Math.min(paramRectF.width(), paramRectF.height());
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = true;
    if (this == paramObject)
      return true; 
    if (!(paramObject instanceof RelativeCornerSize))
      return false; 
    paramObject = paramObject;
    if (this.percent != ((RelativeCornerSize)paramObject).percent)
      bool = false; 
    return bool;
  }
  
  public float getCornerSize(RectF paramRectF) {
    return this.percent * getMaxCornerSize(paramRectF);
  }
  
  public float getRelativePercent() {
    return this.percent;
  }
  
  public int hashCode() {
    return Arrays.hashCode(new Object[] { Float.valueOf(this.percent) });
  }
  
  public String toString() {
    return (int)(getRelativePercent() * 100.0F) + "%";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\RelativeCornerSize.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */