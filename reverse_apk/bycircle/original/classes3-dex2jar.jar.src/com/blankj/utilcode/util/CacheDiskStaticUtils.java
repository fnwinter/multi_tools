package com.blankj.utilcode.util;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import java.io.Serializable;
import org.json.JSONArray;
import org.json.JSONObject;

public final class CacheDiskStaticUtils {
  private static CacheDiskUtils sDefaultCacheDiskUtils;
  
  public static boolean clear() {
    return clear(getDefaultCacheDiskUtils());
  }
  
  public static boolean clear(CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.clear();
  }
  
  public static Bitmap getBitmap(String paramString) {
    return getBitmap(paramString, getDefaultCacheDiskUtils());
  }
  
  public static Bitmap getBitmap(String paramString, Bitmap paramBitmap) {
    return getBitmap(paramString, paramBitmap, getDefaultCacheDiskUtils());
  }
  
  public static Bitmap getBitmap(String paramString, Bitmap paramBitmap, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getBitmap(paramString, paramBitmap);
  }
  
  public static Bitmap getBitmap(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getBitmap(paramString);
  }
  
  public static byte[] getBytes(String paramString) {
    return getBytes(paramString, getDefaultCacheDiskUtils());
  }
  
  public static byte[] getBytes(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getBytes(paramString);
  }
  
  public static byte[] getBytes(String paramString, byte[] paramArrayOfbyte) {
    return getBytes(paramString, paramArrayOfbyte, getDefaultCacheDiskUtils());
  }
  
  public static byte[] getBytes(String paramString, byte[] paramArrayOfbyte, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getBytes(paramString, paramArrayOfbyte);
  }
  
  public static int getCacheCount() {
    return getCacheCount(getDefaultCacheDiskUtils());
  }
  
  public static int getCacheCount(CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getCacheCount();
  }
  
  public static long getCacheSize() {
    return getCacheSize(getDefaultCacheDiskUtils());
  }
  
  public static long getCacheSize(CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getCacheSize();
  }
  
  private static CacheDiskUtils getDefaultCacheDiskUtils() {
    CacheDiskUtils cacheDiskUtils = sDefaultCacheDiskUtils;
    if (cacheDiskUtils == null)
      cacheDiskUtils = CacheDiskUtils.getInstance(); 
    return cacheDiskUtils;
  }
  
  public static Drawable getDrawable(String paramString) {
    return getDrawable(paramString, getDefaultCacheDiskUtils());
  }
  
  public static Drawable getDrawable(String paramString, Drawable paramDrawable) {
    return getDrawable(paramString, paramDrawable, getDefaultCacheDiskUtils());
  }
  
  public static Drawable getDrawable(String paramString, Drawable paramDrawable, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getDrawable(paramString, paramDrawable);
  }
  
  public static Drawable getDrawable(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getDrawable(paramString);
  }
  
  public static JSONArray getJSONArray(String paramString) {
    return getJSONArray(paramString, getDefaultCacheDiskUtils());
  }
  
  public static JSONArray getJSONArray(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getJSONArray(paramString);
  }
  
  public static JSONArray getJSONArray(String paramString, JSONArray paramJSONArray) {
    return getJSONArray(paramString, paramJSONArray, getDefaultCacheDiskUtils());
  }
  
  public static JSONArray getJSONArray(String paramString, JSONArray paramJSONArray, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getJSONArray(paramString, paramJSONArray);
  }
  
  public static JSONObject getJSONObject(String paramString) {
    return getJSONObject(paramString, getDefaultCacheDiskUtils());
  }
  
  public static JSONObject getJSONObject(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getJSONObject(paramString);
  }
  
  public static JSONObject getJSONObject(String paramString, JSONObject paramJSONObject) {
    return getJSONObject(paramString, paramJSONObject, getDefaultCacheDiskUtils());
  }
  
  public static JSONObject getJSONObject(String paramString, JSONObject paramJSONObject, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getJSONObject(paramString, paramJSONObject);
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator) {
    return getParcelable(paramString, paramCreator, getDefaultCacheDiskUtils());
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getParcelable(paramString, paramCreator);
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, T paramT) {
    return getParcelable(paramString, paramCreator, paramT, getDefaultCacheDiskUtils());
  }
  
  public static <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, T paramT, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getParcelable(paramString, paramCreator, paramT);
  }
  
  public static Object getSerializable(String paramString) {
    return getSerializable(paramString, getDefaultCacheDiskUtils());
  }
  
  public static Object getSerializable(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getSerializable(paramString);
  }
  
  public static Object getSerializable(String paramString, Object paramObject) {
    return getSerializable(paramString, paramObject, getDefaultCacheDiskUtils());
  }
  
  public static Object getSerializable(String paramString, Object paramObject, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getSerializable(paramString, paramObject);
  }
  
  public static String getString(String paramString) {
    return getString(paramString, getDefaultCacheDiskUtils());
  }
  
  public static String getString(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getString(paramString);
  }
  
  public static String getString(String paramString1, String paramString2) {
    return getString(paramString1, paramString2, getDefaultCacheDiskUtils());
  }
  
  public static String getString(String paramString1, String paramString2, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.getString(paramString1, paramString2);
  }
  
  public static void put(String paramString, Bitmap paramBitmap) {
    put(paramString, paramBitmap, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Bitmap paramBitmap, int paramInt) {
    put(paramString, paramBitmap, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Bitmap paramBitmap, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramBitmap, paramInt);
  }
  
  public static void put(String paramString, Bitmap paramBitmap, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramBitmap);
  }
  
  public static void put(String paramString, Drawable paramDrawable) {
    put(paramString, paramDrawable, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Drawable paramDrawable, int paramInt) {
    put(paramString, paramDrawable, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Drawable paramDrawable, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramDrawable, paramInt);
  }
  
  public static void put(String paramString, Drawable paramDrawable, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramDrawable);
  }
  
  public static void put(String paramString, Parcelable paramParcelable) {
    put(paramString, paramParcelable, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Parcelable paramParcelable, int paramInt) {
    put(paramString, paramParcelable, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Parcelable paramParcelable, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramParcelable, paramInt);
  }
  
  public static void put(String paramString, Parcelable paramParcelable, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramParcelable);
  }
  
  public static void put(String paramString, Serializable paramSerializable) {
    put(paramString, paramSerializable, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Serializable paramSerializable, int paramInt) {
    put(paramString, paramSerializable, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, Serializable paramSerializable, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramSerializable, paramInt);
  }
  
  public static void put(String paramString, Serializable paramSerializable, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramSerializable);
  }
  
  public static void put(String paramString1, String paramString2) {
    put(paramString1, paramString2, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString1, String paramString2, int paramInt) {
    put(paramString1, paramString2, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString1, String paramString2, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString1, paramString2, paramInt);
  }
  
  public static void put(String paramString1, String paramString2, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString1, paramString2);
  }
  
  public static void put(String paramString, JSONArray paramJSONArray) {
    put(paramString, paramJSONArray, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, JSONArray paramJSONArray, int paramInt) {
    put(paramString, paramJSONArray, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, JSONArray paramJSONArray, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramJSONArray, paramInt);
  }
  
  public static void put(String paramString, JSONArray paramJSONArray, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramJSONArray);
  }
  
  public static void put(String paramString, JSONObject paramJSONObject) {
    put(paramString, paramJSONObject, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, JSONObject paramJSONObject, int paramInt) {
    put(paramString, paramJSONObject, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, JSONObject paramJSONObject, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramJSONObject, paramInt);
  }
  
  public static void put(String paramString, JSONObject paramJSONObject, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramJSONObject);
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte) {
    put(paramString, paramArrayOfbyte, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte, int paramInt) {
    put(paramString, paramArrayOfbyte, paramInt, getDefaultCacheDiskUtils());
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte, int paramInt, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramArrayOfbyte, paramInt);
  }
  
  public static void put(String paramString, byte[] paramArrayOfbyte, CacheDiskUtils paramCacheDiskUtils) {
    paramCacheDiskUtils.put(paramString, paramArrayOfbyte);
  }
  
  public static boolean remove(String paramString) {
    return remove(paramString, getDefaultCacheDiskUtils());
  }
  
  public static boolean remove(String paramString, CacheDiskUtils paramCacheDiskUtils) {
    return paramCacheDiskUtils.remove(paramString);
  }
  
  public static void setDefaultCacheDiskUtils(CacheDiskUtils paramCacheDiskUtils) {
    sDefaultCacheDiskUtils = paramCacheDiskUtils;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CacheDiskStaticUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */