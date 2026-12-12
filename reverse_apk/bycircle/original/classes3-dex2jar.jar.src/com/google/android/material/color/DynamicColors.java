package com.google.android.material.color;

import android.app.Activity;
import android.app.Application;
import android.app.UiModeManager;
import android.content.Context;
import android.content.res.TypedArray;
import android.os.Build;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import androidx.core.os.BuildCompat;
import com.google.android.material.R;
import com.google.android.material.color.utilities.DynamicScheme;
import com.google.android.material.color.utilities.Hct;
import com.google.android.material.color.utilities.SchemeContent;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

public class DynamicColors {
  private static final DeviceSupportCondition DEFAULT_DEVICE_SUPPORT_CONDITION;
  
  private static final Map<String, DeviceSupportCondition> DYNAMIC_COLOR_SUPPORTED_BRANDS;
  
  private static final Map<String, DeviceSupportCondition> DYNAMIC_COLOR_SUPPORTED_MANUFACTURERS;
  
  private static final int[] DYNAMIC_COLOR_THEME_OVERLAY_ATTRIBUTE = new int[] { R.attr.dynamicColorThemeOverlay };
  
  private static final DeviceSupportCondition SAMSUNG_DEVICE_SUPPORT_CONDITION;
  
  private static final String TAG;
  
  private static final int USE_DEFAULT_THEME_OVERLAY = 0;
  
  static {
    DeviceSupportCondition deviceSupportCondition1 = new DeviceSupportCondition() {
        public boolean isSupported() {
          return true;
        }
      };
    DEFAULT_DEVICE_SUPPORT_CONDITION = deviceSupportCondition1;
    DeviceSupportCondition deviceSupportCondition2 = new DeviceSupportCondition() {
        private Long version;
        
        public boolean isSupported() {
          Long long_ = this.version;
          boolean bool = false;
          if (long_ == null)
            try {
              Method method = Build.class.getDeclaredMethod("getLong", new Class[] { String.class });
              method.setAccessible(true);
              this.version = Long.valueOf(((Long)method.invoke(null, new Object[] { "ro.build.version.oneui" })).longValue());
            } catch (Exception exception) {
              this.version = Long.valueOf(-1L);
            }  
          if (this.version.longValue() >= 40100L)
            bool = true; 
          return bool;
        }
      };
    SAMSUNG_DEVICE_SUPPORT_CONDITION = deviceSupportCondition2;
    HashMap<Object, Object> hashMap2 = new HashMap<>();
    hashMap2.put("fcnt", deviceSupportCondition1);
    hashMap2.put("google", deviceSupportCondition1);
    hashMap2.put("hmd global", deviceSupportCondition1);
    hashMap2.put("infinix", deviceSupportCondition1);
    hashMap2.put("infinix mobility limited", deviceSupportCondition1);
    hashMap2.put("itel", deviceSupportCondition1);
    hashMap2.put("kyocera", deviceSupportCondition1);
    hashMap2.put("lenovo", deviceSupportCondition1);
    hashMap2.put("lge", deviceSupportCondition1);
    hashMap2.put("meizu", deviceSupportCondition1);
    hashMap2.put("motorola", deviceSupportCondition1);
    hashMap2.put("nothing", deviceSupportCondition1);
    hashMap2.put("oneplus", deviceSupportCondition1);
    hashMap2.put("oppo", deviceSupportCondition1);
    hashMap2.put("realme", deviceSupportCondition1);
    hashMap2.put("robolectric", deviceSupportCondition1);
    hashMap2.put("samsung", deviceSupportCondition2);
    hashMap2.put("sharp", deviceSupportCondition1);
    hashMap2.put("shift", deviceSupportCondition1);
    hashMap2.put("sony", deviceSupportCondition1);
    hashMap2.put("tcl", deviceSupportCondition1);
    hashMap2.put("tecno", deviceSupportCondition1);
    hashMap2.put("tecno mobile limited", deviceSupportCondition1);
    hashMap2.put("vivo", deviceSupportCondition1);
    hashMap2.put("wingtech", deviceSupportCondition1);
    hashMap2.put("xiaomi", deviceSupportCondition1);
    DYNAMIC_COLOR_SUPPORTED_MANUFACTURERS = Collections.unmodifiableMap(hashMap2);
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    hashMap1.put("asus", deviceSupportCondition1);
    hashMap1.put("jio", deviceSupportCondition1);
    DYNAMIC_COLOR_SUPPORTED_BRANDS = Collections.unmodifiableMap(hashMap1);
    TAG = "DynamicColors";
  }
  
  @Deprecated
  public static void applyIfAvailable(Activity paramActivity) {
    applyToActivityIfAvailable(paramActivity);
  }
  
  @Deprecated
  public static void applyIfAvailable(Activity paramActivity, int paramInt) {
    applyToActivityIfAvailable(paramActivity, (new DynamicColorsOptions.Builder()).setThemeOverlay(paramInt).build());
  }
  
  @Deprecated
  public static void applyIfAvailable(Activity paramActivity, Precondition paramPrecondition) {
    applyToActivityIfAvailable(paramActivity, (new DynamicColorsOptions.Builder()).setPrecondition(paramPrecondition).build());
  }
  
  public static void applyToActivitiesIfAvailable(Application paramApplication) {
    applyToActivitiesIfAvailable(paramApplication, (new DynamicColorsOptions.Builder()).build());
  }
  
  @Deprecated
  public static void applyToActivitiesIfAvailable(Application paramApplication, int paramInt) {
    applyToActivitiesIfAvailable(paramApplication, (new DynamicColorsOptions.Builder()).setThemeOverlay(paramInt).build());
  }
  
  @Deprecated
  public static void applyToActivitiesIfAvailable(Application paramApplication, int paramInt, Precondition paramPrecondition) {
    applyToActivitiesIfAvailable(paramApplication, (new DynamicColorsOptions.Builder()).setThemeOverlay(paramInt).setPrecondition(paramPrecondition).build());
  }
  
  @Deprecated
  public static void applyToActivitiesIfAvailable(Application paramApplication, Precondition paramPrecondition) {
    applyToActivitiesIfAvailable(paramApplication, (new DynamicColorsOptions.Builder()).setPrecondition(paramPrecondition).build());
  }
  
  public static void applyToActivitiesIfAvailable(Application paramApplication, DynamicColorsOptions paramDynamicColorsOptions) {
    paramApplication.registerActivityLifecycleCallbacks(new DynamicColorsActivityLifecycleCallbacks(paramDynamicColorsOptions));
  }
  
  public static void applyToActivityIfAvailable(Activity paramActivity) {
    applyToActivityIfAvailable(paramActivity, (new DynamicColorsOptions.Builder()).build());
  }
  
  public static void applyToActivityIfAvailable(Activity paramActivity, DynamicColorsOptions paramDynamicColorsOptions) {
    boolean bool;
    if (!isDynamicColorAvailable())
      return; 
    if (paramDynamicColorsOptions.getContentBasedSeedColor() == null) {
      if (paramDynamicColorsOptions.getThemeOverlay() == 0) {
        bool = getDefaultThemeOverlay((Context)paramActivity, DYNAMIC_COLOR_THEME_OVERLAY_ATTRIBUTE);
      } else {
        bool = paramDynamicColorsOptions.getThemeOverlay();
      } 
    } else {
      bool = false;
    } 
    if (paramDynamicColorsOptions.getPrecondition().shouldApplyDynamicColors(paramActivity, bool)) {
      if (paramDynamicColorsOptions.getContentBasedSeedColor() != null) {
        SchemeContent schemeContent = new SchemeContent(Hct.fromInt(paramDynamicColorsOptions.getContentBasedSeedColor().intValue()), MaterialColors.isLightTheme((Context)paramActivity) ^ true, getSystemContrast((Context)paramActivity));
        ColorResourcesOverride colorResourcesOverride = ColorResourcesOverride.getInstance();
        if (colorResourcesOverride == null)
          return; 
        if (!colorResourcesOverride.applyIfPossible((Context)paramActivity, MaterialColorUtilitiesHelper.createColorResourcesIdsToColorValues((DynamicScheme)schemeContent)))
          return; 
      } else {
        ThemeUtils.applyThemeOverlay((Context)paramActivity, bool);
      } 
      paramDynamicColorsOptions.getOnAppliedCallback().onApplied(paramActivity);
    } 
  }
  
  private static int getDefaultThemeOverlay(Context paramContext, int[] paramArrayOfint) {
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramArrayOfint);
    int i = typedArray.getResourceId(0, 0);
    typedArray.recycle();
    return i;
  }
  
  private static float getSystemContrast(Context paramContext) {
    UiModeManager uiModeManager = (UiModeManager)paramContext.getSystemService("uimode");
    return (uiModeManager == null || Build.VERSION.SDK_INT < 34) ? 0.0F : uiModeManager.getContrast();
  }
  
  public static boolean isDynamicColorAvailable() {
    int i = Build.VERSION.SDK_INT;
    boolean bool2 = false;
    if (i < 31)
      return false; 
    if (BuildCompat.isAtLeastT())
      return true; 
    DeviceSupportCondition deviceSupportCondition2 = DYNAMIC_COLOR_SUPPORTED_MANUFACTURERS.get(Build.MANUFACTURER.toLowerCase(Locale.ROOT));
    DeviceSupportCondition deviceSupportCondition1 = deviceSupportCondition2;
    if (deviceSupportCondition2 == null)
      deviceSupportCondition1 = DYNAMIC_COLOR_SUPPORTED_BRANDS.get(Build.BRAND.toLowerCase(Locale.ROOT)); 
    boolean bool1 = bool2;
    if (deviceSupportCondition1 != null) {
      bool1 = bool2;
      if (deviceSupportCondition1.isSupported())
        bool1 = true; 
    } 
    return bool1;
  }
  
  public static Context wrapContextIfAvailable(Context paramContext) {
    return wrapContextIfAvailable(paramContext, 0);
  }
  
  public static Context wrapContextIfAvailable(Context paramContext, int paramInt) {
    return wrapContextIfAvailable(paramContext, (new DynamicColorsOptions.Builder()).setThemeOverlay(paramInt).build());
  }
  
  public static Context wrapContextIfAvailable(Context paramContext, DynamicColorsOptions paramDynamicColorsOptions) {
    if (!isDynamicColorAvailable())
      return paramContext; 
    int j = paramDynamicColorsOptions.getThemeOverlay();
    int i = j;
    if (j == 0)
      i = getDefaultThemeOverlay(paramContext, DYNAMIC_COLOR_THEME_OVERLAY_ATTRIBUTE); 
    if (i == 0)
      return paramContext; 
    if (paramDynamicColorsOptions.getContentBasedSeedColor() != null) {
      SchemeContent schemeContent = new SchemeContent(Hct.fromInt(paramDynamicColorsOptions.getContentBasedSeedColor().intValue()), MaterialColors.isLightTheme(paramContext) ^ true, getSystemContrast(paramContext));
      ColorResourcesOverride colorResourcesOverride = ColorResourcesOverride.getInstance();
      if (colorResourcesOverride != null)
        return colorResourcesOverride.wrapContextIfPossible(paramContext, MaterialColorUtilitiesHelper.createColorResourcesIdsToColorValues((DynamicScheme)schemeContent)); 
    } 
    return (Context)new ContextThemeWrapper(paramContext, i);
  }
  
  private static interface DeviceSupportCondition {
    boolean isSupported();
  }
  
  private static class DynamicColorsActivityLifecycleCallbacks implements Application.ActivityLifecycleCallbacks {
    private final DynamicColorsOptions dynamicColorsOptions;
    
    DynamicColorsActivityLifecycleCallbacks(DynamicColorsOptions param1DynamicColorsOptions) {
      this.dynamicColorsOptions = param1DynamicColorsOptions;
    }
    
    public void onActivityCreated(Activity param1Activity, Bundle param1Bundle) {}
    
    public void onActivityDestroyed(Activity param1Activity) {}
    
    public void onActivityPaused(Activity param1Activity) {}
    
    public void onActivityPreCreated(Activity param1Activity, Bundle param1Bundle) {
      DynamicColors.applyToActivityIfAvailable(param1Activity, this.dynamicColorsOptions);
    }
    
    public void onActivityResumed(Activity param1Activity) {}
    
    public void onActivitySaveInstanceState(Activity param1Activity, Bundle param1Bundle) {}
    
    public void onActivityStarted(Activity param1Activity) {}
    
    public void onActivityStopped(Activity param1Activity) {}
  }
  
  public static interface OnAppliedCallback {
    void onApplied(Activity param1Activity);
  }
  
  public static interface Precondition {
    boolean shouldApplyDynamicColors(Activity param1Activity, int param1Int);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\DynamicColors.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */