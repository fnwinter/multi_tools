package com.blankj.utilcode.util;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import java.io.Serializable;
import org.json.JSONArray;
import org.json.JSONObject;

public final class CacheDoubleStaticUtils {
  private static CacheDoubleUtils sDefaultCacheDoubleUtils;
  
  public static void clear() {
    clear(getDefaultCacheDoubleUtils());
  }
  
  public static void clear(CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.clear();
  }
  
  public static Bitmap getBitmap(String paramString) {
    return getBitmap(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static Bitmap getBitmap(String paramString, Bitmap paramBitmap) {
    return getBitmap(paramString, paramBitmap, getDefaultCacheDoubleUtils());
  }
  
  public static Bitmap getBitmap(String paramString, Bitmap paramBitmap, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getBitmap(paramString, paramBitmap);
  }
  
  public static Bitmap getBitmap(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getBitmap(paramString);
  }
  
  public static byte[] getBytes(String paramString) {
    return getBytes(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static byte[] getBytes(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getBytes(paramString);
  }
  
  public static byte[] getBytes(String paramString, byte[] paramArrayOfbyte) {
    return getBytes(paramString, paramArrayOfbyte, getDefaultCacheDoubleUtils());
  }
  
  public static byte[] getBytes(String paramString, byte[] paramArrayOfbyte, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getBytes(paramString, paramArrayOfbyte);
  }
  
  public static int getCacheDiskCount() {
    return getCacheDiskCount(getDefaultCacheDoubleUtils());
  }
  
  public static int getCacheDiskCount(CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getCacheDiskCount();
  }
  
  public static long getCacheDiskSize() {
    return getCacheDiskSize(getDefaultCacheDoubleUtils());
  }
  
  public static long getCacheDiskSize(CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getCacheDiskSize();
  }
  
  public static int getCacheMemoryCount() {
    return getCacheMemoryCount(getDefaultCacheDoubleUtils());
  }
  
  public static int getCacheMemoryCount(CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getCacheMemoryCount();
  }
  
  private static CacheDoubleUtils getDefaultCacheDoubleUtils() {
    CacheDoubleUtils cacheDoubleUtils = sDefaultCacheDoubleUtils;
    if (cacheDoubleUtils == null)
      cacheDoubleUtils = CacheDoubleUtils.getInstance(); 
    return cacheDoubleUtils;
  }
  
  public static Drawable getDrawable(String paramString) {
    return getDrawable(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static Drawable getDrawable(String paramString, Drawable paramDrawable) {
    return getDrawable(paramString, paramDrawable, getDefaultCacheDoubleUtils());
  }
  
  public static Drawable getDrawable(String paramString, Drawable paramDrawable, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getDrawable(paramString, paramDrawable);
  }
  
  public static Drawable getDrawable(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getDrawable(paramString);
  }
  
  public static JSONArray getJSONArray(String paramString) {
    return getJSONArray(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static JSONArray getJSONArray(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getJSONArray(paramString);
  }
  
  public static JSONArray getJSONArray(String paramString, JSONArray paramJSONArray) {
    return getJSONArray(paramString, paramJSONArray, getDefaultCacheDoubleUtils());
  }
  
  public static JSONArray getJSONArray(String paramString, JSONArray paramJSONArray, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getJSONArray(paramString, paramJSONArray);
  }
  
  public static JSONObject getJSONObject(String paramString) {
    return getJSONObject(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static JSONObject getJSONObject(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getJSONObject(paramString);
  }
  
  public static JSONObject getJSONObject(String paramString, JSONObject paramJSONObject) {
    return getJSONObject(paramString, paramJSONObject, getDefaultCacheDoubleUtils());
  }
  
  public static JSONObject getJSONObject(String paramString, JSONObject paramJSONObject, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getJSONObject(paramString, paramJSONObject);
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator) {
    return getParcelable(paramString, paramCreator, getDefaultCacheDoubleUtils());
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getParcelable(paramString, paramCreator);
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, T paramT) {
    return getParcelable(paramString, paramCreator, paramT, getDefaultCacheDoubleUtils());
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, T paramT, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getParcelable(paramString, paramCreator, paramT);
  }
  
  public static Object getSerializable(String paramString) {
    return getSerializable(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static Object getSerializable(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getSerializable(paramString);
  }
  
  public static Object getSerializable(String paramString, Object paramObject) {
    return getSerializable(paramString, paramObject, getDefaultCacheDoubleUtils());
  }
  
  public static Object getSerializable(String paramString, Object paramObject, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getSerializable(paramString, paramObject);
  }
  
  public static String getString(String paramString) {
    return getString(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static String getString(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getString(paramString);
  }
  
  public static String getString(String paramString1, String paramString2) {
    return getString(paramString1, paramString2, getDefaultCacheDoubleUtils());
  }
  
  public static String getString(String paramString1, String paramString2, CacheDoubleUtils paramCacheDoubleUtils) {
    return paramCacheDoubleUtils.getString(paramString1, paramString2);
  }
  
  public static void put(String paramString, Bitmap paramBitmap) {
    put(paramString, paramBitmap, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Bitmap paramBitmap, int paramInt) {
    put(paramString, paramBitmap, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Bitmap paramBitmap, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramBitmap, paramInt);
  }
  
  public static void put(String paramString, Bitmap paramBitmap, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramBitmap);
  }
  
  public static void put(String paramString, Drawable paramDrawable) {
    put(paramString, paramDrawable, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Drawable paramDrawable, int paramInt) {
    put(paramString, paramDrawable, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Drawable paramDrawable, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramDrawable, paramInt);
  }
  
  public static void put(String paramString, Drawable paramDrawable, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramDrawable);
  }
  
  public static void put(String paramString, Parcelable paramParcelable) {
    put(paramString, paramParcelable, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Parcelable paramParcelable, int paramInt) {
    put(paramString, paramParcelable, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Parcelable paramParcelable, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramParcelable, paramInt);
  }
  
  public static void put(String paramString, Parcelable paramParcelable, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramParcelable);
  }
  
  public static void put(String paramString, Serializable paramSerializable) {
    put(paramString, paramSerializable, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Serializable paramSerializable, int paramInt) {
    put(paramString, paramSerializable, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, Serializable paramSerializable, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramSerializable, paramInt);
  }
  
  public static void put(String paramString, Serializable paramSerializable, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramSerializable);
  }
  
  public static void put(String paramString1, String paramString2) {
    put(paramString1, paramString2, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString1, String paramString2, int paramInt) {
    put(paramString1, paramString2, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString1, String paramString2, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString1, paramString2, paramInt);
  }
  
  public static void put(String paramString1, String paramString2, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString1, paramString2);
  }
  
  public static void put(String paramString, JSONArray paramJSONArray) {
    put(paramString, paramJSONArray, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, JSONArray paramJSONArray, int paramInt) {
    put(paramString, paramJSONArray, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, JSONArray paramJSONArray, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramJSONArray, paramInt);
  }
  
  public static void put(String paramString, JSONArray paramJSONArray, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramJSONArray);
  }
  
  public static void put(String paramString, JSONObject paramJSONObject) {
    put(paramString, paramJSONObject, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, JSONObject paramJSONObject, int paramInt) {
    put(paramString, paramJSONObject, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, JSONObject paramJSONObject, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramJSONObject, paramInt);
  }
  
  public static void put(String paramString, JSONObject paramJSONObject, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramJSONObject);
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte) {
    put(paramString, paramArrayOfbyte, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte, int paramInt) {
    put(paramString, paramArrayOfbyte, paramInt, getDefaultCacheDoubleUtils());
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte, int paramInt, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramArrayOfbyte, paramInt);
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.put(paramString, paramArrayOfbyte);
  }
  
  public static void remove(String paramString) {
    remove(paramString, getDefaultCacheDoubleUtils());
  }
  
  public static void remove(String paramString, CacheDoubleUtils paramCacheDoubleUtils) {
    paramCacheDoubleUtils.remove(paramString);
  }
  
  public static void setDefaultCacheDoubleUtils(CacheDoubleUtils paramCacheDoubleUtils) {
    sDefaultCacheDoubleUtils = paramCacheDoubleUtils;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CacheDoubleStaticUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */