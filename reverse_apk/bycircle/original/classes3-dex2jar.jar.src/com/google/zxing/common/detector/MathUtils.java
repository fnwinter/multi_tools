package com.google.zxing.common.detector;

public final class MathUtils {
  public static float distance(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    double d2 = (paramFloat1 - paramFloat3);
    double d1 = (paramFloat2 - paramFloat4);
    return (float)Math.sqrt(d2 * d2 + d1 * d1);
  }
  
  public static float distance(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    double d1 = (paramInt1 - paramInt3);
    double d2 = (paramInt2 - paramInt4);
    return (float)Math.sqrt(d1 * d1 + d2 * d2);
  }
  
  public static int round(float paramFloat) {
    float f;
    if (paramFloat < 0.0F) {
      f = -0.5F;
    } else {
      f = 0.5F;
    } 
    return (int)(paramFloat + f);
  }
  
  public static int sum(int[] paramArrayOfint) {
    int j = paramArrayOfint.length;
    byte b = 0;
    int i = 0;
    while (b < j) {
      i += paramArrayOfint[b];
      b++;
    } 
    return i;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\detector\MathUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */