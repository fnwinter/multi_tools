package com.blankj.utilcode.util;

import androidx.collection.LruCache;
import com.blankj.utilcode.constant.CacheConstants;
import java.util.HashMap;
import java.util.Map;

public final class CacheMemoryUtils implements CacheConstants {
  private static final Map<String, CacheMemoryUtils> CACHE_MAP = new HashMap<>();
  
  private static final int DEFAULT_MAX_COUNT = 256;
  
  private final String mCacheKey;
  
  private final LruCache<String, CacheValue> mMemoryCache;
  
  private CacheMemoryUtils(String paramString, LruCache<String, CacheValue> paramLruCache) {
    this.mCacheKey = paramString;
    this.mMemoryCache = paramLruCache;
  }
  
  public static CacheMemoryUtils getInstance() {
    return getInstance(256);
  }
  
  public static CacheMemoryUtils getInstance(int paramInt) {
    return getInstance(String.valueOf(paramInt), paramInt);
  }
  
  public static CacheMemoryUtils getInstance(String paramString, int paramInt) {
    // Byte code:
    //   0: getstatic com/blankj/utilcode/util/CacheMemoryUtils.CACHE_MAP : Ljava/util/Map;
    //   3: astore #4
    //   5: aload #4
    //   7: aload_0
    //   8: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   13: checkcast com/blankj/utilcode/util/CacheMemoryUtils
    //   16: astore_3
    //   17: aload_3
    //   18: astore_2
    //   19: aload_3
    //   20: ifnonnull -> 85
    //   23: ldc com/blankj/utilcode/util/CacheMemoryUtils
    //   25: monitorenter
    //   26: aload #4
    //   28: aload_0
    //   29: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   34: checkcast com/blankj/utilcode/util/CacheMemoryUtils
    //   37: astore_3
    //   38: aload_3
    //   39: astore_2
    //   40: aload_3
    //   41: ifnonnull -> 73
    //   44: new com/blankj/utilcode/util/CacheMemoryUtils
    //   47: astore_2
    //   48: new androidx/collection/LruCache
    //   51: astore_3
    //   52: aload_3
    //   53: iload_1
    //   54: invokespecial <init> : (I)V
    //   57: aload_2
    //   58: aload_0
    //   59: aload_3
    //   60: invokespecial <init> : (Ljava/lang/String;Landroidx/collection/LruCache;)V
    //   63: aload #4
    //   65: aload_0
    //   66: aload_2
    //   67: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   72: pop
    //   73: ldc com/blankj/utilcode/util/CacheMemoryUtils
    //   75: monitorexit
    //   76: goto -> 85
    //   79: astore_0
    //   80: ldc com/blankj/utilcode/util/CacheMemoryUtils
    //   82: monitorexit
    //   83: aload_0
    //   84: athrow
    //   85: aload_2
    //   86: areturn
    // Exception table:
    //   from	to	target	type
    //   26	38	79	finally
    //   44	73	79	finally
    //   73	76	79	finally
    //   80	83	79	finally
  }
  
  public void clear() {
    this.mMemoryCache.evictAll();
  }
  
  public <T> T get(String paramString) {
    return get(paramString, null);
  }
  
  public <T> T get(String paramString, T paramT) {
    CacheValue cacheValue = (CacheValue)this.mMemoryCache.get(paramString);
    if (cacheValue == null)
      return paramT; 
    if (cacheValue.dueTime == -1L || cacheValue.dueTime >= System.currentTimeMillis())
      return (T)cacheValue.value; 
    this.mMemoryCache.remove(paramString);
    return paramT;
  }
  
  public int getCacheCount() {
    return this.mMemoryCache.size();
  }
  
  public void put(String paramString, Object paramObject) {
    put(paramString, paramObject, -1);
  }
  
  public void put(String paramString, Object paramObject, int paramInt) {
    long l;
    if (paramObject == null)
      return; 
    if (paramInt < 0) {
      l = -1L;
    } else {
      l = System.currentTimeMillis() + (paramInt * 1000);
    } 
    this.mMemoryCache.put(paramString, new CacheValue(l, paramObject));
  }
  
  public Object remove(String paramString) {
    CacheValue cacheValue = (CacheValue)this.mMemoryCache.remove(paramString);
    return (cacheValue == null) ? null : cacheValue.value;
  }
  
  public String toString() {
    return this.mCacheKey + "@" + Integer.toHexString(hashCode());
  }
  
  private static final class CacheValue {
    long dueTime;
    
    Object value;
    
    CacheValue(long param1Long, Object param1Object) {
      this.dueTime = param1Long;
      this.value = param1Object;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CacheMemoryUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */