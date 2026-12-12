package com.blankj.utilcode.util;

import android.content.SharedPreferences;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

public final class SPUtils {
  private static final Map<String, SPUtils> SP_UTILS_MAP = new HashMap<>();
  
  private SharedPreferences sp;
  
  private SPUtils(String paramString) {
    this.sp = Utils.getApp().getSharedPreferences(paramString, 0);
  }
  
  private SPUtils(String paramString, int paramInt) {
    this.sp = Utils.getApp().getSharedPreferences(paramString, paramInt);
  }
  
  public static SPUtils getInstance() {
    return getInstance("", 0);
  }
  
  public static SPUtils getInstance(int paramInt) {
    return getInstance("", paramInt);
  }
  
  public static SPUtils getInstance(String paramString) {
    return getInstance(paramString, 0);
  }
  
  public static SPUtils getInstance(String paramString, int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: astore_2
    //   2: aload_0
    //   3: invokestatic isSpace : (Ljava/lang/String;)Z
    //   6: ifeq -> 12
    //   9: ldc 'spUtils'
    //   11: astore_2
    //   12: getstatic com/blankj/utilcode/util/SPUtils.SP_UTILS_MAP : Ljava/util/Map;
    //   15: astore #4
    //   17: aload #4
    //   19: aload_2
    //   20: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   25: checkcast com/blankj/utilcode/util/SPUtils
    //   28: astore_3
    //   29: aload_3
    //   30: astore_0
    //   31: aload_3
    //   32: ifnonnull -> 88
    //   35: ldc com/blankj/utilcode/util/SPUtils
    //   37: monitorenter
    //   38: aload #4
    //   40: aload_2
    //   41: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   46: checkcast com/blankj/utilcode/util/SPUtils
    //   49: astore_3
    //   50: aload_3
    //   51: astore_0
    //   52: aload_3
    //   53: ifnonnull -> 76
    //   56: new com/blankj/utilcode/util/SPUtils
    //   59: astore_0
    //   60: aload_0
    //   61: aload_2
    //   62: iload_1
    //   63: invokespecial <init> : (Ljava/lang/String;I)V
    //   66: aload #4
    //   68: aload_2
    //   69: aload_0
    //   70: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   75: pop
    //   76: ldc com/blankj/utilcode/util/SPUtils
    //   78: monitorexit
    //   79: goto -> 88
    //   82: astore_0
    //   83: ldc com/blankj/utilcode/util/SPUtils
    //   85: monitorexit
    //   86: aload_0
    //   87: athrow
    //   88: aload_0
    //   89: areturn
    // Exception table:
    //   from	to	target	type
    //   38	50	82	finally
    //   56	76	82	finally
    //   76	79	82	finally
    //   83	86	82	finally
  }
  
  private static boolean isSpace(String paramString) {
    if (paramString == null)
      return true; 
    int i = paramString.length();
    for (byte b = 0; b < i; b++) {
      if (!Character.isWhitespace(paramString.charAt(b)))
        return false; 
    } 
    return true;
  }
  
  public void clear() {
    clear(false);
  }
  
  public void clear(boolean paramBoolean) {
    if (paramBoolean) {
      this.sp.edit().clear().commit();
    } else {
      this.sp.edit().clear().apply();
    } 
  }
  
  public boolean contains(String paramString) {
    return this.sp.contains(paramString);
  }
  
  public Map<String, ?> getAll() {
    return this.sp.getAll();
  }
  
  public boolean getBoolean(String paramString) {
    return getBoolean(paramString, false);
  }
  
  public boolean getBoolean(String paramString, boolean paramBoolean) {
    return this.sp.getBoolean(paramString, paramBoolean);
  }
  
  public float getFloat(String paramString) {
    return getFloat(paramString, -1.0F);
  }
  
  public float getFloat(String paramString, float paramFloat) {
    return this.sp.getFloat(paramString, paramFloat);
  }
  
  public int getInt(String paramString) {
    return getInt(paramString, -1);
  }
  
  public int getInt(String paramString, int paramInt) {
    return this.sp.getInt(paramString, paramInt);
  }
  
  public long getLong(String paramString) {
    return getLong(paramString, -1L);
  }
  
  public long getLong(String paramString, long paramLong) {
    return this.sp.getLong(paramString, paramLong);
  }
  
  public String getString(String paramString) {
    return getString(paramString, "");
  }
  
  public String getString(String paramString1, String paramString2) {
    return this.sp.getString(paramString1, paramString2);
  }
  
  public Set<String> getStringSet(String paramString) {
    return getStringSet(paramString, Collections.emptySet());
  }
  
  public Set<String> getStringSet(String paramString, Set<String> paramSet) {
    return this.sp.getStringSet(paramString, paramSet);
  }
  
  public void put(String paramString, float paramFloat) {
    put(paramString, paramFloat, false);
  }
  
  public void put(String paramString, float paramFloat, boolean paramBoolean) {
    if (paramBoolean) {
      this.sp.edit().putFloat(paramString, paramFloat).commit();
    } else {
      this.sp.edit().putFloat(paramString, paramFloat).apply();
    } 
  }
  
  public void put(String paramString, int paramInt) {
    put(paramString, paramInt, false);
  }
  
  public void put(String paramString, int paramInt, boolean paramBoolean) {
    if (paramBoolean) {
      this.sp.edit().putInt(paramString, paramInt).commit();
    } else {
      this.sp.edit().putInt(paramString, paramInt).apply();
    } 
  }
  
  public void put(String paramString, long paramLong) {
    put(paramString, paramLong, false);
  }
  
  public void put(String paramString, long paramLong, boolean paramBoolean) {
    if (paramBoolean) {
      this.sp.edit().putLong(paramString, paramLong).commit();
    } else {
      this.sp.edit().putLong(paramString, paramLong).apply();
    } 
  }
  
  public void put(String paramString1, String paramString2) {
    put(paramString1, paramString2, false);
  }
  
  public void put(String paramString1, String paramString2, boolean paramBoolean) {
    if (paramBoolean) {
      this.sp.edit().putString(paramString1, paramString2).commit();
    } else {
      this.sp.edit().putString(paramString1, paramString2).apply();
    } 
  }
  
  public void put(String paramString, Set<String> paramSet) {
    put(paramString, paramSet, false);
  }
  
  public void put(String paramString, Set<String> paramSet, boolean paramBoolean) {
    if (paramBoolean) {
      this.sp.edit().putStringSet(paramString, paramSet).commit();
    } else {
      this.sp.edit().putStringSet(paramString, paramSet).apply();
    } 
  }
  
  public void put(String paramString, boolean paramBoolean) {
    put(paramString, paramBoolean, false);
  }
  
  public void put(String paramString, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramBoolean2) {
      this.sp.edit().putBoolean(paramString, paramBoolean1).commit();
    } else {
      this.sp.edit().putBoolean(paramString, paramBoolean1).apply();
    } 
  }
  
  public void remove(String paramString) {
    remove(paramString, false);
  }
  
  public void remove(String paramString, boolean paramBoolean) {
    if (paramBoolean) {
      this.sp.edit().remove(paramString).commit();
    } else {
      this.sp.edit().remove(paramString).apply();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\SPUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */