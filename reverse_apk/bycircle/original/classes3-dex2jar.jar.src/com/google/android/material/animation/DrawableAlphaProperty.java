package com.google.android.material.animation;

import android.graphics.drawable.Drawable;
import android.util.Property;

public class DrawableAlphaProperty extends Property<Drawable, Integer> {
  public static final Property<Drawable, Integer> DRAWABLE_ALPHA_COMPAT = new DrawableAlphaProperty();
  
  private DrawableAlphaProperty() {
    super(Integer.class, "drawableAlphaCompat");
  }
  
  public Integer get(Drawable paramDrawable) {
    return Integer.valueOf(paramDrawable.getAlpha());
  }
  
  public void set(Drawable paramDrawable, Integer paramInteger) {
    paramDrawable.setAlpha(paramInteger.intValue());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\animation\DrawableAlphaProperty.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */