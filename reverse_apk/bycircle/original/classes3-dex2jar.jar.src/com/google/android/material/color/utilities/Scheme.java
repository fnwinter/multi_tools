package com.google.android.material.color.utilities;

import com.google.errorprone.annotations.CheckReturnValue;

@CheckReturnValue
@Deprecated
public class Scheme {
  private int background;
  
  private int error;
  
  private int errorContainer;
  
  private int inverseOnSurface;
  
  private int inversePrimary;
  
  private int inverseSurface;
  
  private int onBackground;
  
  private int onError;
  
  private int onErrorContainer;
  
  private int onPrimary;
  
  private int onPrimaryContainer;
  
  private int onSecondary;
  
  private int onSecondaryContainer;
  
  private int onSurface;
  
  private int onSurfaceVariant;
  
  private int onTertiary;
  
  private int onTertiaryContainer;
  
  private int outline;
  
  private int outlineVariant;
  
  private int primary;
  
  private int primaryContainer;
  
  private int scrim;
  
  private int secondary;
  
  private int secondaryContainer;
  
  private int shadow;
  
  private int surface;
  
  private int surfaceVariant;
  
  private int tertiary;
  
  private int tertiaryContainer;
  
  public Scheme() {}
  
  public Scheme(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6, int paramInt7, int paramInt8, int paramInt9, int paramInt10, int paramInt11, int paramInt12, int paramInt13, int paramInt14, int paramInt15, int paramInt16, int paramInt17, int paramInt18, int paramInt19, int paramInt20, int paramInt21, int paramInt22, int paramInt23, int paramInt24, int paramInt25, int paramInt26, int paramInt27, int paramInt28, int paramInt29) {
    this.primary = paramInt1;
    this.onPrimary = paramInt2;
    this.primaryContainer = paramInt3;
    this.onPrimaryContainer = paramInt4;
    this.secondary = paramInt5;
    this.onSecondary = paramInt6;
    this.secondaryContainer = paramInt7;
    this.onSecondaryContainer = paramInt8;
    this.tertiary = paramInt9;
    this.onTertiary = paramInt10;
    this.tertiaryContainer = paramInt11;
    this.onTertiaryContainer = paramInt12;
    this.error = paramInt13;
    this.onError = paramInt14;
    this.errorContainer = paramInt15;
    this.onErrorContainer = paramInt16;
    this.background = paramInt17;
    this.onBackground = paramInt18;
    this.surface = paramInt19;
    this.onSurface = paramInt20;
    this.surfaceVariant = paramInt21;
    this.onSurfaceVariant = paramInt22;
    this.outline = paramInt23;
    this.outlineVariant = paramInt24;
    this.shadow = paramInt25;
    this.scrim = paramInt26;
    this.inverseSurface = paramInt27;
    this.inverseOnSurface = paramInt28;
    this.inversePrimary = paramInt29;
  }
  
  public static Scheme dark(int paramInt) {
    return darkFromCorePalette(CorePalette.of(paramInt));
  }
  
  public static Scheme darkContent(int paramInt) {
    return darkFromCorePalette(CorePalette.contentOf(paramInt));
  }
  
  private static Scheme darkFromCorePalette(CorePalette paramCorePalette) {
    return (new Scheme()).withPrimary(paramCorePalette.a1.tone(80)).withOnPrimary(paramCorePalette.a1.tone(20)).withPrimaryContainer(paramCorePalette.a1.tone(30)).withOnPrimaryContainer(paramCorePalette.a1.tone(90)).withSecondary(paramCorePalette.a2.tone(80)).withOnSecondary(paramCorePalette.a2.tone(20)).withSecondaryContainer(paramCorePalette.a2.tone(30)).withOnSecondaryContainer(paramCorePalette.a2.tone(90)).withTertiary(paramCorePalette.a3.tone(80)).withOnTertiary(paramCorePalette.a3.tone(20)).withTertiaryContainer(paramCorePalette.a3.tone(30)).withOnTertiaryContainer(paramCorePalette.a3.tone(90)).withError(paramCorePalette.error.tone(80)).withOnError(paramCorePalette.error.tone(20)).withErrorContainer(paramCorePalette.error.tone(30)).withOnErrorContainer(paramCorePalette.error.tone(80)).withBackground(paramCorePalette.n1.tone(10)).withOnBackground(paramCorePalette.n1.tone(90)).withSurface(paramCorePalette.n1.tone(10)).withOnSurface(paramCorePalette.n1.tone(90)).withSurfaceVariant(paramCorePalette.n2.tone(30)).withOnSurfaceVariant(paramCorePalette.n2.tone(80)).withOutline(paramCorePalette.n2.tone(60)).withOutlineVariant(paramCorePalette.n2.tone(30)).withShadow(paramCorePalette.n1.tone(0)).withScrim(paramCorePalette.n1.tone(0)).withInverseSurface(paramCorePalette.n1.tone(90)).withInverseOnSurface(paramCorePalette.n1.tone(20)).withInversePrimary(paramCorePalette.a1.tone(40));
  }
  
  public static Scheme light(int paramInt) {
    return lightFromCorePalette(CorePalette.of(paramInt));
  }
  
  public static Scheme lightContent(int paramInt) {
    return lightFromCorePalette(CorePalette.contentOf(paramInt));
  }
  
  private static Scheme lightFromCorePalette(CorePalette paramCorePalette) {
    return (new Scheme()).withPrimary(paramCorePalette.a1.tone(40)).withOnPrimary(paramCorePalette.a1.tone(100)).withPrimaryContainer(paramCorePalette.a1.tone(90)).withOnPrimaryContainer(paramCorePalette.a1.tone(10)).withSecondary(paramCorePalette.a2.tone(40)).withOnSecondary(paramCorePalette.a2.tone(100)).withSecondaryContainer(paramCorePalette.a2.tone(90)).withOnSecondaryContainer(paramCorePalette.a2.tone(10)).withTertiary(paramCorePalette.a3.tone(40)).withOnTertiary(paramCorePalette.a3.tone(100)).withTertiaryContainer(paramCorePalette.a3.tone(90)).withOnTertiaryContainer(paramCorePalette.a3.tone(10)).withError(paramCorePalette.error.tone(40)).withOnError(paramCorePalette.error.tone(100)).withErrorContainer(paramCorePalette.error.tone(90)).withOnErrorContainer(paramCorePalette.error.tone(10)).withBackground(paramCorePalette.n1.tone(99)).withOnBackground(paramCorePalette.n1.tone(10)).withSurface(paramCorePalette.n1.tone(99)).withOnSurface(paramCorePalette.n1.tone(10)).withSurfaceVariant(paramCorePalette.n2.tone(90)).withOnSurfaceVariant(paramCorePalette.n2.tone(30)).withOutline(paramCorePalette.n2.tone(50)).withOutlineVariant(paramCorePalette.n2.tone(80)).withShadow(paramCorePalette.n1.tone(0)).withScrim(paramCorePalette.n1.tone(0)).withInverseSurface(paramCorePalette.n1.tone(20)).withInverseOnSurface(paramCorePalette.n1.tone(95)).withInversePrimary(paramCorePalette.a1.tone(80));
  }
  
  public boolean equals(Object paramObject) {
    if (this == paramObject)
      return true; 
    if (!(paramObject instanceof Scheme))
      return false; 
    paramObject = paramObject;
    return (this.primary != ((Scheme)paramObject).primary) ? false : ((this.onPrimary != ((Scheme)paramObject).onPrimary) ? false : ((this.primaryContainer != ((Scheme)paramObject).primaryContainer) ? false : ((this.onPrimaryContainer != ((Scheme)paramObject).onPrimaryContainer) ? false : ((this.secondary != ((Scheme)paramObject).secondary) ? false : ((this.onSecondary != ((Scheme)paramObject).onSecondary) ? false : ((this.secondaryContainer != ((Scheme)paramObject).secondaryContainer) ? false : ((this.onSecondaryContainer != ((Scheme)paramObject).onSecondaryContainer) ? false : ((this.tertiary != ((Scheme)paramObject).tertiary) ? false : ((this.onTertiary != ((Scheme)paramObject).onTertiary) ? false : ((this.tertiaryContainer != ((Scheme)paramObject).tertiaryContainer) ? false : ((this.onTertiaryContainer != ((Scheme)paramObject).onTertiaryContainer) ? false : ((this.error != ((Scheme)paramObject).error) ? false : ((this.onError != ((Scheme)paramObject).onError) ? false : ((this.errorContainer != ((Scheme)paramObject).errorContainer) ? false : ((this.onErrorContainer != ((Scheme)paramObject).onErrorContainer) ? false : ((this.background != ((Scheme)paramObject).background) ? false : ((this.onBackground != ((Scheme)paramObject).onBackground) ? false : ((this.surface != ((Scheme)paramObject).surface) ? false : ((this.onSurface != ((Scheme)paramObject).onSurface) ? false : ((this.surfaceVariant != ((Scheme)paramObject).surfaceVariant) ? false : ((this.onSurfaceVariant != ((Scheme)paramObject).onSurfaceVariant) ? false : ((this.outline != ((Scheme)paramObject).outline) ? false : ((this.outlineVariant != ((Scheme)paramObject).outlineVariant) ? false : ((this.shadow != ((Scheme)paramObject).shadow) ? false : ((this.scrim != ((Scheme)paramObject).scrim) ? false : ((this.inverseSurface != ((Scheme)paramObject).inverseSurface) ? false : ((this.inverseOnSurface != ((Scheme)paramObject).inverseOnSurface) ? false : (!(this.inversePrimary != ((Scheme)paramObject).inversePrimary)))))))))))))))))))))))))))));
  }
  
  public int getBackground() {
    return this.background;
  }
  
  public int getError() {
    return this.error;
  }
  
  public int getErrorContainer() {
    return this.errorContainer;
  }
  
  public int getInverseOnSurface() {
    return this.inverseOnSurface;
  }
  
  public int getInversePrimary() {
    return this.inversePrimary;
  }
  
  public int getInverseSurface() {
    return this.inverseSurface;
  }
  
  public int getOnBackground() {
    return this.onBackground;
  }
  
  public int getOnError() {
    return this.onError;
  }
  
  public int getOnErrorContainer() {
    return this.onErrorContainer;
  }
  
  public int getOnPrimary() {
    return this.onPrimary;
  }
  
  public int getOnPrimaryContainer() {
    return this.onPrimaryContainer;
  }
  
  public int getOnSecondary() {
    return this.onSecondary;
  }
  
  public int getOnSecondaryContainer() {
    return this.onSecondaryContainer;
  }
  
  public int getOnSurface() {
    return this.onSurface;
  }
  
  public int getOnSurfaceVariant() {
    return this.onSurfaceVariant;
  }
  
  public int getOnTertiary() {
    return this.onTertiary;
  }
  
  public int getOnTertiaryContainer() {
    return this.onTertiaryContainer;
  }
  
  public int getOutline() {
    return this.outline;
  }
  
  public int getOutlineVariant() {
    return this.outlineVariant;
  }
  
  public int getPrimary() {
    return this.primary;
  }
  
  public int getPrimaryContainer() {
    return this.primaryContainer;
  }
  
  public int getScrim() {
    return this.scrim;
  }
  
  public int getSecondary() {
    return this.secondary;
  }
  
  public int getSecondaryContainer() {
    return this.secondaryContainer;
  }
  
  public int getShadow() {
    return this.shadow;
  }
  
  public int getSurface() {
    return this.surface;
  }
  
  public int getSurfaceVariant() {
    return this.surfaceVariant;
  }
  
  public int getTertiary() {
    return this.tertiary;
  }
  
  public int getTertiaryContainer() {
    return this.tertiaryContainer;
  }
  
  public int hashCode() {
    return ((((((((((((((((((((((((((((System.identityHashCode(this) * 31 + this.primary) * 31 + this.onPrimary) * 31 + this.primaryContainer) * 31 + this.onPrimaryContainer) * 31 + this.secondary) * 31 + this.onSecondary) * 31 + this.secondaryContainer) * 31 + this.onSecondaryContainer) * 31 + this.tertiary) * 31 + this.onTertiary) * 31 + this.tertiaryContainer) * 31 + this.onTertiaryContainer) * 31 + this.error) * 31 + this.onError) * 31 + this.errorContainer) * 31 + this.onErrorContainer) * 31 + this.background) * 31 + this.onBackground) * 31 + this.surface) * 31 + this.onSurface) * 31 + this.surfaceVariant) * 31 + this.onSurfaceVariant) * 31 + this.outline) * 31 + this.outlineVariant) * 31 + this.shadow) * 31 + this.scrim) * 31 + this.inverseSurface) * 31 + this.inverseOnSurface) * 31 + this.inversePrimary;
  }
  
  public void setBackground(int paramInt) {
    this.background = paramInt;
  }
  
  public void setError(int paramInt) {
    this.error = paramInt;
  }
  
  public void setErrorContainer(int paramInt) {
    this.errorContainer = paramInt;
  }
  
  public void setInverseOnSurface(int paramInt) {
    this.inverseOnSurface = paramInt;
  }
  
  public void setInversePrimary(int paramInt) {
    this.inversePrimary = paramInt;
  }
  
  public void setInverseSurface(int paramInt) {
    this.inverseSurface = paramInt;
  }
  
  public void setOnBackground(int paramInt) {
    this.onBackground = paramInt;
  }
  
  public void setOnError(int paramInt) {
    this.onError = paramInt;
  }
  
  public void setOnErrorContainer(int paramInt) {
    this.onErrorContainer = paramInt;
  }
  
  public void setOnPrimary(int paramInt) {
    this.onPrimary = paramInt;
  }
  
  public void setOnPrimaryContainer(int paramInt) {
    this.onPrimaryContainer = paramInt;
  }
  
  public void setOnSecondary(int paramInt) {
    this.onSecondary = paramInt;
  }
  
  public void setOnSecondaryContainer(int paramInt) {
    this.onSecondaryContainer = paramInt;
  }
  
  public void setOnSurface(int paramInt) {
    this.onSurface = paramInt;
  }
  
  public void setOnSurfaceVariant(int paramInt) {
    this.onSurfaceVariant = paramInt;
  }
  
  public void setOnTertiary(int paramInt) {
    this.onTertiary = paramInt;
  }
  
  public void setOnTertiaryContainer(int paramInt) {
    this.onTertiaryContainer = paramInt;
  }
  
  public void setOutline(int paramInt) {
    this.outline = paramInt;
  }
  
  public void setOutlineVariant(int paramInt) {
    this.outlineVariant = paramInt;
  }
  
  public void setPrimary(int paramInt) {
    this.primary = paramInt;
  }
  
  public void setPrimaryContainer(int paramInt) {
    this.primaryContainer = paramInt;
  }
  
  public void setScrim(int paramInt) {
    this.scrim = paramInt;
  }
  
  public void setSecondary(int paramInt) {
    this.secondary = paramInt;
  }
  
  public void setSecondaryContainer(int paramInt) {
    this.secondaryContainer = paramInt;
  }
  
  public void setShadow(int paramInt) {
    this.shadow = paramInt;
  }
  
  public void setSurface(int paramInt) {
    this.surface = paramInt;
  }
  
  public void setSurfaceVariant(int paramInt) {
    this.surfaceVariant = paramInt;
  }
  
  public void setTertiary(int paramInt) {
    this.tertiary = paramInt;
  }
  
  public void setTertiaryContainer(int paramInt) {
    this.tertiaryContainer = paramInt;
  }
  
  public String toString() {
    return "Scheme{primary=" + this.primary + ", onPrimary=" + this.onPrimary + ", primaryContainer=" + this.primaryContainer + ", onPrimaryContainer=" + this.onPrimaryContainer + ", secondary=" + this.secondary + ", onSecondary=" + this.onSecondary + ", secondaryContainer=" + this.secondaryContainer + ", onSecondaryContainer=" + this.onSecondaryContainer + ", tertiary=" + this.tertiary + ", onTertiary=" + this.onTertiary + ", tertiaryContainer=" + this.tertiaryContainer + ", onTertiaryContainer=" + this.onTertiaryContainer + ", error=" + this.error + ", onError=" + this.onError + ", errorContainer=" + this.errorContainer + ", onErrorContainer=" + this.onErrorContainer + ", background=" + this.background + ", onBackground=" + this.onBackground + ", surface=" + this.surface + ", onSurface=" + this.onSurface + ", surfaceVariant=" + this.surfaceVariant + ", onSurfaceVariant=" + this.onSurfaceVariant + ", outline=" + this.outline + ", outlineVariant=" + this.outlineVariant + ", shadow=" + this.shadow + ", scrim=" + this.scrim + ", inverseSurface=" + this.inverseSurface + ", inverseOnSurface=" + this.inverseOnSurface + ", inversePrimary=" + this.inversePrimary + '}';
  }
  
  public Scheme withBackground(int paramInt) {
    this.background = paramInt;
    return this;
  }
  
  public Scheme withError(int paramInt) {
    this.error = paramInt;
    return this;
  }
  
  public Scheme withErrorContainer(int paramInt) {
    this.errorContainer = paramInt;
    return this;
  }
  
  public Scheme withInverseOnSurface(int paramInt) {
    this.inverseOnSurface = paramInt;
    return this;
  }
  
  public Scheme withInversePrimary(int paramInt) {
    this.inversePrimary = paramInt;
    return this;
  }
  
  public Scheme withInverseSurface(int paramInt) {
    this.inverseSurface = paramInt;
    return this;
  }
  
  public Scheme withOnBackground(int paramInt) {
    this.onBackground = paramInt;
    return this;
  }
  
  public Scheme withOnError(int paramInt) {
    this.onError = paramInt;
    return this;
  }
  
  public Scheme withOnErrorContainer(int paramInt) {
    this.onErrorContainer = paramInt;
    return this;
  }
  
  public Scheme withOnPrimary(int paramInt) {
    this.onPrimary = paramInt;
    return this;
  }
  
  public Scheme withOnPrimaryContainer(int paramInt) {
    this.onPrimaryContainer = paramInt;
    return this;
  }
  
  public Scheme withOnSecondary(int paramInt) {
    this.onSecondary = paramInt;
    return this;
  }
  
  public Scheme withOnSecondaryContainer(int paramInt) {
    this.onSecondaryContainer = paramInt;
    return this;
  }
  
  public Scheme withOnSurface(int paramInt) {
    this.onSurface = paramInt;
    return this;
  }
  
  public Scheme withOnSurfaceVariant(int paramInt) {
    this.onSurfaceVariant = paramInt;
    return this;
  }
  
  public Scheme withOnTertiary(int paramInt) {
    this.onTertiary = paramInt;
    return this;
  }
  
  public Scheme withOnTertiaryContainer(int paramInt) {
    this.onTertiaryContainer = paramInt;
    return this;
  }
  
  public Scheme withOutline(int paramInt) {
    this.outline = paramInt;
    return this;
  }
  
  public Scheme withOutlineVariant(int paramInt) {
    this.outlineVariant = paramInt;
    return this;
  }
  
  public Scheme withPrimary(int paramInt) {
    this.primary = paramInt;
    return this;
  }
  
  public Scheme withPrimaryContainer(int paramInt) {
    this.primaryContainer = paramInt;
    return this;
  }
  
  public Scheme withScrim(int paramInt) {
    this.scrim = paramInt;
    return this;
  }
  
  public Scheme withSecondary(int paramInt) {
    this.secondary = paramInt;
    return this;
  }
  
  public Scheme withSecondaryContainer(int paramInt) {
    this.secondaryContainer = paramInt;
    return this;
  }
  
  public Scheme withShadow(int paramInt) {
    this.shadow = paramInt;
    return this;
  }
  
  public Scheme withSurface(int paramInt) {
    this.surface = paramInt;
    return this;
  }
  
  public Scheme withSurfaceVariant(int paramInt) {
    this.surfaceVariant = paramInt;
    return this;
  }
  
  public Scheme withTertiary(int paramInt) {
    this.tertiary = paramInt;
    return this;
  }
  
  public Scheme withTertiaryContainer(int paramInt) {
    this.tertiaryContainer = paramInt;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\colo\\utilities\Scheme.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */