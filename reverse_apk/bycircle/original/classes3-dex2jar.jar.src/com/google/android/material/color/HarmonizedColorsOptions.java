package com.google.android.material.color;

import androidx.appcompat.R;

public class HarmonizedColorsOptions {
  private final int colorAttributeToHarmonizeWith;
  
  private final HarmonizedColorAttributes colorAttributes;
  
  private final int[] colorResourceIds;
  
  private HarmonizedColorsOptions(Builder paramBuilder) {
    this.colorResourceIds = paramBuilder.colorResourceIds;
    this.colorAttributes = paramBuilder.colorAttributes;
    this.colorAttributeToHarmonizeWith = paramBuilder.colorAttributeToHarmonizeWith;
  }
  
  public static HarmonizedColorsOptions createMaterialDefaults() {
    return (new Builder()).setColorAttributes(HarmonizedColorAttributes.createMaterialDefaults()).build();
  }
  
  public int getColorAttributeToHarmonizeWith() {
    return this.colorAttributeToHarmonizeWith;
  }
  
  public HarmonizedColorAttributes getColorAttributes() {
    return this.colorAttributes;
  }
  
  public int[] getColorResourceIds() {
    return this.colorResourceIds;
  }
  
  int getThemeOverlayResourceId(int paramInt) {
    HarmonizedColorAttributes harmonizedColorAttributes = this.colorAttributes;
    int i = paramInt;
    if (harmonizedColorAttributes != null) {
      i = paramInt;
      if (harmonizedColorAttributes.getThemeOverlay() != 0)
        i = this.colorAttributes.getThemeOverlay(); 
    } 
    return i;
  }
  
  public static class Builder {
    private int colorAttributeToHarmonizeWith = R.attr.colorPrimary;
    
    private HarmonizedColorAttributes colorAttributes;
    
    private int[] colorResourceIds = new int[0];
    
    public HarmonizedColorsOptions build() {
      return new HarmonizedColorsOptions(this);
    }
    
    public Builder setColorAttributeToHarmonizeWith(int param1Int) {
      this.colorAttributeToHarmonizeWith = param1Int;
      return this;
    }
    
    public Builder setColorAttributes(HarmonizedColorAttributes param1HarmonizedColorAttributes) {
      this.colorAttributes = param1HarmonizedColorAttributes;
      return this;
    }
    
    public Builder setColorResourceIds(int[] param1ArrayOfint) {
      this.colorResourceIds = param1ArrayOfint;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\HarmonizedColorsOptions.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */