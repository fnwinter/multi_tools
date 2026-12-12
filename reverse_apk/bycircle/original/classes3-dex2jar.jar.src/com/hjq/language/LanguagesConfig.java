package com.hjq.language;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import java.util.Locale;

final class LanguagesConfig {
  private static final String KEY_COUNTRY = "key_country";
  
  private static final String KEY_LANGUAGE = "key_language";
  
  private static volatile Locale sCurrentLanguage;
  
  private static String sSharedPreferencesName = "language_setting";
  
  static void clearLanguage(Context paramContext) {
    sCurrentLanguage = MultiLanguages.getSystemLanguage();
    getSharedPreferences(paramContext).edit().remove("key_language").remove("key_country").apply();
  }
  
  static Locale getAppLanguage(Context paramContext) {
    if (sCurrentLanguage == null) {
      String str1 = getSharedPreferences(paramContext).getString("key_language", null);
      String str2 = getSharedPreferences(paramContext).getString("key_country", null);
      if (!TextUtils.isEmpty(str1)) {
        sCurrentLanguage = new Locale(str1, str2);
      } else {
        sCurrentLanguage = LanguagesUtils.getLocale(paramContext);
      } 
    } 
    return sCurrentLanguage;
  }
  
  private static SharedPreferences getSharedPreferences(Context paramContext) {
    return paramContext.getSharedPreferences(sSharedPreferencesName, 0);
  }
  
  public static boolean isSystemLanguage(Context paramContext) {
    String str = getSharedPreferences(paramContext).getString("key_language", null);
    return (str == null || "".equals(str));
  }
  
  static void setAppLanguage(Context paramContext, Locale paramLocale) {
    sCurrentLanguage = paramLocale;
    getSharedPreferences(paramContext).edit().putString("key_language", paramLocale.getLanguage()).putString("key_country", paramLocale.getCountry()).apply();
  }
  
  static void setSharedPreferencesName(String paramString) {
    sSharedPreferencesName = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hjq\language\LanguagesConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */