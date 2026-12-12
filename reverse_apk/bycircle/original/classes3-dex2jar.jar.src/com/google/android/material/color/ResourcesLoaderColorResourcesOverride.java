package com.google.android.material.color;

import android.content.Context;
import android.content.res.Configuration;
import android.view.ContextThemeWrapper;
import com.google.android.material.R;
import java.util.Map;

class ResourcesLoaderColorResourcesOverride implements ColorResourcesOverride {
  private ResourcesLoaderColorResourcesOverride() {}
  
  static ColorResourcesOverride getInstance() {
    return ResourcesLoaderColorResourcesOverrideSingleton.INSTANCE;
  }
  
  public boolean applyIfPossible(Context paramContext, Map<Integer, Integer> paramMap) {
    if (ResourcesLoaderUtils.addResourcesLoaderToContext(paramContext, paramMap)) {
      ThemeUtils.applyThemeOverlay(paramContext, R.style.ThemeOverlay_Material3_PersonalizedColors);
      return true;
    } 
    return false;
  }
  
  public Context wrapContextIfPossible(Context paramContext, Map<Integer, Integer> paramMap) {
    ContextThemeWrapper contextThemeWrapper1;
    ContextThemeWrapper contextThemeWrapper2 = new ContextThemeWrapper(paramContext, R.style.ThemeOverlay_Material3_PersonalizedColors);
    contextThemeWrapper2.applyOverrideConfiguration(new Configuration());
    if (ResourcesLoaderUtils.addResourcesLoaderToContext((Context)contextThemeWrapper2, paramMap))
      contextThemeWrapper1 = contextThemeWrapper2; 
    return (Context)contextThemeWrapper1;
  }
  
  private static class ResourcesLoaderColorResourcesOverrideSingleton {
    private static final ResourcesLoaderColorResourcesOverride INSTANCE = new ResourcesLoaderColorResourcesOverride();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ResourcesLoaderColorResourcesOverride.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */