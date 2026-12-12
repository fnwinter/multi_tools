package com.google.android.material.color.utilities;

public class SchemeContent extends DynamicScheme {
  public SchemeContent(Hct paramHct, boolean paramBoolean, double paramDouble) {
    super(paramHct, Variant.CONTENT, paramBoolean, paramDouble, TonalPalette.fromHueAndChroma(paramHct.getHue(), paramHct.getChroma()), TonalPalette.fromHueAndChroma(paramHct.getHue(), Math.max(paramHct.getChroma() - 32.0D, paramHct.getChroma() * 0.5D)), TonalPalette.fromHct(DislikeAnalyzer.fixIfDisliked((new TemperatureCache(paramHct)).getAnalogousColors(3, 6).get(2))), TonalPalette.fromHueAndChroma(paramHct.getHue(), paramHct.getChroma() / 8.0D), TonalPalette.fromHueAndChroma(paramHct.getHue(), paramHct.getChroma() / 8.0D + 4.0D));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\SchemeContent.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */