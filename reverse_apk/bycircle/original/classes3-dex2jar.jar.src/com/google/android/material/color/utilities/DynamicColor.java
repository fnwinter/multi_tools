package com.google.android.material.color.utilities;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.function.Function;

public final class DynamicColor {
  public final Function<DynamicScheme, DynamicColor> background;
  
  public final ContrastCurve contrastCurve;
  
  private final HashMap<DynamicScheme, Hct> hctCache = new HashMap<>();
  
  public final boolean isBackground;
  
  public final String name;
  
  public final Function<DynamicScheme, Double> opacity;
  
  public final Function<DynamicScheme, TonalPalette> palette;
  
  public final Function<DynamicScheme, DynamicColor> secondBackground;
  
  public final Function<DynamicScheme, Double> tone;
  
  public final Function<DynamicScheme, ToneDeltaPair> toneDeltaPair;
  
  public DynamicColor(String paramString, Function<DynamicScheme, TonalPalette> paramFunction, Function<DynamicScheme, Double> paramFunction1, boolean paramBoolean, Function<DynamicScheme, DynamicColor> paramFunction2, Function<DynamicScheme, DynamicColor> paramFunction3, ContrastCurve paramContrastCurve, Function<DynamicScheme, ToneDeltaPair> paramFunction4) {
    this.name = paramString;
    this.palette = paramFunction;
    this.tone = paramFunction1;
    this.isBackground = paramBoolean;
    this.background = paramFunction2;
    this.secondBackground = paramFunction3;
    this.contrastCurve = paramContrastCurve;
    this.toneDeltaPair = paramFunction4;
    this.opacity = null;
  }
  
  public DynamicColor(String paramString, Function<DynamicScheme, TonalPalette> paramFunction, Function<DynamicScheme, Double> paramFunction1, boolean paramBoolean, Function<DynamicScheme, DynamicColor> paramFunction2, Function<DynamicScheme, DynamicColor> paramFunction3, ContrastCurve paramContrastCurve, Function<DynamicScheme, ToneDeltaPair> paramFunction4, Function<DynamicScheme, Double> paramFunction5) {
    this.name = paramString;
    this.palette = paramFunction;
    this.tone = paramFunction1;
    this.isBackground = paramBoolean;
    this.background = paramFunction2;
    this.secondBackground = paramFunction3;
    this.contrastCurve = paramContrastCurve;
    this.toneDeltaPair = paramFunction4;
    this.opacity = paramFunction5;
  }
  
  public static double enableLightForeground(double paramDouble) {
    double d = paramDouble;
    if (tonePrefersLightForeground(paramDouble)) {
      d = paramDouble;
      if (!toneAllowsLightForeground(paramDouble))
        d = 49.0D; 
    } 
    return d;
  }
  
  public static double foregroundTone(double paramDouble1, double paramDouble2) {
    double d2 = Contrast.lighterUnsafe(paramDouble1, paramDouble2);
    double d1 = Contrast.darkerUnsafe(paramDouble1, paramDouble2);
    double d3 = Contrast.ratioOfTones(d2, paramDouble1);
    double d4 = Contrast.ratioOfTones(d1, paramDouble1);
    if (tonePrefersLightForeground(paramDouble1)) {
      boolean bool;
      if (Math.abs(d3 - d4) < 0.1D && d3 < paramDouble2 && d4 < paramDouble2) {
        bool = true;
      } else {
        bool = false;
      } 
      return (d3 >= paramDouble2 || d3 >= d4 || bool) ? d2 : d1;
    } 
    if (d4 < paramDouble2) {
      paramDouble1 = d2;
      return (d4 >= d3) ? d1 : paramDouble1;
    } 
    return d1;
  }
  
  public static DynamicColor fromArgb(String paramString, int paramInt) {
    Hct hct = Hct.fromInt(paramInt);
    return fromPalette(paramString, new DynamicColor$$ExternalSyntheticLambda0(TonalPalette.fromInt(paramInt)), new DynamicColor$$ExternalSyntheticLambda1(hct));
  }
  
  public static DynamicColor fromPalette(String paramString, Function<DynamicScheme, TonalPalette> paramFunction, Function<DynamicScheme, Double> paramFunction1) {
    return new DynamicColor(paramString, paramFunction, paramFunction1, false, null, null, null, null);
  }
  
  public static DynamicColor fromPalette(String paramString, Function<DynamicScheme, TonalPalette> paramFunction, Function<DynamicScheme, Double> paramFunction1, boolean paramBoolean) {
    return new DynamicColor(paramString, paramFunction, paramFunction1, paramBoolean, null, null, null, null);
  }
  
  public static boolean toneAllowsLightForeground(double paramDouble) {
    boolean bool;
    if (Math.round(paramDouble) <= 49L) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean tonePrefersLightForeground(double paramDouble) {
    boolean bool;
    if (Math.round(paramDouble) < 60L) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public int getArgb(DynamicScheme paramDynamicScheme) {
    int i = getHct(paramDynamicScheme).toInt();
    Function<DynamicScheme, Double> function = this.opacity;
    return (function == null) ? i : (MathUtils.clampInt(0, 255, (int)Math.round(((Double)function.apply(paramDynamicScheme)).doubleValue() * 255.0D)) << 24 | i & 0xFFFFFF);
  }
  
  public Hct getHct(DynamicScheme paramDynamicScheme) {
    Hct hct = this.hctCache.get(paramDynamicScheme);
    if (hct != null)
      return hct; 
    double d = getTone(paramDynamicScheme);
    hct = ((TonalPalette)this.palette.apply(paramDynamicScheme)).getHct(d);
    if (this.hctCache.size() > 4)
      this.hctCache.clear(); 
    this.hctCache.put(paramDynamicScheme, hct);
    return hct;
  }
  
  public double getTone(DynamicScheme paramDynamicScheme) {
    Double double_;
    int i;
    if (paramDynamicScheme.contrastLevel < 0.0D) {
      i = 1;
    } else {
      i = 0;
    } 
    Function<DynamicScheme, ToneDeltaPair> function1 = this.toneDeltaPair;
    if (function1 != null) {
      double d8;
      boolean bool;
      DynamicColor dynamicColor3;
      ToneDeltaPair toneDeltaPair = function1.apply(paramDynamicScheme);
      DynamicColor dynamicColor2 = toneDeltaPair.getRoleA();
      DynamicColor dynamicColor1 = toneDeltaPair.getRoleB();
      double d9 = toneDeltaPair.getDelta();
      TonePolarity tonePolarity = toneDeltaPair.getPolarity();
      boolean bool2 = toneDeltaPair.getStayTogether();
      double d5 = ((DynamicColor)this.background.apply(paramDynamicScheme)).getTone(paramDynamicScheme);
      if (tonePolarity == TonePolarity.NEARER || (tonePolarity == TonePolarity.LIGHTER && !paramDynamicScheme.isDark) || (tonePolarity == TonePolarity.DARKER && paramDynamicScheme.isDark)) {
        bool = true;
      } else {
        bool = false;
      } 
      if (bool) {
        dynamicColor3 = dynamicColor2;
      } else {
        dynamicColor3 = dynamicColor1;
      } 
      if (!bool)
        dynamicColor1 = dynamicColor2; 
      boolean bool1 = this.name.equals(dynamicColor3.name);
      if (paramDynamicScheme.isDark) {
        d8 = 1.0D;
      } else {
        d8 = -1.0D;
      } 
      double d10 = dynamicColor3.contrastCurve.get(paramDynamicScheme.contrastLevel);
      double d7 = dynamicColor1.contrastCurve.get(paramDynamicScheme.contrastLevel);
      double d4 = ((Double)dynamicColor3.tone.apply(paramDynamicScheme)).doubleValue();
      if (Contrast.ratioOfTones(d5, d4) < d10)
        d4 = foregroundTone(d5, d10); 
      double_ = dynamicColor1.tone.apply(paramDynamicScheme);
      double d6 = double_.doubleValue();
      if (Contrast.ratioOfTones(d5, d6) < d7)
        d6 = foregroundTone(d5, d7); 
      if (i) {
        d4 = foregroundTone(d5, d10);
        d6 = foregroundTone(d5, d7);
      } 
      d7 = d6;
      d5 = d4;
      if ((d6 - d4) * d8 < d9) {
        d10 = d9 * d8;
        d6 = MathUtils.clampDouble(0.0D, 100.0D, d4 + d10);
        d7 = d6;
        d5 = d4;
        if ((d6 - d4) * d8 < d9) {
          d5 = MathUtils.clampDouble(0.0D, 100.0D, d6 - d10);
          d7 = d6;
        } 
      } 
      if (50.0D <= d5 && d5 < 60.0D) {
        if (d8 > 0.0D) {
          d4 = Math.max(d7, d9 * d8 + 60.0D);
          d5 = 60.0D;
        } else {
          d4 = Math.min(d7, d9 * d8 + 49.0D);
          d5 = 49.0D;
        } 
      } else if (50.0D <= d7 && d7 < 60.0D) {
        if (bool2) {
          if (d8 > 0.0D) {
            d4 = Math.max(d7, d9 * d8 + 60.0D);
            d5 = 60.0D;
          } else {
            d4 = Math.min(d7, d9 * d8 + 49.0D);
            d5 = 49.0D;
          } 
        } else if (d8 > 0.0D) {
          d4 = 60.0D;
        } else {
          d4 = 49.0D;
        } 
      } else {
        d4 = d7;
      } 
      if (bool1)
        d4 = d5; 
      return d4;
    } 
    double d1 = ((Double)this.tone.apply(double_)).doubleValue();
    Function<DynamicScheme, DynamicColor> function = this.background;
    if (function == null)
      return d1; 
    double d3 = ((DynamicColor)function.apply(double_)).getTone((DynamicScheme)double_);
    double d2 = this.contrastCurve.get(((DynamicScheme)double_).contrastLevel);
    if (Contrast.ratioOfTones(d3, d1) < d2)
      d1 = foregroundTone(d3, d2); 
    if (i)
      d1 = foregroundTone(d3, d2); 
    if (this.isBackground && 50.0D <= d1 && d1 < 60.0D)
      if (Contrast.ratioOfTones(49.0D, d3) >= d2) {
        d1 = 49.0D;
      } else {
        d1 = 60.0D;
      }  
    if (this.secondBackground != null) {
      d3 = ((DynamicColor)this.background.apply(double_)).getTone((DynamicScheme)double_);
      double d4 = ((DynamicColor)this.secondBackground.apply(double_)).getTone((DynamicScheme)double_);
      double d6 = Math.max(d3, d4);
      double d5 = Math.min(d3, d4);
      if (Contrast.ratioOfTones(d6, d1) >= d2 && Contrast.ratioOfTones(d5, d1) >= d2)
        return d1; 
      d1 = Contrast.lighter(d6, d2);
      d2 = Contrast.darker(d5, d2);
      ArrayList<Double> arrayList = new ArrayList();
      i = d1 cmp -1.0D;
      if (i != 0)
        arrayList.add(Double.valueOf(d1)); 
      int j = d2 cmp -1.0D;
      if (j != 0)
        arrayList.add(Double.valueOf(d2)); 
      if (tonePrefersLightForeground(d3) || tonePrefersLightForeground(d4)) {
        if (i == 0)
          d1 = 100.0D; 
        return d1;
      } 
      if (arrayList.size() == 1)
        return ((Double)arrayList.get(0)).doubleValue(); 
      if (j == 0) {
        d1 = 0.0D;
      } else {
        d1 = d2;
      } 
      return d1;
    } 
    return d1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\DynamicColor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */