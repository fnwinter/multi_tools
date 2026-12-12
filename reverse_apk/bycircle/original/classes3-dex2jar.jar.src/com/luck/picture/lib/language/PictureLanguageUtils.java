package com.luck.picture.lib.language;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.util.DisplayMetrics;
import com.luck.picture.lib.utils.SpUtils;
import java.util.Locale;

public class PictureLanguageUtils {
  private static final String KEY_LOCALE = "KEY_LOCALE";
  
  private static final String VALUE_FOLLOW_SYSTEM = "VALUE_FOLLOW_SYSTEM";
  
  private PictureLanguageUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static void applyLanguage(Context paramContext, Locale paramLocale) {
    applyLanguage(paramContext, paramLocale, false);
  }
  
  private static void applyLanguage(Context paramContext, Locale paramLocale, boolean paramBoolean) {
    if (paramBoolean) {
      SpUtils.putString(paramContext, "KEY_LOCALE", "VALUE_FOLLOW_SYSTEM");
    } else {
      String str2 = paramLocale.getLanguage();
      String str1 = paramLocale.getCountry();
      SpUtils.putString(paramContext, "KEY_LOCALE", str2 + "$" + str1);
    } 
    updateLanguage(paramContext, paramLocale);
  }
  
  private static boolean equals(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    if (paramCharSequence1 == paramCharSequence2)
      return true; 
    if (paramCharSequence1 != null && paramCharSequence2 != null) {
      int i = paramCharSequence1.length();
      if (i == paramCharSequence2.length()) {
        if (paramCharSequence1 instanceof String && paramCharSequence2 instanceof String)
          return paramCharSequence1.equals(paramCharSequence2); 
        for (byte b = 0; b < i; b++) {
          if (paramCharSequence1.charAt(b) != paramCharSequence2.charAt(b))
            return false; 
        } 
        return true;
      } 
    } 
    return false;
  }
  
  public static void setAppLanguage(Context paramContext, int paramInt1, int paramInt2) {
    if (paramInt1 >= 0) {
      applyLanguage(paramContext, LocaleTransform.getLanguage(paramInt1));
    } else if (paramInt2 >= 0) {
      applyLanguage(paramContext, LocaleTransform.getLanguage(paramInt2));
    } else {
      setDefaultLanguage(paramContext);
    } 
  }
  
  private static void setDefaultLanguage(Context paramContext) {
    Resources resources = paramContext.getResources();
    Configuration configuration = resources.getConfiguration();
    DisplayMetrics displayMetrics = resources.getDisplayMetrics();
    configuration.setLocale(Locale.getDefault());
    paramContext.createConfigurationContext(configuration);
    resources.updateConfiguration(configuration, displayMetrics);
  }
  
  private static void updateLanguage(Context paramContext, Locale paramLocale) {
    Resources resources = paramContext.getResources();
    Configuration configuration = resources.getConfiguration();
    Locale locale = configuration.locale;
    if (equals(locale.getLanguage(), paramLocale.getLanguage()) && equals(locale.getCountry(), paramLocale.getCountry()))
      return; 
    DisplayMetrics displayMetrics = resources.getDisplayMetrics();
    configuration.setLocale(paramLocale);
    paramContext.createConfigurationContext(configuration);
    resources.updateConfiguration(configuration, displayMetrics);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\language\PictureLanguageUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */