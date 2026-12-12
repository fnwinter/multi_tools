package com.google.android.material.color;

import android.app.Activity;
import android.app.Application;
import android.app.UiModeManager;
import android.content.Context;
import android.os.Build;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import androidx.core.content.ContextCompat;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;

public class ColorContrast {
  private static final float HIGH_CONTRAST_THRESHOLD = 0.6666667F;
  
  private static final float MEDIUM_CONTRAST_THRESHOLD = 0.33333334F;
  
  public static void applyToActivitiesIfAvailable(Application paramApplication, ColorContrastOptions paramColorContrastOptions) {
    if (!isContrastAvailable())
      return; 
    paramApplication.registerActivityLifecycleCallbacks(new ColorContrastActivityLifecycleCallbacks(paramColorContrastOptions));
  }
  
  public static void applyToActivityIfAvailable(Activity paramActivity, ColorContrastOptions paramColorContrastOptions) {
    if (!isContrastAvailable())
      return; 
    int i = getContrastThemeOverlayResourceId((Context)paramActivity, paramColorContrastOptions);
    if (i != 0)
      ThemeUtils.applyThemeOverlay((Context)paramActivity, i); 
  }
  
  private static int getContrastThemeOverlayResourceId(Context paramContext, ColorContrastOptions paramColorContrastOptions) {
    UiModeManager uiModeManager = (UiModeManager)paramContext.getSystemService("uimode");
    if (isContrastAvailable() && uiModeManager != null) {
      float f = uiModeManager.getContrast();
      int j = paramColorContrastOptions.getMediumContrastThemeOverlay();
      int i = paramColorContrastOptions.getHighContrastThemeOverlay();
      if (f >= 0.6666667F) {
        if (i != 0)
          j = i; 
        return j;
      } 
      if (f >= 0.33333334F) {
        int k = j;
        if (j == 0)
          k = i; 
        return k;
      } 
    } 
    return 0;
  }
  
  public static boolean isContrastAvailable() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 34) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static Context wrapContextIfAvailable(Context paramContext, ColorContrastOptions paramColorContrastOptions) {
    if (!isContrastAvailable())
      return paramContext; 
    int i = getContrastThemeOverlayResourceId(paramContext, paramColorContrastOptions);
    return (Context)((i == 0) ? paramContext : new ContextThemeWrapper(paramContext, i));
  }
  
  private static class ColorContrastActivityLifecycleCallbacks implements Application.ActivityLifecycleCallbacks {
    private final Set<Activity> activitiesInStack = new LinkedHashSet<>();
    
    private final ColorContrastOptions colorContrastOptions;
    
    private UiModeManager.ContrastChangeListener contrastChangeListener;
    
    ColorContrastActivityLifecycleCallbacks(ColorContrastOptions param1ColorContrastOptions) {
      this.colorContrastOptions = param1ColorContrastOptions;
    }
    
    public void onActivityCreated(Activity param1Activity, Bundle param1Bundle) {}
    
    public void onActivityDestroyed(Activity param1Activity) {
      this.activitiesInStack.remove(param1Activity);
      UiModeManager uiModeManager = (UiModeManager)param1Activity.getSystemService("uimode");
      if (uiModeManager != null && this.contrastChangeListener != null && this.activitiesInStack.isEmpty()) {
        uiModeManager.removeContrastChangeListener(this.contrastChangeListener);
        this.contrastChangeListener = null;
      } 
    }
    
    public void onActivityPaused(Activity param1Activity) {}
    
    public void onActivityPreCreated(Activity param1Activity, Bundle param1Bundle) {
      UiModeManager uiModeManager = (UiModeManager)param1Activity.getSystemService("uimode");
      if (uiModeManager != null && this.activitiesInStack.isEmpty() && this.contrastChangeListener == null) {
        this.contrastChangeListener = new UiModeManager.ContrastChangeListener() {
            final ColorContrast.ColorContrastActivityLifecycleCallbacks this$0;
            
            public void onContrastChanged(float param2Float) {
              Iterator<Activity> iterator = ColorContrast.ColorContrastActivityLifecycleCallbacks.this.activitiesInStack.iterator();
              while (iterator.hasNext())
                ((Activity)iterator.next()).recreate(); 
            }
          };
        uiModeManager.addContrastChangeListener(ContextCompat.getMainExecutor(param1Activity.getApplicationContext()), this.contrastChangeListener);
      } 
      this.activitiesInStack.add(param1Activity);
      if (uiModeManager != null)
        ColorContrast.applyToActivityIfAvailable(param1Activity, this.colorContrastOptions); 
    }
    
    public void onActivityResumed(Activity param1Activity) {}
    
    public void onActivitySaveInstanceState(Activity param1Activity, Bundle param1Bundle) {}
    
    public void onActivityStarted(Activity param1Activity) {}
    
    public void onActivityStopped(Activity param1Activity) {}
  }
  
  class null implements UiModeManager.ContrastChangeListener {
    final ColorContrast.ColorContrastActivityLifecycleCallbacks this$0;
    
    public void onContrastChanged(float param1Float) {
      Iterator<Activity> iterator = this.this$0.activitiesInStack.iterator();
      while (iterator.hasNext())
        ((Activity)iterator.next()).recreate(); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ColorContrast.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */