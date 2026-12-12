package com.blankj.utilcode.util;

import android.content.res.Resources;
import android.util.DisplayMetrics;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;

public final class AdaptScreenUtils {
  private static List<Field> sMetricsFields;
  
  private AdaptScreenUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static Resources adaptHeight(Resources paramResources, int paramInt) {
    return adaptHeight(paramResources, paramInt, false);
  }
  
  public static Resources adaptHeight(Resources paramResources, int paramInt, boolean paramBoolean) {
    byte b;
    int i = (paramResources.getDisplayMetrics()).heightPixels;
    if (paramBoolean) {
      b = getNavBarHeight(paramResources);
    } else {
      b = 0;
    } 
    applyDisplayMetrics(paramResources, (i + b) * 72.0F / paramInt);
    return paramResources;
  }
  
  public static Resources adaptWidth(Resources paramResources, int paramInt) {
    applyDisplayMetrics(paramResources, (paramResources.getDisplayMetrics()).widthPixels * 72.0F / paramInt);
    return paramResources;
  }
  
  private static void applyDisplayMetrics(Resources paramResources, float paramFloat) {
    (paramResources.getDisplayMetrics()).xdpi = paramFloat;
    (Utils.getApp().getResources().getDisplayMetrics()).xdpi = paramFloat;
    applyOtherDisplayMetrics(paramResources, paramFloat);
  }
  
  private static void applyMetricsFields(Resources paramResources, float paramFloat) {
    for (Field field : sMetricsFields) {
      try {
        DisplayMetrics displayMetrics = (DisplayMetrics)field.get(paramResources);
        if (displayMetrics != null)
          displayMetrics.xdpi = paramFloat; 
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
    } 
  }
  
  private static void applyOtherDisplayMetrics(Resources paramResources, float paramFloat) {
    if (sMetricsFields == null) {
      sMetricsFields = new ArrayList<>();
      Class<?> clazz = paramResources.getClass();
      Field[] arrayOfField = clazz.getDeclaredFields();
      while (arrayOfField != null && arrayOfField.length > 0) {
        int i = arrayOfField.length;
        for (byte b = 0; b < i; b++) {
          Field field = arrayOfField[b];
          if (field.getType().isAssignableFrom(DisplayMetrics.class)) {
            field.setAccessible(true);
            DisplayMetrics displayMetrics = getMetricsFromField(paramResources, field);
            if (displayMetrics != null) {
              sMetricsFields.add(field);
              displayMetrics.xdpi = paramFloat;
            } 
          } 
        } 
        clazz = clazz.getSuperclass();
        if (clazz != null)
          arrayOfField = clazz.getDeclaredFields(); 
      } 
    } else {
      applyMetricsFields(paramResources, paramFloat);
    } 
  }
  
  public static Resources closeAdapt(Resources paramResources) {
    applyDisplayMetrics(paramResources, (Resources.getSystem().getDisplayMetrics()).density * 72.0F);
    return paramResources;
  }
  
  private static DisplayMetrics getMetricsFromField(Resources paramResources, Field paramField) {
    try {
      return (DisplayMetrics)paramField.get(paramResources);
    } catch (Exception exception) {
      return null;
    } 
  }
  
  private static int getNavBarHeight(Resources paramResources) {
    int i = paramResources.getIdentifier("navigation_bar_height", "dimen", "android");
    return (i != 0) ? paramResources.getDimensionPixelSize(i) : 0;
  }
  
  static Runnable getPreLoadRunnable() {
    return new Runnable() {
        public void run() {
          AdaptScreenUtils.preLoad();
        }
      };
  }
  
  private static void preLoad() {
    applyDisplayMetrics(Resources.getSystem(), (Resources.getSystem().getDisplayMetrics()).xdpi);
  }
  
  public static int pt2Px(float paramFloat) {
    return (int)((paramFloat * (Utils.getApp().getResources().getDisplayMetrics()).xdpi / 72.0F) + 0.5D);
  }
  
  public static int px2Pt(float paramFloat) {
    return (int)((paramFloat * 72.0F / (Utils.getApp().getResources().getDisplayMetrics()).xdpi) + 0.5D);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\AdaptScreenUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */