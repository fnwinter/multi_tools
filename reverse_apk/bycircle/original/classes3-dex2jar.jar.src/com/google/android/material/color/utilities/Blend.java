package com.google.android.material.color.utilities;

public class Blend {
  public static int cam16Ucs(int paramInt1, int paramInt2, double paramDouble) {
    Cam16 cam161 = Cam16.fromInt(paramInt1);
    Cam16 cam162 = Cam16.fromInt(paramInt2);
    double d1 = cam161.getJstar();
    double d2 = cam161.getAstar();
    double d3 = cam161.getBstar();
    return Cam16.fromUcs(d1 + (cam162.getJstar() - d1) * paramDouble, d2 + (cam162.getAstar() - d2) * paramDouble, d3 + (cam162.getBstar() - d3) * paramDouble).toInt();
  }
  
  public static int harmonize(int paramInt1, int paramInt2) {
    Hct hct2 = Hct.fromInt(paramInt1);
    Hct hct1 = Hct.fromInt(paramInt2);
    double d = Math.min(MathUtils.differenceDegrees(hct2.getHue(), hct1.getHue()) * 0.5D, 15.0D);
    return Hct.from(MathUtils.sanitizeDegreesDouble(hct2.getHue() + d * MathUtils.rotationDirection(hct2.getHue(), hct1.getHue())), hct2.getChroma(), hct2.getTone()).toInt();
  }
  
  public static int hctHue(int paramInt1, int paramInt2, double paramDouble) {
    Cam16 cam161 = Cam16.fromInt(cam16Ucs(paramInt1, paramInt2, paramDouble));
    Cam16 cam162 = Cam16.fromInt(paramInt1);
    return Hct.from(cam161.getHue(), cam162.getChroma(), ColorUtils.lstarFromArgb(paramInt1)).toInt();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\Blend.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */