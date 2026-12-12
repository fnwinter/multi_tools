package com.google.android.material.color.utilities;

public final class Cam16 {
  static final double[][] CAM16RGB_TO_XYZ;
  
  static final double[][] XYZ_TO_CAM16RGB = new double[][] { { 0.401288D, 0.650173D, -0.051461D }, { -0.250268D, 1.204414D, 0.045854D }, { -0.002079D, 0.048952D, 0.953127D } };
  
  private final double astar;
  
  private final double bstar;
  
  private final double chroma;
  
  private final double hue;
  
  private final double j;
  
  private final double jstar;
  
  private final double m;
  
  private final double q;
  
  private final double s;
  
  private final double[] tempArray = new double[] { 0.0D, 0.0D, 0.0D };
  
  static {
    CAM16RGB_TO_XYZ = new double[][] { { 1.8620678D, -1.0112547D, 0.14918678D }, { 0.38752654D, 0.62144744D, -0.00897398D }, { -0.0158415D, -0.03412294D, 1.0499644D } };
  }
  
  private Cam16(double paramDouble1, double paramDouble2, double paramDouble3, double paramDouble4, double paramDouble5, double paramDouble6, double paramDouble7, double paramDouble8, double paramDouble9) {
    this.hue = paramDouble1;
    this.chroma = paramDouble2;
    this.j = paramDouble3;
    this.q = paramDouble4;
    this.m = paramDouble5;
    this.s = paramDouble6;
    this.jstar = paramDouble7;
    this.astar = paramDouble8;
    this.bstar = paramDouble9;
  }
  
  public static Cam16 fromInt(int paramInt) {
    return fromIntInViewingConditions(paramInt, ViewingConditions.DEFAULT);
  }
  
  static Cam16 fromIntInViewingConditions(int paramInt, ViewingConditions paramViewingConditions) {
    double d1 = ColorUtils.linearized((0xFF0000 & paramInt) >> 16);
    double d2 = ColorUtils.linearized((0xFF00 & paramInt) >> 8);
    double d3 = ColorUtils.linearized(paramInt & 0xFF);
    return fromXyzInViewingConditions(0.41233895D * d1 + 0.35762064D * d2 + 0.18051042D * d3, 0.2126D * d1 + 0.7152D * d2 + 0.0722D * d3, d1 * 0.01932141D + d2 * 0.11916382D + d3 * 0.95034478D, paramViewingConditions);
  }
  
  static Cam16 fromJch(double paramDouble1, double paramDouble2, double paramDouble3) {
    return fromJchInViewingConditions(paramDouble1, paramDouble2, paramDouble3, ViewingConditions.DEFAULT);
  }
  
  private static Cam16 fromJchInViewingConditions(double paramDouble1, double paramDouble2, double paramDouble3, ViewingConditions paramViewingConditions) {
    double d3 = 4.0D / paramViewingConditions.getC();
    double d6 = paramDouble1 / 100.0D;
    double d5 = Math.sqrt(d6);
    double d4 = paramViewingConditions.getAw();
    double d1 = paramViewingConditions.getFlRoot();
    double d2 = paramDouble2 * paramViewingConditions.getFlRoot();
    double d9 = Math.sqrt(paramDouble2 / Math.sqrt(d6) * paramViewingConditions.getC() / (paramViewingConditions.getAw() + 4.0D));
    double d7 = Math.toRadians(paramDouble3);
    d6 = 1.7000000000000002D * paramDouble1 / (0.007D * paramDouble1 + 1.0D);
    double d8 = 43.859649122807014D * Math.log1p(d2 * 0.0228D);
    return new Cam16(paramDouble3, paramDouble2, paramDouble1, d3 * d5 * (d4 + 4.0D) * d1, d2, d9 * 50.0D, d6, Math.cos(d7) * d8, Math.sin(d7) * d8);
  }
  
  public static Cam16 fromUcs(double paramDouble1, double paramDouble2, double paramDouble3) {
    return fromUcsInViewingConditions(paramDouble1, paramDouble2, paramDouble3, ViewingConditions.DEFAULT);
  }
  
  public static Cam16 fromUcsInViewingConditions(double paramDouble1, double paramDouble2, double paramDouble3, ViewingConditions paramViewingConditions) {
    double d = Math.expm1(Math.hypot(paramDouble2, paramDouble3) * 0.0228D) / 0.0228D / paramViewingConditions.getFlRoot();
    paramDouble3 = Math.atan2(paramDouble3, paramDouble2) * 57.29577951308232D;
    paramDouble2 = paramDouble3;
    if (paramDouble3 < 0.0D)
      paramDouble2 = paramDouble3 + 360.0D; 
    return fromJchInViewingConditions(paramDouble1 / (1.0D - (paramDouble1 - 100.0D) * 0.007D), d, paramDouble2, paramViewingConditions);
  }
  
  static Cam16 fromXyzInViewingConditions(double paramDouble1, double paramDouble2, double paramDouble3, ViewingConditions paramViewingConditions) {
    double[][] arrayOfDouble = XYZ_TO_CAM16RGB;
    double[] arrayOfDouble2 = arrayOfDouble[0];
    double d9 = arrayOfDouble2[0];
    double d8 = arrayOfDouble2[1];
    double d1 = arrayOfDouble2[2];
    arrayOfDouble2 = arrayOfDouble[1];
    double d5 = arrayOfDouble2[0];
    double d7 = arrayOfDouble2[1];
    double d6 = arrayOfDouble2[2];
    double[] arrayOfDouble1 = arrayOfDouble[2];
    double d4 = arrayOfDouble1[0];
    double d2 = arrayOfDouble1[1];
    double d3 = arrayOfDouble1[2];
    d1 = paramViewingConditions.getRgbD()[0] * (d9 * paramDouble1 + d8 * paramDouble2 + d1 * paramDouble3);
    d5 = paramViewingConditions.getRgbD()[1] * (d5 * paramDouble1 + d7 * paramDouble2 + d6 * paramDouble3);
    paramDouble3 = paramViewingConditions.getRgbD()[2] * (d4 * paramDouble1 + d2 * paramDouble2 + d3 * paramDouble3);
    paramDouble1 = Math.pow(paramViewingConditions.getFl() * Math.abs(d1) / 100.0D, 0.42D);
    d2 = Math.pow(paramViewingConditions.getFl() * Math.abs(d5) / 100.0D, 0.42D);
    paramDouble2 = Math.pow(paramViewingConditions.getFl() * Math.abs(paramDouble3) / 100.0D, 0.42D);
    paramDouble1 = Math.signum(d1) * 400.0D * paramDouble1 / (paramDouble1 + 27.13D);
    d3 = Math.signum(d5) * 400.0D * d2 / (d2 + 27.13D);
    paramDouble2 = Math.signum(paramDouble3) * 400.0D * paramDouble2 / (paramDouble2 + 27.13D);
    d1 = (paramDouble1 * 11.0D + -12.0D * d3 + paramDouble2) / 11.0D;
    d2 = (paramDouble1 + d3 - paramDouble2 * 2.0D) / 9.0D;
    paramDouble3 = d3 * 20.0D;
    d8 = (paramDouble1 * 20.0D + paramDouble3 + 21.0D * paramDouble2) / 20.0D;
    d3 = (paramDouble1 * 40.0D + paramDouble3 + paramDouble2) / 20.0D;
    paramDouble2 = Math.toDegrees(Math.atan2(d2, d1));
    if (paramDouble2 < 0.0D) {
      paramDouble1 = paramDouble2 + 360.0D;
    } else {
      paramDouble1 = paramDouble2;
      if (paramDouble2 >= 360.0D)
        paramDouble1 = paramDouble2 - 360.0D; 
    } 
    paramDouble3 = Math.toRadians(paramDouble1);
    d4 = Math.pow(d3 * paramViewingConditions.getNbb() / paramViewingConditions.getAw(), paramViewingConditions.getC() * paramViewingConditions.getZ()) * 100.0D;
    d5 = 4.0D / paramViewingConditions.getC();
    d9 = d4 / 100.0D;
    d7 = Math.sqrt(d9);
    d6 = paramViewingConditions.getAw();
    d3 = paramViewingConditions.getFlRoot();
    if (paramDouble1 < 20.14D) {
      paramDouble2 = paramDouble1 + 360.0D;
    } else {
      paramDouble2 = paramDouble1;
    } 
    paramDouble2 = (Math.cos(Math.toRadians(paramDouble2) + 2.0D) + 3.8D) * 0.25D * 3846.153846153846D * paramViewingConditions.getNc() * paramViewingConditions.getNcb() * Math.hypot(d1, d2) / (d8 + 0.305D);
    d2 = Math.pow(1.64D - Math.pow(0.29D, paramViewingConditions.getN()), 0.73D) * Math.pow(paramDouble2, 0.9D);
    d1 = Math.sqrt(d9) * d2;
    paramDouble2 = d1 * paramViewingConditions.getFlRoot();
    d2 = Math.sqrt(d2 * paramViewingConditions.getC() / (paramViewingConditions.getAw() + 4.0D));
    d9 = 1.7000000000000002D * d4 / (0.007D * d4 + 1.0D);
    d8 = Math.log1p(paramDouble2 * 0.0228D) * 43.859649122807014D;
    return new Cam16(paramDouble1, d1, d4, d5 * d7 * (d6 + 4.0D) * d3, paramDouble2, d2 * 50.0D, d9, d8 * Math.cos(paramDouble3), d8 * Math.sin(paramDouble3));
  }
  
  public double distance(Cam16 paramCam16) {
    double d1 = getJstar() - paramCam16.getJstar();
    double d3 = getAstar() - paramCam16.getAstar();
    double d2 = getBstar() - paramCam16.getBstar();
    return Math.pow(Math.sqrt(d1 * d1 + d3 * d3 + d2 * d2), 0.63D) * 1.41D;
  }
  
  public double getAstar() {
    return this.astar;
  }
  
  public double getBstar() {
    return this.bstar;
  }
  
  public double getChroma() {
    return this.chroma;
  }
  
  public double getHue() {
    return this.hue;
  }
  
  public double getJ() {
    return this.j;
  }
  
  public double getJstar() {
    return this.jstar;
  }
  
  public double getM() {
    return this.m;
  }
  
  public double getQ() {
    return this.q;
  }
  
  public double getS() {
    return this.s;
  }
  
  public int toInt() {
    return viewed(ViewingConditions.DEFAULT);
  }
  
  int viewed(ViewingConditions paramViewingConditions) {
    double[] arrayOfDouble = xyzInViewingConditions(paramViewingConditions, this.tempArray);
    return ColorUtils.argbFromXyz(arrayOfDouble[0], arrayOfDouble[1], arrayOfDouble[2]);
  }
  
  double[] xyzInViewingConditions(ViewingConditions paramViewingConditions, double[] paramArrayOfdouble) {
    if (getChroma() == 0.0D || getJ() == 0.0D) {
      d1 = 0.0D;
    } else {
      d1 = getChroma() / Math.sqrt(getJ() / 100.0D);
    } 
    double d4 = Math.pow(d1 / Math.pow(1.64D - Math.pow(0.29D, paramViewingConditions.getN()), 0.73D), 1.1111111111111112D);
    double d7 = Math.toRadians(getHue());
    double d5 = Math.cos(2.0D + d7);
    double d3 = paramViewingConditions.getAw();
    double d1 = Math.pow(getJ() / 100.0D, 1.0D / paramViewingConditions.getC() / paramViewingConditions.getZ());
    double d6 = paramViewingConditions.getNc();
    double d2 = paramViewingConditions.getNcb();
    d1 = d3 * d1 / paramViewingConditions.getNbb();
    d3 = Math.sin(d7);
    d7 = Math.cos(d7);
    d4 = (0.305D + d1) * 23.0D * d4 / ((d5 + 3.8D) * 0.25D * 3846.153846153846D * d6 * d2 * 23.0D + 11.0D * d4 * d7 + d4 * 108.0D * d3);
    d2 = d7 * d4;
    d4 *= d3;
    d5 = d1 * 460.0D;
    d1 = (451.0D * d2 + d5 + 288.0D * d4) / 1403.0D;
    d3 = (d5 - 891.0D * d2 - 261.0D * d4) / 1403.0D;
    d6 = (d5 - d2 * 220.0D - d4 * 6300.0D) / 1403.0D;
    d4 = Math.max(0.0D, Math.abs(d1) * 27.13D / (400.0D - Math.abs(d1)));
    d2 = Math.signum(d1);
    d1 = 100.0D / paramViewingConditions.getFl();
    d5 = Math.pow(d4, 2.380952380952381D);
    d7 = Math.max(0.0D, Math.abs(d3) * 27.13D / (400.0D - Math.abs(d3)));
    d4 = Math.signum(d3);
    d3 = 100.0D / paramViewingConditions.getFl();
    d7 = Math.pow(d7, 2.380952380952381D);
    double d9 = Math.max(0.0D, Math.abs(d6) * 27.13D / (400.0D - Math.abs(d6)));
    double d8 = Math.signum(d6);
    d6 = 100.0D / paramViewingConditions.getFl();
    d9 = Math.pow(d9, 2.380952380952381D);
    d1 = d2 * d1 * d5 / paramViewingConditions.getRgbD()[0];
    d2 = d4 * d3 * d7 / paramViewingConditions.getRgbD()[1];
    d5 = d8 * d6 * d9 / paramViewingConditions.getRgbD()[2];
    double[][] arrayOfDouble = CAM16RGB_TO_XYZ;
    double[] arrayOfDouble2 = arrayOfDouble[0];
    d3 = arrayOfDouble2[0] * d1 + arrayOfDouble2[1] * d2 + arrayOfDouble2[2] * d5;
    arrayOfDouble2 = arrayOfDouble[1];
    d4 = arrayOfDouble2[0] * d1 + arrayOfDouble2[1] * d2 + arrayOfDouble2[2] * d5;
    double[] arrayOfDouble1 = arrayOfDouble[2];
    d1 = d1 * arrayOfDouble1[0] + d2 * arrayOfDouble1[1] + d5 * arrayOfDouble1[2];
    if (paramArrayOfdouble != null) {
      paramArrayOfdouble[0] = d3;
      paramArrayOfdouble[1] = d4;
      paramArrayOfdouble[2] = d1;
      return paramArrayOfdouble;
    } 
    return new double[] { d3, d4, d1 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\Cam16.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */