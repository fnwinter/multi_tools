package com.google.android.material.color.utilities;

public class ColorUtils {
  static final double[][] SRGB_TO_XYZ = new double[][] { { 0.41233895D, 0.35762064D, 0.18051042D }, { 0.2126D, 0.7152D, 0.0722D }, { 0.01932141D, 0.11916382D, 0.95034478D } };
  
  static final double[] WHITE_POINT_D65;
  
  static final double[][] XYZ_TO_SRGB = new double[][] { { 3.2413774792388685D, -1.5376652402851851D, -0.49885366846268053D }, { -0.9691452513005321D, 1.8758853451067872D, 0.04156585616912061D }, { 0.05562093689691305D, -0.20395524564742123D, 1.0571799111220335D } };
  
  static {
    WHITE_POINT_D65 = new double[] { 95.047D, 100.0D, 108.883D };
  }
  
  public static int alphaFromArgb(int paramInt) {
    return paramInt >> 24 & 0xFF;
  }
  
  public static int argbFromLab(double paramDouble1, double paramDouble2, double paramDouble3) {
    double[] arrayOfDouble = WHITE_POINT_D65;
    paramDouble1 = (paramDouble1 + 16.0D) / 116.0D;
    paramDouble2 /= 500.0D;
    double d = paramDouble3 / 200.0D;
    paramDouble2 = labInvf(paramDouble2 + paramDouble1);
    paramDouble3 = labInvf(paramDouble1);
    paramDouble1 = labInvf(paramDouble1 - d);
    return argbFromXyz(paramDouble2 * arrayOfDouble[0], paramDouble3 * arrayOfDouble[1], paramDouble1 * arrayOfDouble[2]);
  }
  
  public static int argbFromLinrgb(double[] paramArrayOfdouble) {
    return argbFromRgb(delinearized(paramArrayOfdouble[0]), delinearized(paramArrayOfdouble[1]), delinearized(paramArrayOfdouble[2]));
  }
  
  public static int argbFromLstar(double paramDouble) {
    int i = delinearized(yFromLstar(paramDouble));
    return argbFromRgb(i, i, i);
  }
  
  public static int argbFromRgb(int paramInt1, int paramInt2, int paramInt3) {
    return (paramInt1 & 0xFF) << 16 | 0xFF000000 | (paramInt2 & 0xFF) << 8 | paramInt3 & 0xFF;
  }
  
  public static int argbFromXyz(double paramDouble1, double paramDouble2, double paramDouble3) {
    double[][] arrayOfDouble = XYZ_TO_SRGB;
    double[] arrayOfDouble2 = arrayOfDouble[0];
    double d2 = arrayOfDouble2[0];
    double d6 = arrayOfDouble2[1];
    double d3 = arrayOfDouble2[2];
    arrayOfDouble2 = arrayOfDouble[1];
    double d8 = arrayOfDouble2[0];
    double d4 = arrayOfDouble2[1];
    double d7 = arrayOfDouble2[2];
    double[] arrayOfDouble1 = arrayOfDouble[2];
    double d9 = arrayOfDouble1[0];
    double d1 = arrayOfDouble1[1];
    double d5 = arrayOfDouble1[2];
    return argbFromRgb(delinearized(d2 * paramDouble1 + d6 * paramDouble2 + d3 * paramDouble3), delinearized(d8 * paramDouble1 + d4 * paramDouble2 + d7 * paramDouble3), delinearized(d9 * paramDouble1 + d1 * paramDouble2 + d5 * paramDouble3));
  }
  
  public static int blueFromArgb(int paramInt) {
    return paramInt & 0xFF;
  }
  
  public static int delinearized(double paramDouble) {
    paramDouble /= 100.0D;
    if (paramDouble <= 0.0031308D) {
      paramDouble *= 12.92D;
    } else {
      paramDouble = Math.pow(paramDouble, 0.4166666666666667D) * 1.055D - 0.055D;
    } 
    return MathUtils.clampInt(0, 255, (int)Math.round(paramDouble * 255.0D));
  }
  
  public static int greenFromArgb(int paramInt) {
    return paramInt >> 8 & 0xFF;
  }
  
  public static boolean isOpaque(int paramInt) {
    boolean bool;
    if (alphaFromArgb(paramInt) >= 255) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static double labF(double paramDouble) {
    return (paramDouble > 0.008856451679035631D) ? Math.pow(paramDouble, 0.3333333333333333D) : ((paramDouble * 903.2962962962963D + 16.0D) / 116.0D);
  }
  
  public static double[] labFromArgb(int paramInt) {
    double d5 = linearized(redFromArgb(paramInt));
    double d3 = linearized(greenFromArgb(paramInt));
    double d4 = linearized(blueFromArgb(paramInt));
    double[][] arrayOfDouble = SRGB_TO_XYZ;
    double[] arrayOfDouble2 = arrayOfDouble[0];
    double d10 = arrayOfDouble2[0];
    double d12 = arrayOfDouble2[1];
    double d11 = arrayOfDouble2[2];
    arrayOfDouble2 = arrayOfDouble[1];
    double d8 = arrayOfDouble2[0];
    double d9 = arrayOfDouble2[1];
    double d7 = arrayOfDouble2[2];
    double[] arrayOfDouble1 = arrayOfDouble[2];
    double d2 = arrayOfDouble1[0];
    double d1 = arrayOfDouble1[1];
    double d6 = arrayOfDouble1[2];
    arrayOfDouble1 = WHITE_POINT_D65;
    d10 = (d10 * d5 + d12 * d3 + d11 * d4) / arrayOfDouble1[0];
    d7 = (d8 * d5 + d9 * d3 + d7 * d4) / arrayOfDouble1[1];
    d1 = (d2 * d5 + d1 * d3 + d6 * d4) / arrayOfDouble1[2];
    d2 = labF(d10);
    d3 = labF(d7);
    return new double[] { 116.0D * d3 - 16.0D, (d2 - d3) * 500.0D, (d3 - labF(d1)) * 200.0D };
  }
  
  static double labInvf(double paramDouble) {
    double d = paramDouble * paramDouble * paramDouble;
    return (d > 0.008856451679035631D) ? d : ((paramDouble * 116.0D - 16.0D) / 903.2962962962963D);
  }
  
  public static double linearized(int paramInt) {
    double d = paramInt / 255.0D;
    if (d <= 0.040449936D) {
      d /= 12.92D;
      return d * 100.0D;
    } 
    d = Math.pow((d + 0.055D) / 1.055D, 2.4D);
    return d * 100.0D;
  }
  
  public static double lstarFromArgb(int paramInt) {
    return labF(xyzFromArgb(paramInt)[1] / 100.0D) * 116.0D - 16.0D;
  }
  
  public static double lstarFromY(double paramDouble) {
    return labF(paramDouble / 100.0D) * 116.0D - 16.0D;
  }
  
  public static int redFromArgb(int paramInt) {
    return paramInt >> 16 & 0xFF;
  }
  
  public static double[] whitePointD65() {
    return WHITE_POINT_D65;
  }
  
  public static double[] xyzFromArgb(int paramInt) {
    double d1 = linearized(redFromArgb(paramInt));
    double d3 = linearized(greenFromArgb(paramInt));
    double d2 = linearized(blueFromArgb(paramInt));
    double[][] arrayOfDouble = SRGB_TO_XYZ;
    return MathUtils.matrixMultiply(new double[] { d1, d3, d2 }, arrayOfDouble);
  }
  
  public static double yFromLstar(double paramDouble) {
    return labInvf((paramDouble + 16.0D) / 116.0D) * 100.0D;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\ColorUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */