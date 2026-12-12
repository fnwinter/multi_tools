package com.google.android.material.color.utilities;

public final class ViewingConditions {
  public static final ViewingConditions DEFAULT = defaultWithBackgroundLstar(50.0D);
  
  private final double aw;
  
  private final double c;
  
  private final double fl;
  
  private final double flRoot;
  
  private final double n;
  
  private final double nbb;
  
  private final double nc;
  
  private final double ncb;
  
  private final double[] rgbD;
  
  private final double z;
  
  private ViewingConditions(double paramDouble1, double paramDouble2, double paramDouble3, double paramDouble4, double paramDouble5, double paramDouble6, double[] paramArrayOfdouble, double paramDouble7, double paramDouble8, double paramDouble9) {
    this.n = paramDouble1;
    this.aw = paramDouble2;
    this.nbb = paramDouble3;
    this.ncb = paramDouble4;
    this.c = paramDouble5;
    this.nc = paramDouble6;
    this.rgbD = paramArrayOfdouble;
    this.fl = paramDouble7;
    this.flRoot = paramDouble8;
    this.z = paramDouble9;
  }
  
  public static ViewingConditions defaultWithBackgroundLstar(double paramDouble) {
    return make(ColorUtils.whitePointD65(), ColorUtils.yFromLstar(50.0D) * 63.66197723675813D / 100.0D, paramDouble, 2.0D, false);
  }
  
  public static ViewingConditions make(double[] paramArrayOfdouble, double paramDouble1, double paramDouble2, double paramDouble3, boolean paramBoolean) {
    double d5 = Math.max(0.1D, paramDouble2);
    double[][] arrayOfDouble = Cam16.XYZ_TO_CAM16RGB;
    paramDouble2 = paramArrayOfdouble[0];
    double[] arrayOfDouble2 = arrayOfDouble[0];
    double d3 = arrayOfDouble2[0];
    double d1 = paramArrayOfdouble[1];
    double d2 = arrayOfDouble2[1];
    double d4 = paramArrayOfdouble[2];
    d3 = d3 * paramDouble2 + d2 * d1 + arrayOfDouble2[2] * d4;
    arrayOfDouble2 = arrayOfDouble[1];
    d2 = arrayOfDouble2[0] * paramDouble2 + arrayOfDouble2[1] * d1 + arrayOfDouble2[2] * d4;
    double[] arrayOfDouble1 = arrayOfDouble[2];
    d4 = paramDouble2 * arrayOfDouble1[0] + d1 * arrayOfDouble1[1] + d4 * arrayOfDouble1[2];
    d1 = paramDouble3 / 10.0D + 0.8D;
    if (d1 >= 0.9D) {
      paramDouble2 = MathUtils.lerp(0.59D, 0.69D, (d1 - 0.9D) * 10.0D);
    } else {
      paramDouble2 = MathUtils.lerp(0.525D, 0.59D, (d1 - 0.8D) * 10.0D);
    } 
    if (paramBoolean) {
      paramDouble3 = 1.0D;
    } else {
      paramDouble3 = (1.0D - Math.exp((-paramDouble1 - 42.0D) / 92.0D) * 0.2777777777777778D) * d1;
    } 
    double d8 = MathUtils.clampDouble(0.0D, 1.0D, paramDouble3);
    double d7 = 100.0D / d3;
    double d6 = 100.0D / d2;
    paramDouble3 = 100.0D / d4;
    arrayOfDouble1 = new double[3];
    arrayOfDouble1[0] = d7 * d8 + 1.0D - d8;
    arrayOfDouble1[1] = d6 * d8 + 1.0D - d8;
    arrayOfDouble1[2] = paramDouble3 * d8 + 1.0D - d8;
    paramDouble3 = 5.0D * paramDouble1;
    d6 = 1.0D / (paramDouble3 + 1.0D);
    d6 = d6 * d6 * d6 * d6;
    d7 = 1.0D - d6;
    paramDouble1 = d6 * paramDouble1 + 0.1D * d7 * d7 * Math.cbrt(paramDouble3);
    paramDouble3 = ColorUtils.yFromLstar(d5) / paramArrayOfdouble[1];
    d6 = Math.sqrt(paramDouble3);
    d5 = 0.725D / Math.pow(paramDouble3, 0.2D);
    d3 = Math.pow(arrayOfDouble1[0] * paramDouble1 * d3 / 100.0D, 0.42D);
    d2 = Math.pow(arrayOfDouble1[1] * paramDouble1 * d2 / 100.0D, 0.42D);
    d4 = Math.pow(arrayOfDouble1[2] * paramDouble1 * d4 / 100.0D, 0.42D);
    paramArrayOfdouble = new double[3];
    paramArrayOfdouble[0] = d3;
    paramArrayOfdouble[1] = d2;
    paramArrayOfdouble[2] = d4;
    d2 = paramArrayOfdouble[0];
    d2 = d2 * 400.0D / (d2 + 27.13D);
    d3 = paramArrayOfdouble[1];
    d3 = d3 * 400.0D / (d3 + 27.13D);
    d4 = paramArrayOfdouble[2];
    d4 = 400.0D * d4 / (d4 + 27.13D);
    paramArrayOfdouble = new double[3];
    paramArrayOfdouble[0] = d2;
    paramArrayOfdouble[1] = d3;
    paramArrayOfdouble[2] = d4;
    return new ViewingConditions(paramDouble3, (paramArrayOfdouble[0] * 2.0D + paramArrayOfdouble[1] + paramArrayOfdouble[2] * 0.05D) * d5, d5, d5, paramDouble2, d1, arrayOfDouble1, paramDouble1, Math.pow(paramDouble1, 0.25D), d6 + 1.48D);
  }
  
  public double getAw() {
    return this.aw;
  }
  
  double getC() {
    return this.c;
  }
  
  double getFl() {
    return this.fl;
  }
  
  public double getFlRoot() {
    return this.flRoot;
  }
  
  public double getN() {
    return this.n;
  }
  
  public double getNbb() {
    return this.nbb;
  }
  
  double getNc() {
    return this.nc;
  }
  
  double getNcb() {
    return this.ncb;
  }
  
  public double[] getRgbD() {
    return this.rgbD;
  }
  
  double getZ() {
    return this.z;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\ViewingConditions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */