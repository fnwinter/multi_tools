package com.google.android.material.resources;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.os.Build;
import androidx.core.math.MathUtils;

public class TypefaceUtils {
  public static Typeface maybeCopyWithFontWeightAdjustment(Context paramContext, Typeface paramTypeface) {
    return maybeCopyWithFontWeightAdjustment(paramContext.getResources().getConfiguration(), paramTypeface);
  }
  
  public static Typeface maybeCopyWithFontWeightAdjustment(Configuration paramConfiguration, Typeface paramTypeface) {
    return (Build.VERSION.SDK_INT >= 31 && paramConfiguration.fontWeightAdjustment != Integer.MAX_VALUE && paramConfiguration.fontWeightAdjustment != 0 && paramTypeface != null) ? Typeface.create(paramTypeface, MathUtils.clamp(paramTypeface.getWeight() + paramConfiguration.fontWeightAdjustment, 1, 1000), paramTypeface.isItalic()) : null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\resources\TypefaceUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */