package com.google.android.material.color;

import android.content.Context;
import android.os.Build;
import java.util.Map;

public interface ColorResourcesOverride {
  static ColorResourcesOverride getInstance() {
    return (30 <= Build.VERSION.SDK_INT && Build.VERSION.SDK_INT <= 33) ? ResourcesLoaderColorResourcesOverride.getInstance() : ((Build.VERSION.SDK_INT >= 34) ? ResourcesLoaderColorResourcesOverride.getInstance() : null);
  }
  
  boolean applyIfPossible(Context paramContext, Map<Integer, Integer> paramMap);
  
  Context wrapContextIfPossible(Context paramContext, Map<Integer, Integer> paramMap);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ColorResourcesOverride.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */