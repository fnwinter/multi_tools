package com.bumptech.glide.load;

public enum PreferredColorSpace {
  DISPLAY_P3, SRGB;
  
  private static final PreferredColorSpace[] $VALUES;
  
  static {
    PreferredColorSpace preferredColorSpace1 = new PreferredColorSpace("SRGB", 0);
    SRGB = preferredColorSpace1;
    PreferredColorSpace preferredColorSpace2 = new PreferredColorSpace("DISPLAY_P3", 1);
    DISPLAY_P3 = preferredColorSpace2;
    $VALUES = new PreferredColorSpace[] { preferredColorSpace1, preferredColorSpace2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\PreferredColorSpace.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */