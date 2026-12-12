package com.google.android.material.color.utilities;

public final class MaterialDynamicColors {
  private final boolean isExtendedFidelity = false;
  
  public MaterialDynamicColors() {}
  
  public MaterialDynamicColors(boolean paramBoolean) {}
  
  static double findDesiredChromaByTone(double paramDouble1, double paramDouble2, double paramDouble3, boolean paramBoolean) {
    Hct hct = Hct.from(paramDouble1, paramDouble2, paramDouble3);
    if (hct.getChroma() < paramDouble2) {
      double d = hct.getChroma();
      while (true) {
        if (hct.getChroma() < paramDouble2) {
          double d1;
          if (paramBoolean) {
            d1 = -1.0D;
          } else {
            d1 = 1.0D;
          } 
          paramDouble3 += d1;
          Hct hct2 = Hct.from(paramDouble1, paramDouble2, paramDouble3);
          if (d > hct2.getChroma()) {
            paramDouble1 = paramDouble3;
            break;
          } 
          if (Math.abs(hct2.getChroma() - paramDouble2) < 0.4D) {
            paramDouble1 = paramDouble3;
            break;
          } 
          Hct hct1 = hct;
          if (Math.abs(hct2.getChroma() - paramDouble2) < Math.abs(hct.getChroma() - paramDouble2))
            hct1 = hct2; 
          d = Math.max(d, hct2.getChroma());
          hct = hct1;
          continue;
        } 
        paramDouble1 = paramDouble3;
        break;
      } 
    } else {
      paramDouble1 = paramDouble3;
    } 
    return paramDouble1;
  }
  
  private boolean isFidelity(DynamicScheme paramDynamicScheme) {
    boolean bool = this.isExtendedFidelity;
    boolean bool1 = true;
    if (bool && paramDynamicScheme.variant != Variant.MONOCHROME && paramDynamicScheme.variant != Variant.NEUTRAL)
      return true; 
    bool = bool1;
    if (paramDynamicScheme.variant != Variant.FIDELITY)
      if (paramDynamicScheme.variant == Variant.CONTENT) {
        bool = bool1;
      } else {
        bool = false;
      }  
    return bool;
  }
  
  private static boolean isMonochrome(DynamicScheme paramDynamicScheme) {
    boolean bool;
    if (paramDynamicScheme.variant == Variant.MONOCHROME) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public DynamicColor background() {
    return new DynamicColor("background", new MaterialDynamicColors$$ExternalSyntheticLambda100(), new MaterialDynamicColors$$ExternalSyntheticLambda101(), true, null, null, null, null);
  }
  
  public DynamicColor controlActivated() {
    return DynamicColor.fromPalette("control_activated", new MaterialDynamicColors$$ExternalSyntheticLambda70(), new MaterialDynamicColors$$ExternalSyntheticLambda71());
  }
  
  public DynamicColor controlHighlight() {
    return new DynamicColor("control_highlight", new MaterialDynamicColors$$ExternalSyntheticLambda93(), new MaterialDynamicColors$$ExternalSyntheticLambda94(), false, null, null, null, null, new MaterialDynamicColors$$ExternalSyntheticLambda95());
  }
  
  public DynamicColor controlNormal() {
    return DynamicColor.fromPalette("control_normal", new MaterialDynamicColors$$ExternalSyntheticLambda55(), new MaterialDynamicColors$$ExternalSyntheticLambda66());
  }
  
  public DynamicColor error() {
    return new DynamicColor("error", new MaterialDynamicColors$$ExternalSyntheticLambda32(), new MaterialDynamicColors$$ExternalSyntheticLambda34(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 7.0D), new MaterialDynamicColors$$ExternalSyntheticLambda35(this));
  }
  
  public DynamicColor errorContainer() {
    return new DynamicColor("error_container", new MaterialDynamicColors$$ExternalSyntheticLambda50(), new MaterialDynamicColors$$ExternalSyntheticLambda51(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda52(this));
  }
  
  public DynamicColor highestSurface(DynamicScheme paramDynamicScheme) {
    DynamicColor dynamicColor;
    if (paramDynamicScheme.isDark) {
      dynamicColor = surfaceBright();
    } else {
      dynamicColor = surfaceDim();
    } 
    return dynamicColor;
  }
  
  public DynamicColor inverseOnSurface() {
    return new DynamicColor("inverse_on_surface", new MaterialDynamicColors$$ExternalSyntheticLambda18(), new MaterialDynamicColors$$ExternalSyntheticLambda19(), false, new MaterialDynamicColors$$ExternalSyntheticLambda20(this), null, new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor inversePrimary() {
    return new DynamicColor("inverse_primary", new MaterialDynamicColors$$ExternalSyntheticLambda115(), new MaterialDynamicColors$$ExternalSyntheticLambda116(), false, new MaterialDynamicColors$$ExternalSyntheticLambda117(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 7.0D), null);
  }
  
  public DynamicColor inverseSurface() {
    return new DynamicColor("inverse_surface", new MaterialDynamicColors$$ExternalSyntheticLambda42(), new MaterialDynamicColors$$ExternalSyntheticLambda43(), false, null, null, null, null);
  }
  
  public DynamicColor neutralPaletteKeyColor() {
    return DynamicColor.fromPalette("neutral_palette_key_color", new MaterialDynamicColors$$ExternalSyntheticLambda11(), new MaterialDynamicColors$$ExternalSyntheticLambda22());
  }
  
  public DynamicColor neutralVariantPaletteKeyColor() {
    return DynamicColor.fromPalette("neutral_variant_palette_key_color", new MaterialDynamicColors$$ExternalSyntheticLambda144(), new MaterialDynamicColors$$ExternalSyntheticLambda145());
  }
  
  public DynamicColor onBackground() {
    return new DynamicColor("on_background", new MaterialDynamicColors$$ExternalSyntheticLambda104(), new MaterialDynamicColors$$ExternalSyntheticLambda105(), false, new MaterialDynamicColors$$ExternalSyntheticLambda106(this), null, new ContrastCurve(3.0D, 3.0D, 4.5D, 7.0D), null);
  }
  
  public DynamicColor onError() {
    return new DynamicColor("on_error", new MaterialDynamicColors$$ExternalSyntheticLambda130(), new MaterialDynamicColors$$ExternalSyntheticLambda131(), false, new MaterialDynamicColors$$ExternalSyntheticLambda132(this), null, new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onErrorContainer() {
    return new DynamicColor("on_error_container", new MaterialDynamicColors$$ExternalSyntheticLambda45(), new MaterialDynamicColors$$ExternalSyntheticLambda46(), false, new MaterialDynamicColors$$ExternalSyntheticLambda47(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor onPrimary() {
    return new DynamicColor("on_primary", new MaterialDynamicColors$$ExternalSyntheticLambda112(), new MaterialDynamicColors$$ExternalSyntheticLambda113(), false, new MaterialDynamicColors$$ExternalSyntheticLambda114(this), null, new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onPrimaryContainer() {
    return new DynamicColor("on_primary_container", new MaterialDynamicColors$$ExternalSyntheticLambda135(), new MaterialDynamicColors$$ExternalSyntheticLambda136(this), false, new MaterialDynamicColors$$ExternalSyntheticLambda137(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor onPrimaryFixed() {
    return new DynamicColor("on_primary_fixed", new MaterialDynamicColors$$ExternalSyntheticLambda28(), new MaterialDynamicColors$$ExternalSyntheticLambda29(), false, new MaterialDynamicColors$$ExternalSyntheticLambda30(this), new MaterialDynamicColors$$ExternalSyntheticLambda31(this), new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onPrimaryFixedVariant() {
    return new DynamicColor("on_primary_fixed_variant", new MaterialDynamicColors$$ExternalSyntheticLambda122(), new MaterialDynamicColors$$ExternalSyntheticLambda123(), false, new MaterialDynamicColors$$ExternalSyntheticLambda124(this), new MaterialDynamicColors$$ExternalSyntheticLambda125(this), new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor onSecondary() {
    return new DynamicColor("on_secondary", new MaterialDynamicColors$$ExternalSyntheticLambda1(), new MaterialDynamicColors$$ExternalSyntheticLambda2(), false, new MaterialDynamicColors$$ExternalSyntheticLambda3(this), null, new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onSecondaryContainer() {
    return new DynamicColor("on_secondary_container", new MaterialDynamicColors$$ExternalSyntheticLambda25(), new MaterialDynamicColors$$ExternalSyntheticLambda26(this), false, new MaterialDynamicColors$$ExternalSyntheticLambda27(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor onSecondaryFixed() {
    return new DynamicColor("on_secondary_fixed", new MaterialDynamicColors$$ExternalSyntheticLambda14(), new MaterialDynamicColors$$ExternalSyntheticLambda15(), false, new MaterialDynamicColors$$ExternalSyntheticLambda16(this), new MaterialDynamicColors$$ExternalSyntheticLambda17(this), new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onSecondaryFixedVariant() {
    return new DynamicColor("on_secondary_fixed_variant", new MaterialDynamicColors$$ExternalSyntheticLambda62(), new MaterialDynamicColors$$ExternalSyntheticLambda63(), false, new MaterialDynamicColors$$ExternalSyntheticLambda64(this), new MaterialDynamicColors$$ExternalSyntheticLambda65(this), new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor onSurface() {
    return new DynamicColor("on_surface", new MaterialDynamicColors$$ExternalSyntheticLambda140(), new MaterialDynamicColors$$ExternalSyntheticLambda151(), false, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onSurfaceVariant() {
    return new DynamicColor("on_surface_variant", new MaterialDynamicColors$$ExternalSyntheticLambda40(), new MaterialDynamicColors$$ExternalSyntheticLambda41(), false, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor onTertiary() {
    return new DynamicColor("on_tertiary", new MaterialDynamicColors$$ExternalSyntheticLambda107(), new MaterialDynamicColors$$ExternalSyntheticLambda118(), false, new MaterialDynamicColors$$ExternalSyntheticLambda129(this), null, new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onTertiaryContainer() {
    return new DynamicColor("on_tertiary_container", new MaterialDynamicColors$$ExternalSyntheticLambda21(), new MaterialDynamicColors$$ExternalSyntheticLambda23(this), false, new MaterialDynamicColors$$ExternalSyntheticLambda24(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor onTertiaryFixed() {
    return new DynamicColor("on_tertiary_fixed", new MaterialDynamicColors$$ExternalSyntheticLambda87(), new MaterialDynamicColors$$ExternalSyntheticLambda88(), false, new MaterialDynamicColors$$ExternalSyntheticLambda89(this), new MaterialDynamicColors$$ExternalSyntheticLambda90(this), new ContrastCurve(4.5D, 7.0D, 11.0D, 21.0D), null);
  }
  
  public DynamicColor onTertiaryFixedVariant() {
    return new DynamicColor("on_tertiary_fixed_variant", new MaterialDynamicColors$$ExternalSyntheticLambda75(), new MaterialDynamicColors$$ExternalSyntheticLambda76(), false, new MaterialDynamicColors$$ExternalSyntheticLambda77(this), new MaterialDynamicColors$$ExternalSyntheticLambda78(this), new ContrastCurve(3.0D, 4.5D, 7.0D, 11.0D), null);
  }
  
  public DynamicColor outline() {
    return new DynamicColor("outline", new MaterialDynamicColors$$ExternalSyntheticLambda9(), new MaterialDynamicColors$$ExternalSyntheticLambda10(), false, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.5D, 3.0D, 4.5D, 7.0D), null);
  }
  
  public DynamicColor outlineVariant() {
    return new DynamicColor("outline_variant", new MaterialDynamicColors$$ExternalSyntheticLambda108(), new MaterialDynamicColors$$ExternalSyntheticLambda109(), false, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), null);
  }
  
  public DynamicColor primary() {
    return new DynamicColor("primary", new MaterialDynamicColors$$ExternalSyntheticLambda57(), new MaterialDynamicColors$$ExternalSyntheticLambda58(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 7.0D), new MaterialDynamicColors$$ExternalSyntheticLambda59(this));
  }
  
  public DynamicColor primaryContainer() {
    return new DynamicColor("primary_container", new MaterialDynamicColors$$ExternalSyntheticLambda97(), new MaterialDynamicColors$$ExternalSyntheticLambda98(this), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda99(this));
  }
  
  public DynamicColor primaryFixed() {
    return new DynamicColor("primary_fixed", new MaterialDynamicColors$$ExternalSyntheticLambda153(), new MaterialDynamicColors$$ExternalSyntheticLambda154(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda155(this));
  }
  
  public DynamicColor primaryFixedDim() {
    return new DynamicColor("primary_fixed_dim", new MaterialDynamicColors$$ExternalSyntheticLambda156(), new MaterialDynamicColors$$ExternalSyntheticLambda157(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda158(this));
  }
  
  public DynamicColor primaryPaletteKeyColor() {
    return DynamicColor.fromPalette("primary_palette_key_color", new MaterialDynamicColors$$ExternalSyntheticLambda72(), new MaterialDynamicColors$$ExternalSyntheticLambda73());
  }
  
  public DynamicColor scrim() {
    return new DynamicColor("scrim", new MaterialDynamicColors$$ExternalSyntheticLambda60(), new MaterialDynamicColors$$ExternalSyntheticLambda61(), false, null, null, null, null);
  }
  
  public DynamicColor secondary() {
    return new DynamicColor("secondary", new MaterialDynamicColors$$ExternalSyntheticLambda4(), new MaterialDynamicColors$$ExternalSyntheticLambda5(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 7.0D), new MaterialDynamicColors$$ExternalSyntheticLambda6(this));
  }
  
  public DynamicColor secondaryContainer() {
    return new DynamicColor("secondary_container", new MaterialDynamicColors$$ExternalSyntheticLambda83(), new MaterialDynamicColors$$ExternalSyntheticLambda84(this), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda86(this));
  }
  
  public DynamicColor secondaryFixed() {
    return new DynamicColor("secondary_fixed", new MaterialDynamicColors$$ExternalSyntheticLambda119(), new MaterialDynamicColors$$ExternalSyntheticLambda120(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda121(this));
  }
  
  public DynamicColor secondaryFixedDim() {
    return new DynamicColor("secondary_fixed_dim", new MaterialDynamicColors$$ExternalSyntheticLambda138(), new MaterialDynamicColors$$ExternalSyntheticLambda139(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda141(this));
  }
  
  public DynamicColor secondaryPaletteKeyColor() {
    return DynamicColor.fromPalette("secondary_palette_key_color", new MaterialDynamicColors$$ExternalSyntheticLambda79(), new MaterialDynamicColors$$ExternalSyntheticLambda80());
  }
  
  public DynamicColor shadow() {
    return new DynamicColor("shadow", new MaterialDynamicColors$$ExternalSyntheticLambda148(), new MaterialDynamicColors$$ExternalSyntheticLambda149(), false, null, null, null, null);
  }
  
  public DynamicColor surface() {
    return new DynamicColor("surface", new MaterialDynamicColors$$ExternalSyntheticLambda0(), new MaterialDynamicColors$$ExternalSyntheticLambda74(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceBright() {
    return new DynamicColor("surface_bright", new MaterialDynamicColors$$ExternalSyntheticLambda110(), new MaterialDynamicColors$$ExternalSyntheticLambda111(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceContainer() {
    return new DynamicColor("surface_container", new MaterialDynamicColors$$ExternalSyntheticLambda38(), new MaterialDynamicColors$$ExternalSyntheticLambda39(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceContainerHigh() {
    return new DynamicColor("surface_container_high", new MaterialDynamicColors$$ExternalSyntheticLambda102(), new MaterialDynamicColors$$ExternalSyntheticLambda103(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceContainerHighest() {
    return new DynamicColor("surface_container_highest", new MaterialDynamicColors$$ExternalSyntheticLambda150(), new MaterialDynamicColors$$ExternalSyntheticLambda152(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceContainerLow() {
    return new DynamicColor("surface_container_low", new MaterialDynamicColors$$ExternalSyntheticLambda81(), new MaterialDynamicColors$$ExternalSyntheticLambda82(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceContainerLowest() {
    return new DynamicColor("surface_container_lowest", new MaterialDynamicColors$$ExternalSyntheticLambda7(), new MaterialDynamicColors$$ExternalSyntheticLambda8(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceDim() {
    return new DynamicColor("surface_dim", new MaterialDynamicColors$$ExternalSyntheticLambda33(), new MaterialDynamicColors$$ExternalSyntheticLambda44(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceTint() {
    return new DynamicColor("surface_tint", new MaterialDynamicColors$$ExternalSyntheticLambda12(), new MaterialDynamicColors$$ExternalSyntheticLambda13(), true, null, null, null, null);
  }
  
  public DynamicColor surfaceVariant() {
    return new DynamicColor("surface_variant", new MaterialDynamicColors$$ExternalSyntheticLambda142(), new MaterialDynamicColors$$ExternalSyntheticLambda143(), true, null, null, null, null);
  }
  
  public DynamicColor tertiary() {
    return new DynamicColor("tertiary", new MaterialDynamicColors$$ExternalSyntheticLambda67(), new MaterialDynamicColors$$ExternalSyntheticLambda68(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(3.0D, 4.5D, 7.0D, 7.0D), new MaterialDynamicColors$$ExternalSyntheticLambda69(this));
  }
  
  public DynamicColor tertiaryContainer() {
    return new DynamicColor("tertiary_container", new MaterialDynamicColors$$ExternalSyntheticLambda159(), new MaterialDynamicColors$$ExternalSyntheticLambda160(this), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda161(this));
  }
  
  public DynamicColor tertiaryFixed() {
    return new DynamicColor("tertiary_fixed", new MaterialDynamicColors$$ExternalSyntheticLambda53(), new MaterialDynamicColors$$ExternalSyntheticLambda54(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda56(this));
  }
  
  public DynamicColor tertiaryFixedDim() {
    return new DynamicColor("tertiary_fixed_dim", new MaterialDynamicColors$$ExternalSyntheticLambda126(), new MaterialDynamicColors$$ExternalSyntheticLambda127(), true, new MaterialDynamicColors$$ExternalSyntheticLambda162(this), null, new ContrastCurve(1.0D, 1.0D, 3.0D, 4.5D), new MaterialDynamicColors$$ExternalSyntheticLambda128(this));
  }
  
  public DynamicColor tertiaryPaletteKeyColor() {
    return DynamicColor.fromPalette("tertiary_palette_key_color", new MaterialDynamicColors$$ExternalSyntheticLambda91(), new MaterialDynamicColors$$ExternalSyntheticLambda92());
  }
  
  public DynamicColor textHintInverse() {
    return DynamicColor.fromPalette("text_hint_inverse", new MaterialDynamicColors$$ExternalSyntheticLambda146(), new MaterialDynamicColors$$ExternalSyntheticLambda147());
  }
  
  public DynamicColor textPrimaryInverse() {
    return DynamicColor.fromPalette("text_primary_inverse", new MaterialDynamicColors$$ExternalSyntheticLambda36(), new MaterialDynamicColors$$ExternalSyntheticLambda37());
  }
  
  public DynamicColor textPrimaryInverseDisableOnly() {
    return DynamicColor.fromPalette("text_primary_inverse_disable_only", new MaterialDynamicColors$$ExternalSyntheticLambda133(), new MaterialDynamicColors$$ExternalSyntheticLambda134());
  }
  
  public DynamicColor textSecondaryAndTertiaryInverse() {
    return DynamicColor.fromPalette("text_secondary_and_tertiary_inverse", new MaterialDynamicColors$$ExternalSyntheticLambda48(), new MaterialDynamicColors$$ExternalSyntheticLambda49());
  }
  
  public DynamicColor textSecondaryAndTertiaryInverseDisabled() {
    return DynamicColor.fromPalette("text_secondary_and_tertiary_inverse_disabled", new MaterialDynamicColors$$ExternalSyntheticLambda85(), new MaterialDynamicColors$$ExternalSyntheticLambda96());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\MaterialDynamicColors.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */