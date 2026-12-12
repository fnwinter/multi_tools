package com.google.android.material.color.utilities;

public final class PointProviderLab implements PointProvider {
  public double distance(double[] paramArrayOfdouble1, double[] paramArrayOfdouble2) {
    double d3 = paramArrayOfdouble1[0] - paramArrayOfdouble2[0];
    double d1 = paramArrayOfdouble1[1] - paramArrayOfdouble2[1];
    double d2 = paramArrayOfdouble1[2] - paramArrayOfdouble2[2];
    return d3 * d3 + d1 * d1 + d2 * d2;
  }
  
  public double[] fromInt(int paramInt) {
    double[] arrayOfDouble = ColorUtils.labFromArgb(paramInt);
    return new double[] { arrayOfDouble[0], arrayOfDouble[1], arrayOfDouble[2] };
  }
  
  public int toInt(double[] paramArrayOfdouble) {
    return ColorUtils.argbFromLab(paramArrayOfdouble[0], paramArrayOfdouble[1], paramArrayOfdouble[2]);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\PointProviderLab.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */