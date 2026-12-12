package com.google.android.material.color.utilities;

public class SchemeFruitSalad extends DynamicScheme {
  public SchemeFruitSalad(Hct paramHct, boolean paramBoolean, double paramDouble) {
    super(paramHct, Variant.FRUIT_SALAD, paramBoolean, paramDouble, TonalPalette.fromHueAndChroma(MathUtils.sanitizeDegreesDouble(paramHct.getHue() - 50.0D), 48.0D), TonalPalette.fromHueAndChroma(MathUtils.sanitizeDegreesDouble(paramHct.getHue() - 50.0D), 36.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 36.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 10.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 16.0D));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\SchemeFruitSalad.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */