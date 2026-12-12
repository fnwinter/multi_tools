package com.google.android.material.color.utilities;

public class SchemeExpressive extends DynamicScheme {
  private static final double[] HUES = new double[] { 0.0D, 21.0D, 51.0D, 121.0D, 151.0D, 191.0D, 271.0D, 321.0D, 360.0D };
  
  private static final double[] SECONDARY_ROTATIONS = new double[] { 45.0D, 95.0D, 45.0D, 20.0D, 45.0D, 90.0D, 45.0D, 45.0D, 45.0D };
  
  private static final double[] TERTIARY_ROTATIONS = new double[] { 120.0D, 120.0D, 20.0D, 45.0D, 20.0D, 15.0D, 20.0D, 120.0D, 120.0D };
  
  public SchemeExpressive(Hct paramHct, boolean paramBoolean, double paramDouble) {
    super(paramHct, variant, paramBoolean, paramDouble, tonalPalette, TonalPalette.fromHueAndChroma(DynamicScheme.getRotatedHue(paramHct, arrayOfDouble, SECONDARY_ROTATIONS), 24.0D), TonalPalette.fromHueAndChroma(DynamicScheme.getRotatedHue(paramHct, arrayOfDouble, TERTIARY_ROTATIONS), 32.0D), TonalPalette.fromHueAndChroma(MathUtils.sanitizeDegreesDouble(paramHct.getHue() + 15.0D), 8.0D), TonalPalette.fromHueAndChroma(MathUtils.sanitizeDegreesDouble(paramHct.getHue() + 15.0D), 12.0D));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\SchemeExpressive.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */