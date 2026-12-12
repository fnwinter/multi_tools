package com.blankj.utilcode.util;

public final class CacheMemoryStaticUtils {
  private static CacheMemoryUtils sDefaultCacheMemoryUtils;
  
  public static void clear() {
    clear(getDefaultCacheMemoryUtils());
  }
  
  public static void clear(CacheMemoryUtils paramCacheMemoryUtils) {
    paramCacheMemoryUtils.clear();
  }
  
  public static <T> T get(String paramString) {
    return get(paramString, getDefaultCacheMemoryUtils());
  }
  
  public static <T> T get(String paramString, CacheMemoryUtils paramCacheMemoryUtils) {
    return paramCacheMemoryUtils.get(paramString);
  }
  
  public static <T> T get(String paramString, T paramT) {
    return get(paramString, paramT, getDefaultCacheMemoryUtils());
  }
  
  public static <T> T get(String paramString, T paramT, CacheMemoryUtils paramCacheMemoryUtils) {
    return paramCacheMemoryUtils.get(paramString, paramT);
  }
  
  public static int getCacheCount() {
    return getCacheCount(getDefaultCacheMemoryUtils());
  }
  
  public static int getCacheCount(CacheMemoryUtils paramCacheMemoryUtils) {
    return paramCacheMemoryUtils.getCacheCount();
  }
  
  private static CacheMemoryUtils getDefaultCacheMemoryUtils() {
    CacheMemoryUtils cacheMemoryUtils = sDefaultCacheMemoryUtils;
    if (cacheMemoryUtils == null)
      cacheMemoryUtils = CacheMemoryUtils.getInstance(); 
    return cacheMemoryUtils;
  }
  
  public static void put(String paramString, Object paramObject) {
    put(paramString, paramObject, getDefaultCacheMemoryUtils());
  }
  
  public static void put(String paramString, Object paramObject, int paramInt) {
    put(paramString, paramObject, paramInt, getDefaultCacheMemoryUtils());
  }
  
  public static void put(String paramString, Object paramObject, int paramInt, CacheMemoryUtils paramCacheMemoryUtils) {
    paramCacheMemoryUtils.put(paramString, paramObject, paramInt);
  }
  
  public static void put(String paramString, Object paramObject, CacheMemoryUtils paramCacheMemoryUtils) {
    paramCacheMemoryUtils.put(paramString, paramObject);
  }
  
  public static Object remove(String paramString) {
    return remove(paramString, getDefaultCacheMemoryUtils());
  }
  
  public static Object remove(String paramString, CacheMemoryUtils paramCacheMemoryUtils) {
    return paramCacheMemoryUtils.remove(paramString);
  }
  
  public static void setDefaultCacheMemoryUtils(CacheMemoryUtils paramCacheMemoryUtils) {
    sDefaultCacheMemoryUtils = paramCacheMemoryUtils;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CacheMemoryStaticUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */