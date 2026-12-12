package com.hjq.language;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.LocaleList;
import java.util.Locale;

final class LanguagesUtils {
  static Context attachLanguages(Context paramContext, Locale paramLocale) {
    Resources resources = paramContext.getResources();
    Configuration configuration = new Configuration(resources.getConfiguration());
    setLocale(configuration, paramLocale);
    paramContext = paramContext.createConfigurationContext(configuration);
    resources.updateConfiguration(configuration, resources.getDisplayMetrics());
    return paramContext;
  }
  
  static Resources getLanguageResources(Context paramContext, Locale paramLocale) {
    Configuration configuration = new Configuration();
    setLocale(configuration, paramLocale);
    return paramContext.createConfigurationContext(configuration).getResources();
  }
  
  static Locale getLocale(Context paramContext) {
    return getLocale(paramContext.getResources().getConfiguration());
  }
  
  static Locale getLocale(Configuration paramConfiguration) {
    return paramConfiguration.getLocales().get(0);
  }
  
  static void setDefaultLocale(Context paramContext) {
    LocaleList.setDefault(paramContext.getResources().getConfiguration().getLocales());
  }
  
  static void setLocale(Configuration paramConfiguration, Locale paramLocale) {
    paramConfiguration.setLocales(new LocaleList(new Locale[] { paramLocale }));
  }
  
  static void updateConfigurationChanged(Context paramContext, Configuration paramConfiguration) {
    paramConfiguration = new Configuration(paramConfiguration);
    setLocale(paramConfiguration, LanguagesConfig.getAppLanguage(paramContext));
    Resources resources = paramContext.getResources();
    resources.updateConfiguration(paramConfiguration, resources.getDisplayMetrics());
  }
  
  static void updateLanguages(Resources paramResources, Locale paramLocale) {
    Configuration configuration = paramResources.getConfiguration();
    setLocale(configuration, paramLocale);
    paramResources.updateConfiguration(configuration, paramResources.getDisplayMetrics());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hjq\language\LanguagesUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */