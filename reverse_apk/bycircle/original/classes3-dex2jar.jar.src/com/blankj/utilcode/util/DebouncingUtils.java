package com.blankj.utilcode.util;

import android.os.SystemClock;
import android.text.TextUtils;
import android.view.View;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class DebouncingUtils {
  private static final int CACHE_SIZE = 64;
  
  private static final long DEBOUNCING_DEFAULT_VALUE = 1000L;
  
  private static final Map<String, Long> KEY_MILLIS_MAP = new ConcurrentHashMap<>(64);
  
  private DebouncingUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static void clearIfNecessary(long paramLong) {
    Map<String, Long> map = KEY_MILLIS_MAP;
    if (map.size() < 64)
      return; 
    Iterator<Map.Entry> iterator = map.entrySet().iterator();
    while (iterator.hasNext()) {
      if (paramLong >= ((Long)((Map.Entry)iterator.next()).getValue()).longValue())
        iterator.remove(); 
    } 
  }
  
  public static boolean isValid(View paramView) {
    return isValid(paramView, 1000L);
  }
  
  public static boolean isValid(View paramView, long paramLong) {
    return isValid(String.valueOf(paramView.hashCode()), paramLong);
  }
  
  public static boolean isValid(String paramString, long paramLong) {
    if (!TextUtils.isEmpty(paramString)) {
      if (paramLong >= 0L) {
        long l = SystemClock.elapsedRealtime();
        clearIfNecessary(l);
        Map<String, Long> map = KEY_MILLIS_MAP;
        Long long_ = map.get(paramString);
        if (long_ == null || l >= long_.longValue()) {
          map.put(paramString, Long.valueOf(l + paramLong));
          return true;
        } 
        return false;
      } 
      throw new IllegalArgumentException("The duration is less than 0.");
    } 
    throw new IllegalArgumentException("The key is null.");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\DebouncingUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */