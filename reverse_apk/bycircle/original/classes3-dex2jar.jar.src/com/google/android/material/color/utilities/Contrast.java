package com.google.android.material.color.utilities;

public final class Contrast {
  private static final double CONTRAST_RATIO_EPSILON = 0.04D;
  
  private static final double LUMINANCE_GAMUT_MAP_TOLERANCE = 0.4D;
  
  public static final double RATIO_30 = 3.0D;
  
  public static final double RATIO_45 = 4.5D;
  
  public static final double RATIO_70 = 7.0D;
  
  public static final double RATIO_MAX = 21.0D;
  
  public static final double RATIO_MIN = 1.0D;
  
  public static double darker(double paramDouble1, double paramDouble2) {
    if (paramDouble1 >= 0.0D && paramDouble1 <= 100.0D) {
      double d = ColorUtils.yFromLstar(paramDouble1);
      paramDouble1 = (d + 5.0D) / paramDouble2 - 5.0D;
      if (paramDouble1 >= 0.0D && paramDouble1 <= 100.0D) {
        double d1 = ratioOfYs(d, paramDouble1);
        d = Math.abs(d1 - paramDouble2);
        if (d1 < paramDouble2 && d > 0.04D)
          return -1.0D; 
        paramDouble1 = ColorUtils.lstarFromY(paramDouble1) - 0.4D;
        if (paramDouble1 >= 0.0D && paramDouble1 <= 100.0D)
          return paramDouble1; 
      } 
    } 
    return -1.0D;
  }
  
  public static double darkerUnsafe(double paramDouble1, double paramDouble2) {
    return Math.max(0.0D, darker(paramDouble1, paramDouble2));
  }
  
  public static double lighter(double paramDouble1, double paramDouble2) {
    if (paramDouble1 >= 0.0D && paramDouble1 <= 100.0D) {
      double d = ColorUtils.yFromLstar(paramDouble1);
      paramDouble1 = (d + 5.0D) * paramDouble2 - 5.0D;
      if (paramDouble1 >= 0.0D && paramDouble1 <= 100.0D) {
        double d1 = ratioOfYs(paramDouble1, d);
        d = Math.abs(d1 - paramDouble2);
        if (d1 < paramDouble2 && d > 0.04D)
          return -1.0D; 
        paramDouble1 = ColorUtils.lstarFromY(paramDouble1) + 0.4D;
        if (paramDouble1 >= 0.0D && paramDouble1 <= 100.0D)
          return paramDouble1; 
      } 
    } 
    return -1.0D;
  }
  
  public static double lighterUnsafe(double paramDouble1, double paramDouble2) {
    paramDouble2 = lighter(paramDouble1, paramDouble2);
    paramDouble1 = paramDouble2;
    if (paramDouble2 < 0.0D)
      paramDouble1 = 100.0D; 
    return paramDouble1;
  }
  
  public static double ratioOfTones(double paramDouble1, double paramDouble2) {
    return ratioOfYs(ColorUtils.yFromLstar(paramDouble1), ColorUtils.yFromLstar(paramDouble2));
  }
  
  public static double ratioOfYs(double paramDouble1, double paramDouble2) {
    double d = Math.max(paramDouble1, paramDouble2);
    if (d != paramDouble2)
      paramDouble1 = paramDouble2; 
    return (d + 5.0D) / (paramDouble1 + 5.0D);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\Contrast.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */