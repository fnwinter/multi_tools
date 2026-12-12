package com.google.android.material.color.utilities;

public class SchemeRainbow extends DynamicScheme {
  public SchemeRainbow(Hct paramHct, boolean paramBoolean, double paramDouble) {
    super(paramHct, Variant.RAINBOW, paramBoolean, paramDouble, TonalPalette.fromHueAndChroma(paramHct.getHue(), 48.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 16.0D), TonalPalette.fromHueAndChroma(MathUtils.sanitizeDegreesDouble(paramHct.getHue() + 60.0D), 24.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 0.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), 0.0D));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\SchemeRainbow.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */