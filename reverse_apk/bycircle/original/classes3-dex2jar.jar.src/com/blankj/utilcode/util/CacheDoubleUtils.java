package com.blankj.utilcode.util;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import com.blankj.utilcode.constant.CacheConstants;
import java.io.Serializable;
import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

public final class CacheDoubleUtils implements CacheConstants {
  private static final Map<String, CacheDoubleUtils> CACHE_MAP = new HashMap<>();
  
  private final CacheDiskUtils mCacheDiskUtils;
  
  private final CacheMemoryUtils mCacheMemoryUtils;
  
  private CacheDoubleUtils(CacheMemoryUtils paramCacheMemoryUtils, CacheDiskUtils paramCacheDiskUtils) {
    this.mCacheMemoryUtils = paramCacheMemoryUtils;
    this.mCacheDiskUtils = paramCacheDiskUtils;
  }
  
  public static CacheDoubleUtils getInstance() {
    return getInstance(CacheMemoryUtils.getInstance(), CacheDiskUtils.getInstance());
  }
  
  public static CacheDoubleUtils getInstance(CacheMemoryUtils paramCacheMemoryUtils, CacheDiskUtils paramCacheDiskUtils) {
    // Byte code:
    //   0: new java/lang/StringBuilder
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: aload_1
    //   8: invokevirtual toString : ()Ljava/lang/String;
    //   11: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   14: ldc '_'
    //   16: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   19: aload_0
    //   20: invokevirtual toString : ()Ljava/lang/String;
    //   23: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   26: invokevirtual toString : ()Ljava/lang/String;
    //   29: astore #5
    //   31: getstatic com/blankj/utilcode/util/CacheDoubleUtils.CACHE_MAP : Ljava/util/Map;
    //   34: astore #4
    //   36: aload #4
    //   38: aload #5
    //   40: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   45: checkcast com/blankj/utilcode/util/CacheDoubleUtils
    //   48: astore_3
    //   49: aload_3
    //   50: astore_2
    //   51: aload_3
    //   52: ifnonnull -> 110
    //   55: ldc com/blankj/utilcode/util/CacheDoubleUtils
    //   57: monitorenter
    //   58: aload #4
    //   60: aload #5
    //   62: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   67: checkcast com/blankj/utilcode/util/CacheDoubleUtils
    //   70: astore_3
    //   71: aload_3
    //   72: astore_2
    //   73: aload_3
    //   74: ifnonnull -> 98
    //   77: new com/blankj/utilcode/util/CacheDoubleUtils
    //   80: astore_2
    //   81: aload_2
    //   82: aload_0
    //   83: aload_1
    //   84: invokespecial <init> : (Lcom/blankj/utilcode/util/CacheMemoryUtils;Lcom/blankj/utilcode/util/CacheDiskUtils;)V
    //   87: aload #4
    //   89: aload #5
    //   91: aload_2
    //   92: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   97: pop
    //   98: ldc com/blankj/utilcode/util/CacheDoubleUtils
    //   100: monitorexit
    //   101: goto -> 110
    //   104: astore_0
    //   105: ldc com/blankj/utilcode/util/CacheDoubleUtils
    //   107: monitorexit
    //   108: aload_0
    //   109: athrow
    //   110: aload_2
    //   111: areturn
    // Exception table:
    //   from	to	target	type
    //   58	71	104	finally
    //   77	98	104	finally
    //   98	101	104	finally
    //   105	108	104	finally
  }
  
  public void clear() {
    this.mCacheMemoryUtils.clear();
    this.mCacheDiskUtils.clear();
  }
  
  public Bitmap getBitmap(String paramString) {
    return getBitmap(paramString, null);
  }
  
  public Bitmap getBitmap(String paramString, Bitmap paramBitmap) {
    Bitmap bitmap = this.mCacheMemoryUtils.<Bitmap>get(paramString);
    if (bitmap != null)
      return bitmap; 
    bitmap = this.mCacheDiskUtils.getBitmap(paramString);
    if (bitmap != null) {
      this.mCacheMemoryUtils.put(paramString, bitmap);
      return bitmap;
    } 
    return paramBitmap;
  }
  
  public byte[] getBytes(String paramString) {
    return getBytes(paramString, null);
  }
  
  public byte[] getBytes(String paramString, byte[] paramArrayOfbyte) {
    byte[] arrayOfByte = this.mCacheMemoryUtils.<byte[]>get(paramString);
    if (arrayOfByte != null)
      return arrayOfByte; 
    arrayOfByte = this.mCacheDiskUtils.getBytes(paramString);
    if (arrayOfByte != null) {
      this.mCacheMemoryUtils.put(paramString, arrayOfByte);
      return arrayOfByte;
    } 
    return paramArrayOfbyte;
  }
  
  public int getCacheDiskCount() {
    return this.mCacheDiskUtils.getCacheCount();
  }
  
  public long getCacheDiskSize() {
    return this.mCacheDiskUtils.getCacheSize();
  }
  
  public int getCacheMemoryCount() {
    return this.mCacheMemoryUtils.getCacheCount();
  }
  
  public Drawable getDrawable(String paramString) {
    return getDrawable(paramString, null);
  }
  
  public Drawable getDrawable(String paramString, Drawable paramDrawable) {
    Drawable drawable = this.mCacheMemoryUtils.<Drawable>get(paramString);
    if (drawable != null)
      return drawable; 
    drawable = this.mCacheDiskUtils.getDrawable(paramString);
    if (drawable != null) {
      this.mCacheMemoryUtils.put(paramString, drawable);
      return drawable;
    } 
    return paramDrawable;
  }
  
  public JSONArray getJSONArray(String paramString) {
    return getJSONArray(paramString, null);
  }
  
  public JSONArray getJSONArray(String paramString, JSONArray paramJSONArray) {
    JSONArray jSONArray = this.mCacheMemoryUtils.<JSONArray>get(paramString);
    if (jSONArray != null)
      return jSONArray; 
    jSONArray = this.mCacheDiskUtils.getJSONArray(paramString);
    if (jSONArray != null) {
      this.mCacheMemoryUtils.put(paramString, jSONArray);
      return jSONArray;
    } 
    return paramJSONArray;
  }
  
  public JSONObject getJSONObject(String paramString) {
    return getJSONObject(paramString, null);
  }
  
  public JSONObject getJSONObject(String paramString, JSONObject paramJSONObject) {
    JSONObject jSONObject = this.mCacheMemoryUtils.<JSONObject>get(paramString);
    if (jSONObject != null)
      return jSONObject; 
    jSONObject = this.mCacheDiskUtils.getJSONObject(paramString);
    if (jSONObject != null) {
      this.mCacheMemoryUtils.put(paramString, jSONObject);
      return jSONObject;
    } 
    return paramJSONObject;
  }
  
  public <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator) {
    return getParcelable(paramString, paramCreator, null);
  }
  
  public <T> T getParcelable(String paramString, Parcelable.Creator<T> paramCreator, T paramT) {
    T t = (T)this.mCacheMemoryUtils.get(paramString);
    if (t != null)
      return t; 
    paramCreator = this.mCacheDiskUtils.getParcelable(paramString, (Parcelable.Creator)paramCreator);
    if (paramCreator != null) {
      this.mCacheMemoryUtils.put(paramString, paramCreator);
      return (T)paramCreator;
    } 
    return paramT;
  }
  
  public Object getSerializable(String paramString) {
    return getSerializable(paramString, null);
  }
  
  public Object getSerializable(String paramString, Object paramObject) {
    Object object = this.mCacheMemoryUtils.get(paramString);
    if (object != null)
      return object; 
    object = this.mCacheDiskUtils.getSerializable(paramString);
    if (object != null) {
      this.mCacheMemoryUtils.put(paramString, object);
      return object;
    } 
    return paramObject;
  }
  
  public String getString(String paramString) {
    return getString(paramString, null);
  }
  
  public String getString(String paramString1, String paramString2) {
    String str = this.mCacheMemoryUtils.<String>get(paramString1);
    if (str != null)
      return str; 
    str = this.mCacheDiskUtils.getString(paramString1);
    if (str != null) {
      this.mCacheMemoryUtils.put(paramString1, str);
      return str;
    } 
    return paramString2;
  }
  
  public void put(String paramString, Bitmap paramBitmap) {
    put(paramString, paramBitmap, -1);
  }
  
  public void put(String paramString, Bitmap paramBitmap, int paramInt) {
    this.mCacheMemoryUtils.put(paramString, paramBitmap, paramInt);
    this.mCacheDiskUtils.put(paramString, paramBitmap, paramInt);
  }
  
  public void put(String paramString, Drawable paramDrawable) {
    put(paramString, paramDrawable, -1);
  }
  
  public void put(String paramString, Drawable paramDrawable, int paramInt) {
    this.mCacheMemoryUtils.put(paramString, paramDrawable, paramInt);
    this.mCacheDiskUtils.put(paramString, paramDrawable, paramInt);
  }
  
  public void put(String paramString, Parcelable paramParcelable) {
    put(paramString, paramParcelable, -1);
  }
  
  public void put(String paramString, Parcelable paramParcelable, int paramInt) {
    this.mCacheMemoryUtils.put(paramString, paramParcelable, paramInt);
    this.mCacheDiskUtils.put(paramString, paramParcelable, paramInt);
  }
  
  public void put(String paramString, Serializable paramSerializable) {
    put(paramString, paramSerializable, -1);
  }
  
  public void put(String paramString, Serializable paramSerializable, int paramInt) {
    this.mCacheMemoryUtils.put(paramString, paramSerializable, paramInt);
    this.mCacheDiskUtils.put(paramString, paramSerializable, paramInt);
  }
  
  public void put(String paramString1, String paramString2) {
    put(paramString1, paramString2, -1);
  }
  
  public void put(String paramString1, String paramString2, int paramInt) {
    this.mCacheMemoryUtils.put(paramString1, paramString2, paramInt);
    this.mCacheDiskUtils.put(paramString1, paramString2, paramInt);
  }
  
  public void put(String paramString, JSONArray paramJSONArray) {
    put(paramString, paramJSONArray, -1);
  }
  
  public void put(String paramString, JSONArray paramJSONArray, int paramInt) {
    this.mCacheMemoryUtils.put(paramString, paramJSONArray, paramInt);
    this.mCacheDiskUtils.put(paramString, paramJSONArray, paramInt);
  }
  
  public void put(String paramString, JSONObject paramJSONObject) {
    put(paramString, paramJSONObject, -1);
  }
  
  public void put(String paramString, JSONObject paramJSONObject, int paramInt) {
    this.mCacheMemoryUtils.put(paramString, paramJSONObject, paramInt);
    this.mCacheDiskUtils.put(paramString, paramJSONObject, paramInt);
  }
  
  public void put(String paramString, byte[] paramArrayOfbyte) {
    put(paramString, paramArrayOfbyte, -1);
  }
  
  public void put(String paramString, byte[] paramArrayOfbyte, int paramInt) {
    this.mCacheMemoryUtils.put(paramString, paramArrayOfbyte, paramInt);
    this.mCacheDiskUtils.put(paramString, paramArrayOfbyte, paramInt);
  }
  
  public void remove(String paramString) {
    this.mCacheMemoryUtils.remove(paramString);
    this.mCacheDiskUtils.remove(paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CacheDoubleUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */