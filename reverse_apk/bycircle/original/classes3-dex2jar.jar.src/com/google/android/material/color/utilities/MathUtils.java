package com.google.android.material.color.utilities;

public class MathUtils {
  public static double clampDouble(double paramDouble1, double paramDouble2, double paramDouble3) {
    return (paramDouble3 < paramDouble1) ? paramDouble1 : ((paramDouble3 > paramDouble2) ? paramDouble2 : paramDouble3);
  }
  
  public static int clampInt(int paramInt1, int paramInt2, int paramInt3) {
    return (paramInt3 < paramInt1) ? paramInt1 : ((paramInt3 > paramInt2) ? paramInt2 : paramInt3);
  }
  
  public static double differenceDegrees(double paramDouble1, double paramDouble2) {
    return 180.0D - Math.abs(Math.abs(paramDouble1 - paramDouble2) - 180.0D);
  }
  
  public static double lerp(double paramDouble1, double paramDouble2, double paramDouble3) {
    return (1.0D - paramDouble3) * paramDouble1 + paramDouble3 * paramDouble2;
  }
  
  public static double[] matrixMultiply(double[] paramArrayOfdouble, double[][] paramArrayOfdouble1) {
    double d6 = paramArrayOfdouble[0];
    double[] arrayOfDouble = paramArrayOfdouble1[0];
    double d9 = arrayOfDouble[0];
    double d2 = paramArrayOfdouble[1];
    double d1 = arrayOfDouble[1];
    double d5 = paramArrayOfdouble[2];
    double d4 = arrayOfDouble[2];
    paramArrayOfdouble = paramArrayOfdouble1[1];
    double d3 = paramArrayOfdouble[0];
    double d7 = paramArrayOfdouble[1];
    double d8 = paramArrayOfdouble[2];
    paramArrayOfdouble = paramArrayOfdouble1[2];
    return new double[] { d9 * d6 + d1 * d2 + d4 * d5, d3 * d6 + d7 * d2 + d8 * d5, d6 * paramArrayOfdouble[0] + d2 * paramArrayOfdouble[1] + d5 * paramArrayOfdouble[2] };
  }
  
  public static double rotationDirection(double paramDouble1, double paramDouble2) {
    if (sanitizeDegreesDouble(paramDouble2 - paramDouble1) <= 180.0D) {
      paramDouble1 = 1.0D;
    } else {
      paramDouble1 = -1.0D;
    } 
    return paramDouble1;
  }
  
  public static double sanitizeDegreesDouble(double paramDouble) {
    double d = paramDouble % 360.0D;
    paramDouble = d;
    if (d < 0.0D)
      paramDouble = d + 360.0D; 
    return paramDouble;
  }
  
  public static int sanitizeDegreesInt(int paramInt) {
    int i = paramInt % 360;
    paramInt = i;
    if (i < 0)
      paramInt = i + 360; 
    return paramInt;
  }
  
  public static int signum(double paramDouble) {
    return (paramDouble < 0.0D) ? -1 : ((paramDouble == 0.0D) ? 0 : 1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\MathUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */