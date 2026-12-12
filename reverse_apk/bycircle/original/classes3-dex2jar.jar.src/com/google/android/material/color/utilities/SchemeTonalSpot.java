package com.google.android.material.color.utilities;

public class SchemeTonalSpot extends DynamicScheme {
  public SchemeTonalSpot(Hct paramHct, boolean paramBoolean, double paramDouble) {
    super(paramHct, Variant.TONAL_SPOT, paramBoolean, paramDouble, TonalPalette.fromHueAndChroma(paramHct.getHue(), 36.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 16.0D), TonalPalette.fromHueAndChroma(MathUtils.sanitizeDegreesDouble(paramHct.getHue() + 60.0D), 24.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 6.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 8.0D));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\SchemeTonalSpot.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */