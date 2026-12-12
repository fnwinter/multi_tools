package com.blankj.utilcode.util;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.text.TextUtils;
import android.util.Log;
import java.util.Iterator;
import java.util.Locale;

public class LanguageUtils {
  private static final String KEY_LOCALE = "KEY_LOCALE";
  
  private static final String VALUE_FOLLOW_SYSTEM = "VALUE_FOLLOW_SYSTEM";
  
  private LanguageUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  static void applyLanguage(Activity paramActivity) {
    Locale locale;
    String str = UtilsBridge.getSpUtils4Utils().getString("KEY_LOCALE");
    if (TextUtils.isEmpty(str))
      return; 
    if ("VALUE_FOLLOW_SYSTEM".equals(str)) {
      locale = getLocal(Resources.getSystem().getConfiguration());
    } else {
      locale = string2Locale((String)locale);
    } 
    if (locale == null)
      return; 
    updateConfiguration((Context)paramActivity, locale);
    updateConfiguration((Context)Utils.getApp(), locale);
  }
  
  public static void applyLanguage(Locale paramLocale) {
    applyLanguage(paramLocale, false);
  }
  
  public static void applyLanguage(Locale paramLocale, boolean paramBoolean) {
    applyLanguageReal(paramLocale, paramBoolean);
  }
  
  private static void applyLanguageReal(Locale paramLocale, final boolean isRelaunchApp) {
    if (paramLocale == null) {
      UtilsBridge.getSpUtils4Utils().put("KEY_LOCALE", "VALUE_FOLLOW_SYSTEM", true);
    } else {
      UtilsBridge.getSpUtils4Utils().put("KEY_LOCALE", locale2String(paramLocale), true);
    } 
    Locale locale = paramLocale;
    if (paramLocale == null)
      locale = getLocal(Resources.getSystem().getConfiguration()); 
    updateAppContextLanguage(locale, new Utils.Consumer<Boolean>() {
          final boolean val$isRelaunchApp;
          
          public void accept(Boolean param1Boolean) {
            if (param1Boolean.booleanValue()) {
              LanguageUtils.restart(isRelaunchApp);
            } else {
              UtilsBridge.relaunchApp();
            } 
          }
        });
  }
  
  public static void applySystemLanguage() {
    applySystemLanguage(false);
  }
  
  public static void applySystemLanguage(boolean paramBoolean) {
    applyLanguageReal(null, paramBoolean);
  }
  
  public static Context attachBaseContext(Context paramContext) {
    String str = UtilsBridge.getSpUtils4Utils().getString("KEY_LOCALE");
    Context context = paramContext;
    if (!TextUtils.isEmpty(str))
      if ("VALUE_FOLLOW_SYSTEM".equals(str)) {
        context = paramContext;
      } else {
        Locale locale = string2Locale(str);
        if (locale == null)
          return paramContext; 
        Configuration configuration = paramContext.getResources().getConfiguration();
        setLocal(configuration, locale);
        context = paramContext.createConfigurationContext(configuration);
      }  
    return context;
  }
  
  public static Locale getAppContextLanguage() {
    return getContextLanguage((Context)Utils.getApp());
  }
  
  public static Locale getAppliedLanguage() {
    String str = UtilsBridge.getSpUtils4Utils().getString("KEY_LOCALE");
    return (TextUtils.isEmpty(str) || "VALUE_FOLLOW_SYSTEM".equals(str)) ? null : string2Locale(str);
  }
  
  public static Locale getContextLanguage(Context paramContext) {
    return getLocal(paramContext.getResources().getConfiguration());
  }
  
  private static Locale getLocal(Configuration paramConfiguration) {
    return paramConfiguration.getLocales().get(0);
  }
  
  public static Locale getSystemLanguage() {
    return getLocal(Resources.getSystem().getConfiguration());
  }
  
  public static boolean isAppliedLanguage() {
    boolean bool;
    if (getAppliedLanguage() != null) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isAppliedLanguage(Locale paramLocale) {
    Locale locale = getAppliedLanguage();
    return (locale == null) ? false : isSameLocale(paramLocale, locale);
  }
  
  private static boolean isRightFormatLocalStr(String paramString) {
    char[] arrayOfChar = paramString.toCharArray();
    int j = arrayOfChar.length;
    boolean bool = false;
    byte b = 0;
    int i;
    for (i = 0; b < j; i = k) {
      int k = i;
      if (arrayOfChar[b] == '$') {
        if (i >= 1)
          return false; 
        k = i + 1;
      } 
      b++;
    } 
    if (i == 1)
      bool = true; 
    return bool;
  }
  
  private static boolean isSameLocale(Locale paramLocale1, Locale paramLocale2) {
    boolean bool;
    if (UtilsBridge.equals(paramLocale2.getLanguage(), paramLocale1.getLanguage()) && UtilsBridge.equals(paramLocale2.getCountry(), paramLocale1.getCountry())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static String locale2String(Locale paramLocale) {
    String str2 = paramLocale.getLanguage();
    String str1 = paramLocale.getCountry();
    return str2 + "$" + str1;
  }
  
  static void pollCheckAppContextLocal(final Locale destLocale, final int index, final Utils.Consumer<Boolean> consumer) {
    Resources resources = Utils.getApp().getResources();
    Configuration configuration = resources.getConfiguration();
    Locale locale = getLocal(configuration);
    setLocal(configuration, destLocale);
    Utils.getApp().getResources().updateConfiguration(configuration, resources.getDisplayMetrics());
    if (consumer == null)
      return; 
    if (isSameLocale(locale, destLocale)) {
      consumer.accept(Boolean.valueOf(true));
    } else {
      if (index < 20) {
        UtilsBridge.runOnUiThreadDelayed(new Runnable() {
              final Utils.Consumer val$consumer;
              
              final Locale val$destLocale;
              
              final int val$index;
              
              public void run() {
                LanguageUtils.pollCheckAppContextLocal(destLocale, index + 1, consumer);
              }
            }16L);
        return;
      } 
      Log.e("LanguageUtils", "appLocal didn't update.");
      consumer.accept(Boolean.valueOf(false));
    } 
  }
  
  private static void restart(boolean paramBoolean) {
    if (paramBoolean) {
      UtilsBridge.relaunchApp();
    } else {
      Iterator<Activity> iterator = UtilsBridge.getActivityList().iterator();
      while (iterator.hasNext())
        ((Activity)iterator.next()).recreate(); 
    } 
  }
  
  private static void setLocal(Configuration paramConfiguration, Locale paramLocale) {
    paramConfiguration.setLocale(paramLocale);
  }
  
  private static Locale string2Locale(String paramString) {
    Locale locale = string2LocaleReal(paramString);
    if (locale == null) {
      Log.e("LanguageUtils", "The string of " + paramString + " is not in the correct format.");
      UtilsBridge.getSpUtils4Utils().remove("KEY_LOCALE");
    } 
    return locale;
  }
  
  private static Locale string2LocaleReal(String paramString) {
    if (!isRightFormatLocalStr(paramString))
      return null; 
    try {
      int i = paramString.indexOf("$");
      return new Locale(paramString.substring(0, i), paramString.substring(i + 1));
    } catch (Exception exception) {
      return null;
    } 
  }
  
  public static void updateAppContextLanguage(Locale paramLocale, Utils.Consumer<Boolean> paramConsumer) {
    pollCheckAppContextLocal(paramLocale, 0, paramConsumer);
  }
  
  private static void updateConfiguration(Context paramContext, Locale paramLocale) {
    Resources resources = paramContext.getResources();
    Configuration configuration = resources.getConfiguration();
    setLocal(configuration, paramLocale);
    resources.updateConfiguration(configuration, resources.getDisplayMetrics());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\LanguageUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */