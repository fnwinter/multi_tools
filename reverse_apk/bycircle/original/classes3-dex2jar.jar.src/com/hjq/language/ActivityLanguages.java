package com.hjq.language;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;

final class ActivityLanguages implements Application.ActivityLifecycleCallbacks {
  static void inject(Application paramApplication) {
    paramApplication.registerActivityLifecycleCallbacks(new ActivityLanguages());
  }
  
  public void onActivityCreated(Activity paramActivity, Bundle paramBundle) {
    MultiLanguages.updateAppLanguage((Context)paramActivity);
    MultiLanguages.updateAppLanguage((Context)paramActivity.getApplication());
  }
  
  public void onActivityDestroyed(Activity paramActivity) {}
  
  public void onActivityPaused(Activity paramActivity) {}
  
  public void onActivityResumed(Activity paramActivity) {
    MultiLanguages.updateAppLanguage((Context)paramActivity);
    MultiLanguages.updateAppLanguage((Context)paramActivity.getApplication());
  }
  
  public void onActivitySaveInstanceState(Activity paramActivity, Bundle paramBundle) {}
  
  public void onActivityStarted(Activity paramActivity) {}
  
  public void onActivityStopped(Activity paramActivity) {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hjq\language\ActivityLanguages.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */