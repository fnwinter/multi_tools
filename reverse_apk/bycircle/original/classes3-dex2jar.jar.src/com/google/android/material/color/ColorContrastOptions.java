package com.google.android.material.color;

public class ColorContrastOptions {
  private final int highContrastThemeOverlayResourceId;
  
  private final int mediumContrastThemeOverlayResourceId;
  
  private ColorContrastOptions(Builder paramBuilder) {
    this.mediumContrastThemeOverlayResourceId = paramBuilder.mediumContrastThemeOverlayResourceId;
    this.highContrastThemeOverlayResourceId = paramBuilder.highContrastThemeOverlayResourceId;
  }
  
  public int getHighContrastThemeOverlay() {
    return this.highContrastThemeOverlayResourceId;
  }
  
  public int getMediumContrastThemeOverlay() {
    return this.mediumContrastThemeOverlayResourceId;
  }
  
  public static class Builder {
    private int highContrastThemeOverlayResourceId;
    
    private int mediumContrastThemeOverlayResourceId;
    
    public ColorContrastOptions build() {
      return new ColorContrastOptions(this);
    }
    
    public Builder setHighContrastThemeOverlay(int param1Int) {
      this.highContrastThemeOverlayResourceId = param1Int;
      return this;
    }
    
    public Builder setMediumContrastThemeOverlay(int param1Int) {
      this.mediumContrastThemeOverlayResourceId = param1Int;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ColorContrastOptions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */