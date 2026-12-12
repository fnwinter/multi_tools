package com.google.android.material.shape;

import android.graphics.RectF;
import androidx.core.math.MathUtils;
import java.util.Arrays;

public final class ClampedCornerSize implements CornerSize {
  private final float target;
  
  public ClampedCornerSize(float paramFloat) {
    this.target = paramFloat;
  }
  
  public static ClampedCornerSize createFromCornerSize(AbsoluteCornerSize paramAbsoluteCornerSize) {
    return new ClampedCornerSize(paramAbsoluteCornerSize.getCornerSize());
  }
  
  private static float getMaxCornerSize(RectF paramRectF) {
    return Math.min(paramRectF.width() / 2.0F, paramRectF.height() / 2.0F);
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = true;
    if (this == paramObject)
      return true; 
    if (!(paramObject instanceof ClampedCornerSize))
      return false; 
    paramObject = paramObject;
    if (this.target != ((ClampedCornerSize)paramObject).target)
      bool = false; 
    return bool;
  }
  
  public float getCornerSize(RectF paramRectF) {
    return MathUtils.clamp(this.target, 0.0F, getMaxCornerSize(paramRectF));
  }
  
  public int hashCode() {
    return Arrays.hashCode(new Object[] { Float.valueOf(this.target) });
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\ClampedCornerSize.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */