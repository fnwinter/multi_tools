package com.blankj.utilcode.util;

import java.util.Map;
import java.util.Set;

public final class SPStaticUtils {
  private static SPUtils sDefaultSPUtils;
  
  public static void clear() {
    clear(getDefaultSPUtils());
  }
  
  public static void clear(SPUtils paramSPUtils) {
    paramSPUtils.clear();
  }
  
  public static void clear(boolean paramBoolean) {
    clear(paramBoolean, getDefaultSPUtils());
  }
  
  public static void clear(boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.clear(paramBoolean);
  }
  
  public static boolean contains(String paramString) {
    return contains(paramString, getDefaultSPUtils());
  }
  
  public static boolean contains(String paramString, SPUtils paramSPUtils) {
    return paramSPUtils.contains(paramString);
  }
  
  public static Map<String, ?> getAll() {
    return getAll(getDefaultSPUtils());
  }
  
  public static Map<String, ?> getAll(SPUtils paramSPUtils) {
    return paramSPUtils.getAll();
  }
  
  public static boolean getBoolean(String paramString) {
    return getBoolean(paramString, getDefaultSPUtils());
  }
  
  public static boolean getBoolean(String paramString, SPUtils paramSPUtils) {
    return paramSPUtils.getBoolean(paramString);
  }
  
  public static boolean getBoolean(String paramString, boolean paramBoolean) {
    return getBoolean(paramString, paramBoolean, getDefaultSPUtils());
  }
  
  public static boolean getBoolean(String paramString, boolean paramBoolean, SPUtils paramSPUtils) {
    return paramSPUtils.getBoolean(paramString, paramBoolean);
  }
  
  private static SPUtils getDefaultSPUtils() {
    SPUtils sPUtils = sDefaultSPUtils;
    if (sPUtils == null)
      sPUtils = SPUtils.getInstance(); 
    return sPUtils;
  }
  
  public static float getFloat(String paramString) {
    return getFloat(paramString, getDefaultSPUtils());
  }
  
  public static float getFloat(String paramString, float paramFloat) {
    return getFloat(paramString, paramFloat, getDefaultSPUtils());
  }
  
  public static float getFloat(String paramString, float paramFloat, SPUtils paramSPUtils) {
    return paramSPUtils.getFloat(paramString, paramFloat);
  }
  
  public static float getFloat(String paramString, SPUtils paramSPUtils) {
    return paramSPUtils.getFloat(paramString);
  }
  
  public static int getInt(String paramString) {
    return getInt(paramString, getDefaultSPUtils());
  }
  
  public static int getInt(String paramString, int paramInt) {
    return getInt(paramString, paramInt, getDefaultSPUtils());
  }
  
  public static int getInt(String paramString, int paramInt, SPUtils paramSPUtils) {
    return paramSPUtils.getInt(paramString, paramInt);
  }
  
  public static int getInt(String paramString, SPUtils paramSPUtils) {
    return paramSPUtils.getInt(paramString);
  }
  
  public static long getLong(String paramString) {
    return getLong(paramString, getDefaultSPUtils());
  }
  
  public static long getLong(String paramString, long paramLong) {
    return getLong(paramString, paramLong, getDefaultSPUtils());
  }
  
  public static long getLong(String paramString, long paramLong, SPUtils paramSPUtils) {
    return paramSPUtils.getLong(paramString, paramLong);
  }
  
  public static long getLong(String paramString, SPUtils paramSPUtils) {
    return paramSPUtils.getLong(paramString);
  }
  
  public static String getString(String paramString) {
    return getString(paramString, getDefaultSPUtils());
  }
  
  public static String getString(String paramString, SPUtils paramSPUtils) {
    return paramSPUtils.getString(paramString);
  }
  
  public static String getString(String paramString1, String paramString2) {
    return getString(paramString1, paramString2, getDefaultSPUtils());
  }
  
  public static String getString(String paramString1, String paramString2, SPUtils paramSPUtils) {
    return paramSPUtils.getString(paramString1, paramString2);
  }
  
  public static Set<String> getStringSet(String paramString) {
    return getStringSet(paramString, getDefaultSPUtils());
  }
  
  public static Set<String> getStringSet(String paramString, SPUtils paramSPUtils) {
    return paramSPUtils.getStringSet(paramString);
  }
  
  public static Set<String> getStringSet(String paramString, Set<String> paramSet) {
    return getStringSet(paramString, paramSet, getDefaultSPUtils());
  }
  
  public static Set<String> getStringSet(String paramString, Set<String> paramSet, SPUtils paramSPUtils) {
    return paramSPUtils.getStringSet(paramString, paramSet);
  }
  
  public static void put(String paramString, float paramFloat) {
    put(paramString, paramFloat, getDefaultSPUtils());
  }
  
  public static void put(String paramString, float paramFloat, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramFloat);
  }
  
  public static void put(String paramString, float paramFloat, boolean paramBoolean) {
    put(paramString, paramFloat, paramBoolean, getDefaultSPUtils());
  }
  
  public static void put(String paramString, float paramFloat, boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramFloat, paramBoolean);
  }
  
  public static void put(String paramString, int paramInt) {
    put(paramString, paramInt, getDefaultSPUtils());
  }
  
  public static void put(String paramString, int paramInt, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramInt);
  }
  
  public static void put(String paramString, int paramInt, boolean paramBoolean) {
    put(paramString, paramInt, paramBoolean, getDefaultSPUtils());
  }
  
  public static void put(String paramString, int paramInt, boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramInt, paramBoolean);
  }
  
  public static void put(String paramString, long paramLong) {
    put(paramString, paramLong, getDefaultSPUtils());
  }
  
  public static void put(String paramString, long paramLong, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramLong);
  }
  
  public static void put(String paramString, long paramLong, boolean paramBoolean) {
    put(paramString, paramLong, paramBoolean, getDefaultSPUtils());
  }
  
  public static void put(String paramString, long paramLong, boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramLong, paramBoolean);
  }
  
  public static void put(String paramString1, String paramString2) {
    put(paramString1, paramString2, getDefaultSPUtils());
  }
  
  public static void put(String paramString1, String paramString2, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString1, paramString2);
  }
  
  public static void put(String paramString1, String paramString2, boolean paramBoolean) {
    put(paramString1, paramString2, paramBoolean, getDefaultSPUtils());
  }
  
  public static void put(String paramString1, String paramString2, boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString1, paramString2, paramBoolean);
  }
  
  public static void put(String paramString, Set<String> paramSet) {
    put(paramString, paramSet, getDefaultSPUtils());
  }
  
  public static void put(String paramString, Set<String> paramSet, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramSet);
  }
  
  public static void put(String paramString, Set<String> paramSet, boolean paramBoolean) {
    put(paramString, paramSet, paramBoolean, getDefaultSPUtils());
  }
  
  public static void put(String paramString, Set<String> paramSet, boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramSet, paramBoolean);
  }
  
  public static void put(String paramString, boolean paramBoolean) {
    put(paramString, paramBoolean, getDefaultSPUtils());
  }
  
  public static void put(String paramString, boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramBoolean);
  }
  
  public static void put(String paramString, boolean paramBoolean1, boolean paramBoolean2) {
    put(paramString, paramBoolean1, paramBoolean2, getDefaultSPUtils());
  }
  
  public static void put(String paramString, boolean paramBoolean1, boolean paramBoolean2, SPUtils paramSPUtils) {
    paramSPUtils.put(paramString, paramBoolean1, paramBoolean2);
  }
  
  public static void remove(String paramString) {
    remove(paramString, getDefaultSPUtils());
  }
  
  public static void remove(String paramString, SPUtils paramSPUtils) {
    paramSPUtils.remove(paramString);
  }
  
  public static void remove(String paramString, boolean paramBoolean) {
    remove(paramString, paramBoolean, getDefaultSPUtils());
  }
  
  public static void remove(String paramString, boolean paramBoolean, SPUtils paramSPUtils) {
    paramSPUtils.remove(paramString, paramBoolean);
  }
  
  public static void setDefaultSPUtils(SPUtils paramSPUtils) {
    sDefaultSPUtils = paramSPUtils;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\SPStaticUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */