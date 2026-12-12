package com.google.android.material.color;

import androidx.appcompat.R;
import com.google.android.material.R;

public final class HarmonizedColorAttributes {
  private static final int[] HARMONIZED_MATERIAL_ATTRIBUTES = new int[] { R.attr.colorError, R.attr.colorOnError, R.attr.colorErrorContainer, R.attr.colorOnErrorContainer };
  
  private final int[] attributes;
  
  private final int themeOverlay;
  
  private HarmonizedColorAttributes(int[] paramArrayOfint, int paramInt) {
    if (paramInt == 0 || paramArrayOfint.length != 0) {
      this.attributes = paramArrayOfint;
      this.themeOverlay = paramInt;
      return;
    } 
    throw new IllegalArgumentException("Theme overlay should be used with the accompanying int[] attributes.");
  }
  
  public static HarmonizedColorAttributes create(int[] paramArrayOfint) {
    return new HarmonizedColorAttributes(paramArrayOfint, 0);
  }
  
  public static HarmonizedColorAttributes create(int[] paramArrayOfint, int paramInt) {
    return new HarmonizedColorAttributes(paramArrayOfint, paramInt);
  }
  
  public static HarmonizedColorAttributes createMaterialDefaults() {
    return create(HARMONIZED_MATERIAL_ATTRIBUTES, R.style.ThemeOverlay_Material3_HarmonizedColors);
  }
  
  public int[] getAttributes() {
    return this.attributes;
  }
  
  public int getThemeOverlay() {
    return this.themeOverlay;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\HarmonizedColorAttributes.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */