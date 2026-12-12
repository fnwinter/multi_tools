package com.google.android.material.color;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.os.Build;
import android.view.ContextThemeWrapper;
import androidx.core.content.ContextCompat;
import com.google.android.material.R;
import java.util.HashMap;
import java.util.Map;

public class HarmonizedColors {
  private static final String TAG = "HarmonizedColors";
  
  private static void addHarmonizedColorAttributesToReplacementMap(Map<Integer, Integer> paramMap, TypedArray paramTypedArray1, TypedArray paramTypedArray2, int paramInt) {
    if (paramTypedArray2 == null)
      paramTypedArray2 = paramTypedArray1; 
    for (byte b = 0; b < paramTypedArray1.getIndexCount(); b++) {
      int i = paramTypedArray2.getResourceId(b, 0);
      if (i != 0 && paramTypedArray1.hasValue(b) && ResourcesLoaderUtils.isColorResource(paramTypedArray1.getType(b)))
        paramMap.put(Integer.valueOf(i), Integer.valueOf(MaterialColors.harmonize(paramTypedArray1.getColor(b, 0), paramInt))); 
    } 
  }
  
  public static void applyToContextIfAvailable(Context paramContext, HarmonizedColorsOptions paramHarmonizedColorsOptions) {
    if (!isHarmonizedColorAvailable())
      return; 
    Map<Integer, Integer> map = createHarmonizedColorReplacementMap(paramContext, paramHarmonizedColorsOptions);
    int i = paramHarmonizedColorsOptions.getThemeOverlayResourceId(0);
    if (ResourcesLoaderUtils.addResourcesLoaderToContext(paramContext, map) && i != 0)
      ThemeUtils.applyThemeOverlay(paramContext, i); 
  }
  
  private static Map<Integer, Integer> createHarmonizedColorReplacementMap(Context paramContext, HarmonizedColorsOptions paramHarmonizedColorsOptions) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    int i = MaterialColors.getColor(paramContext, paramHarmonizedColorsOptions.getColorAttributeToHarmonizeWith(), TAG);
    for (int j : paramHarmonizedColorsOptions.getColorResourceIds())
      hashMap.put(Integer.valueOf(j), Integer.valueOf(MaterialColors.harmonize(ContextCompat.getColor(paramContext, j), i))); 
    HarmonizedColorAttributes harmonizedColorAttributes = paramHarmonizedColorsOptions.getColorAttributes();
    if (harmonizedColorAttributes != null) {
      int[] arrayOfInt = harmonizedColorAttributes.getAttributes();
      if (arrayOfInt.length > 0) {
        int j = harmonizedColorAttributes.getThemeOverlay();
        TypedArray typedArray = paramContext.obtainStyledAttributes(arrayOfInt);
        if (j != 0) {
          TypedArray typedArray1 = (new ContextThemeWrapper(paramContext, j)).obtainStyledAttributes(arrayOfInt);
        } else {
          paramContext = null;
        } 
        addHarmonizedColorAttributesToReplacementMap((Map)hashMap, typedArray, (TypedArray)paramContext, i);
        typedArray.recycle();
        if (paramContext != null)
          paramContext.recycle(); 
      } 
    } 
    return (Map)hashMap;
  }
  
  public static boolean isHarmonizedColorAvailable() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 30) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static Context wrapContextIfAvailable(Context paramContext, HarmonizedColorsOptions paramHarmonizedColorsOptions) {
    ContextThemeWrapper contextThemeWrapper1;
    if (!isHarmonizedColorAvailable())
      return paramContext; 
    Map<Integer, Integer> map = createHarmonizedColorReplacementMap(paramContext, paramHarmonizedColorsOptions);
    ContextThemeWrapper contextThemeWrapper2 = new ContextThemeWrapper(paramContext, paramHarmonizedColorsOptions.getThemeOverlayResourceId(R.style.ThemeOverlay_Material3_HarmonizedColors_Empty));
    contextThemeWrapper2.applyOverrideConfiguration(new Configuration());
    if (ResourcesLoaderUtils.addResourcesLoaderToContext((Context)contextThemeWrapper2, map))
      contextThemeWrapper1 = contextThemeWrapper2; 
    return (Context)contextThemeWrapper1;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\HarmonizedColors.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */