package com.yalantis.ucrop.util;

public final class CubicEasing {
  public static float easeIn(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    paramFloat1 /= paramFloat4;
    return paramFloat3 * paramFloat1 * paramFloat1 * paramFloat1 + paramFloat2;
  }
  
  public static float easeInOut(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    paramFloat4 = paramFloat1 / paramFloat4 / 2.0F;
    paramFloat1 = paramFloat3 / 2.0F;
    if (paramFloat4 < 1.0F) {
      paramFloat1 = paramFloat1 * paramFloat4 * paramFloat4 * paramFloat4;
    } else {
      paramFloat3 = paramFloat4 - 2.0F;
      paramFloat1 *= paramFloat3 * paramFloat3 * paramFloat3 + 2.0F;
    } 
    return paramFloat1 + paramFloat2;
  }
  
  public static float easeOut(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    paramFloat1 = paramFloat1 / paramFloat4 - 1.0F;
    return paramFloat3 * (paramFloat1 * paramFloat1 * paramFloat1 + 1.0F) + paramFloat2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucro\\util\CubicEasing.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */