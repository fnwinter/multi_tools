package io.michaelrocks.libphonenumber.android.internal;

import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Pattern;

public class RegexCache {
  private LRUCache<String, Pattern> cache;
  
  public RegexCache(int paramInt) {
    this.cache = new LRUCache<>(paramInt);
  }
  
  boolean containsRegex(String paramString) {
    return this.cache.containsKey(paramString);
  }
  
  public Pattern getPatternForRegex(String paramString) {
    Pattern pattern2 = this.cache.get(paramString);
    Pattern pattern1 = pattern2;
    if (pattern2 == null) {
      pattern1 = Pattern.compile(paramString);
      this.cache.put(paramString, pattern1);
    } 
    return pattern1;
  }
  
  private static class LRUCache<K, V> {
    private LinkedHashMap<K, V> map;
    
    private int size;
    
    public LRUCache(int param1Int) {
      this.size = param1Int;
      this.map = new LinkedHashMap<K, V>(param1Int * 4 / 3 + 1, 0.75F, true) {
          final RegexCache.LRUCache this$0;
          
          protected boolean removeEldestEntry(Map.Entry<K, V> param2Entry) {
            boolean bool;
            if (size() > RegexCache.LRUCache.this.size) {
              bool = true;
            } else {
              bool = false;
            } 
            return bool;
          }
        };
    }
    
    public boolean containsKey(K param1K) {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield map : Ljava/util/LinkedHashMap;
      //   6: aload_1
      //   7: invokevirtual containsKey : (Ljava/lang/Object;)Z
      //   10: istore_2
      //   11: aload_0
      //   12: monitorexit
      //   13: iload_2
      //   14: ireturn
      //   15: astore_1
      //   16: aload_0
      //   17: monitorexit
      //   18: aload_1
      //   19: athrow
      // Exception table:
      //   from	to	target	type
      //   2	11	15	finally
      //   16	18	15	finally
    }
    
    public V get(K param1K) {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield map : Ljava/util/LinkedHashMap;
      //   6: aload_1
      //   7: invokevirtual get : (Ljava/lang/Object;)Ljava/lang/Object;
      //   10: astore_1
      //   11: aload_0
      //   12: monitorexit
      //   13: aload_1
      //   14: areturn
      //   15: astore_1
      //   16: aload_0
      //   17: monitorexit
      //   18: aload_1
      //   19: athrow
      // Exception table:
      //   from	to	target	type
      //   2	11	15	finally
      //   16	18	15	finally
    }
    
    public void put(K param1K, V param1V) {
      // Byte code:
      //   0: aload_0
      //   1: monitorenter
      //   2: aload_0
      //   3: getfield map : Ljava/util/LinkedHashMap;
      //   6: aload_1
      //   7: aload_2
      //   8: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
      //   11: pop
      //   12: aload_0
      //   13: monitorexit
      //   14: return
      //   15: astore_1
      //   16: aload_0
      //   17: monitorexit
      //   18: aload_1
      //   19: athrow
      // Exception table:
      //   from	to	target	type
      //   2	12	15	finally
      //   16	18	15	finally
    }
  }
  
  class null extends LinkedHashMap<K, V> {
    final RegexCache.LRUCache this$0;
    
    null(int param1Int, float param1Float, boolean param1Boolean) {
      super(param1Int, param1Float, param1Boolean);
    }
    
    protected boolean removeEldestEntry(Map.Entry<K, V> param1Entry) {
      boolean bool;
      if (size() > this.this$0.size) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\internal\RegexCache.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */