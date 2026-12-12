package com.google.android.material.color.utilities;

public class SchemeVibrant extends DynamicScheme {
  private static final double[] HUES = new double[] { 0.0D, 41.0D, 61.0D, 101.0D, 131.0D, 181.0D, 251.0D, 301.0D, 360.0D };
  
  private static final double[] SECONDARY_ROTATIONS = new double[] { 18.0D, 15.0D, 10.0D, 12.0D, 15.0D, 18.0D, 15.0D, 12.0D, 12.0D };
  
  private static final double[] TERTIARY_ROTATIONS = new double[] { 35.0D, 30.0D, 20.0D, 25.0D, 30.0D, 35.0D, 30.0D, 25.0D, 25.0D };
  
  public SchemeVibrant(Hct paramHct, boolean paramBoolean, double paramDouble) {
    super(paramHct, variant, paramBoolean, paramDouble, tonalPalette, TonalPalette.fromHueAndChroma(DynamicScheme.getRotatedHue(paramHct, arrayOfDouble, SECONDARY_ROTATIONS), 24.0D), TonalPalette.fromHueAndChroma(DynamicScheme.getRotatedHue(paramHct, arrayOfDouble, TERTIARY_ROTATIONS), 32.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 10.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 12.0D));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\SchemeVibrant.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */