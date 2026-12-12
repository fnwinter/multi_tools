package com.google.android.material.color;

import android.content.Context;
import android.content.res.loader.ResourcesLoader;
import java.util.Map;

final class ResourcesLoaderUtils {
  static boolean addResourcesLoaderToContext(Context paramContext, Map<Integer, Integer> paramMap) {
    ResourcesLoader resourcesLoader = ColorResourcesLoaderCreator.create(paramContext, paramMap);
    if (resourcesLoader != null) {
      paramContext.getResources().addLoaders(new ResourcesLoader[] { resourcesLoader });
      return true;
    } 
    return false;
  }
  
  static boolean isColorResource(int paramInt) {
    boolean bool;
    if (28 <= paramInt && paramInt <= 31) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ResourcesLoaderUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */