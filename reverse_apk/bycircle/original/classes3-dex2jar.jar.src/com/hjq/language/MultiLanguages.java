package com.hjq.language;

import android.app.Application;
import android.content.Context;
import android.content.res.Resources;
import java.util.Locale;

public final class MultiLanguages {
  private static Application sApplication;
  
  private static OnLanguageListener sLanguageListener;
  
  public static Context attach(Context paramContext) {
    return LanguagesUtils.getLocale(paramContext).equals(LanguagesConfig.getAppLanguage(paramContext)) ? paramContext : LanguagesUtils.attachLanguages(paramContext, LanguagesConfig.getAppLanguage(paramContext));
  }
  
  public static boolean clearAppLanguage(Context paramContext) {
    LanguagesConfig.clearLanguage(paramContext);
    if (LanguagesUtils.getLocale(paramContext).equals(getSystemLanguage()))
      return false; 
    LanguagesUtils.updateLanguages(paramContext.getResources(), getSystemLanguage());
    LanguagesUtils.setDefaultLocale(paramContext);
    Application application = sApplication;
    if (paramContext != application)
      LanguagesUtils.updateLanguages(application.getResources(), getSystemLanguage()); 
    return true;
  }
  
  public static boolean equalsCountry(Locale paramLocale1, Locale paramLocale2) {
    boolean bool;
    if (equalsLanguage(paramLocale1, paramLocale2) && paramLocale1.getCountry().equals(paramLocale2.getCountry())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean equalsLanguage(Locale paramLocale1, Locale paramLocale2) {
    return paramLocale1.getLanguage().equals(paramLocale2.getLanguage());
  }
  
  public static Locale getAppLanguage() {
    return LanguagesConfig.getAppLanguage((Context)sApplication);
  }
  
  static Application getApplication() {
    return sApplication;
  }
  
  public static Resources getLanguageResources(Context paramContext, Locale paramLocale) {
    return LanguagesUtils.getLanguageResources(paramContext, paramLocale);
  }
  
  public static String getLanguageString(Context paramContext, Locale paramLocale, int paramInt) {
    return getLanguageResources(paramContext, paramLocale).getString(paramInt);
  }
  
  static OnLanguageListener getOnLanguagesListener() {
    return sLanguageListener;
  }
  
  public static Locale getSystemLanguage() {
    return LanguagesObserver.getSystemLanguage();
  }
  
  public static void init(Application paramApplication) {
    init(paramApplication, true);
  }
  
  public static void init(Application paramApplication, boolean paramBoolean) {
    sApplication = paramApplication;
    LanguagesObserver.register(paramApplication);
    LanguagesUtils.setDefaultLocale((Context)paramApplication);
    if (paramBoolean)
      ActivityLanguages.inject(paramApplication); 
  }
  
  public static boolean isSystemLanguage() {
    return LanguagesConfig.isSystemLanguage((Context)sApplication);
  }
  
  public static boolean setAppLanguage(Context paramContext, Locale paramLocale) {
    LanguagesConfig.setAppLanguage(paramContext, paramLocale);
    if (LanguagesUtils.getLocale(paramContext).equals(paramLocale))
      return false; 
    Locale locale = LanguagesUtils.getLocale(paramContext);
    LanguagesUtils.updateLanguages(paramContext.getResources(), paramLocale);
    Application application = sApplication;
    if (paramContext != application)
      LanguagesUtils.updateLanguages(application.getResources(), paramLocale); 
    LanguagesUtils.setDefaultLocale(paramContext);
    OnLanguageListener onLanguageListener = sLanguageListener;
    if (onLanguageListener != null)
      onLanguageListener.onAppLocaleChange(locale, paramLocale); 
    return true;
  }
  
  public static void setOnLanguageListener(OnLanguageListener paramOnLanguageListener) {
    sLanguageListener = paramOnLanguageListener;
  }
  
  public static void setSharedPreferencesName(String paramString) {
    LanguagesConfig.setSharedPreferencesName(paramString);
  }
  
  public static void updateAppLanguage(Context paramContext) {
    updateAppLanguage(paramContext.getResources());
  }
  
  public static void updateAppLanguage(Resources paramResources) {
    if (paramResources == null)
      return; 
    if (LanguagesUtils.getLocale(paramResources.getConfiguration()).equals(getAppLanguage()))
      return; 
    LanguagesUtils.updateLanguages(paramResources, getAppLanguage());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hjq\language\MultiLanguages.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */