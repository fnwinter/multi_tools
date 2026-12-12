package com.hjq.language;

import android.app.Application;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import java.util.Locale;

final class LanguagesObserver implements ComponentCallbacks {
  private static volatile Locale sSystemLanguage = LanguagesUtils.getLocale(Resources.getSystem().getConfiguration());
  
  static Locale getSystemLanguage() {
    return sSystemLanguage;
  }
  
  static void register(Application paramApplication) {
    paramApplication.registerComponentCallbacks(new LanguagesObserver());
  }
  
  public void onConfigurationChanged(Configuration paramConfiguration) {
    Locale locale2 = LanguagesUtils.getLocale(paramConfiguration);
    Locale locale1 = sSystemLanguage;
    LanguagesUtils.updateConfigurationChanged((Context)MultiLanguages.getApplication(), paramConfiguration);
    if (locale2.equals(locale1))
      return; 
    sSystemLanguage = locale2;
    if (LanguagesConfig.isSystemLanguage((Context)MultiLanguages.getApplication()))
      LanguagesConfig.clearLanguage((Context)MultiLanguages.getApplication()); 
    OnLanguageListener onLanguageListener = MultiLanguages.getOnLanguagesListener();
    if (onLanguageListener != null)
      onLanguageListener.onSystemLocaleChange(locale1, locale2); 
  }
  
  public void onLowMemory() {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hjq\language\LanguagesObserver.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */