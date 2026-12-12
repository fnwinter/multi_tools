package com.google.android.material.color.utilities;

public final class CorePalette {
  public TonalPalette a1;
  
  public TonalPalette a2;
  
  public TonalPalette a3;
  
  public TonalPalette error;
  
  public TonalPalette n1;
  
  public TonalPalette n2;
  
  private CorePalette(int paramInt, boolean paramBoolean) {
    Hct hct = Hct.fromInt(paramInt);
    double d1 = hct.getHue();
    double d2 = hct.getChroma();
    if (paramBoolean) {
      this.a1 = TonalPalette.fromHueAndChroma(d1, d2);
      this.a2 = TonalPalette.fromHueAndChroma(d1, d2 / 3.0D);
      this.a3 = TonalPalette.fromHueAndChroma(60.0D + d1, d2 / 2.0D);
      this.n1 = TonalPalette.fromHueAndChroma(d1, Math.min(d2 / 12.0D, 4.0D));
      this.n2 = TonalPalette.fromHueAndChroma(d1, Math.min(d2 / 6.0D, 8.0D));
    } else {
      this.a1 = TonalPalette.fromHueAndChroma(d1, Math.max(48.0D, d2));
      this.a2 = TonalPalette.fromHueAndChroma(d1, 16.0D);
      this.a3 = TonalPalette.fromHueAndChroma(60.0D + d1, 24.0D);
      this.n1 = TonalPalette.fromHueAndChroma(d1, 4.0D);
      this.n2 = TonalPalette.fromHueAndChroma(d1, 8.0D);
    } 
    this.error = TonalPalette.fromHueAndChroma(25.0D, 84.0D);
  }
  
  public static CorePalette contentOf(int paramInt) {
    return new CorePalette(paramInt, true);
  }
  
  public static CorePalette of(int paramInt) {
    return new CorePalette(paramInt, false);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\CorePalette.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */