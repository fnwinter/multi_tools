package com.blankj.utilcode.util;

import android.util.Pair;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.TreeMap;

public class MapUtils {
  private MapUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static <K, V> void forAllDo(Map<K, V> paramMap, Closure<K, V> paramClosure) {
    if (paramMap != null && paramClosure != null)
      for (Map.Entry<K, V> entry : paramMap.entrySet())
        paramClosure.execute((K)entry.getKey(), (V)entry.getValue());  
  }
  
  public static boolean isEmpty(Map paramMap) {
    return (paramMap == null || paramMap.size() == 0);
  }
  
  public static boolean isNotEmpty(Map paramMap) {
    return isEmpty(paramMap) ^ true;
  }
  
  @SafeVarargs
  public static <K, V> HashMap<K, V> newHashMap(Pair<K, V>... paramVarArgs) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        Pair<K, V> pair = paramVarArgs[b];
        if (pair != null)
          hashMap.put(pair.first, pair.second); 
      } 
    } 
    return (HashMap)hashMap;
  }
  
  @SafeVarargs
  public static <K, V> Hashtable<K, V> newHashTable(Pair<K, V>... paramVarArgs) {
    Hashtable<Object, Object> hashtable = new Hashtable<>();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        Pair<K, V> pair = paramVarArgs[b];
        if (pair != null)
          hashtable.put(pair.first, pair.second); 
      } 
    } 
    return (Hashtable)hashtable;
  }
  
  @SafeVarargs
  public static <K, V> LinkedHashMap<K, V> newLinkedHashMap(Pair<K, V>... paramVarArgs) {
    LinkedHashMap<Object, Object> linkedHashMap = new LinkedHashMap<>();
    if (paramVarArgs != null && paramVarArgs.length != 0) {
      int i = paramVarArgs.length;
      for (byte b = 0; b < i; b++) {
        Pair<K, V> pair = paramVarArgs[b];
        if (pair != null)
          linkedHashMap.put(pair.first, pair.second); 
      } 
    } 
    return (LinkedHashMap)linkedHashMap;
  }
  
  @SafeVarargs
  public static <K, V> TreeMap<K, V> newTreeMap(Comparator<K> paramComparator, Pair<K, V>... paramVarArgs) {
    if (paramComparator != null) {
      TreeMap<K, Object> treeMap = new TreeMap<>(paramComparator);
      if (paramVarArgs != null && paramVarArgs.length != 0) {
        int i = paramVarArgs.length;
        for (byte b = 0; b < i; b++) {
          Pair<K, V> pair = paramVarArgs[b];
          if (pair != null)
            treeMap.put((K)pair.first, pair.second); 
        } 
      } 
      return (TreeMap)treeMap;
    } 
    throw new IllegalArgumentException("comparator must not be null");
  }
  
  @SafeVarargs
  public static <K, V> Map<K, V> newUnmodifiableMap(Pair<K, V>... paramVarArgs) {
    return Collections.unmodifiableMap(newHashMap((Pair<? extends K, ? extends V>[])paramVarArgs));
  }
  
  public static int size(Map paramMap) {
    return (paramMap == null) ? 0 : paramMap.size();
  }
  
  public static String toString(Map paramMap) {
    return (paramMap == null) ? "null" : paramMap.toString();
  }
  
  public static <K1, V1, K2, V2> Map<K2, V2> transform(Map<K1, V1> paramMap, Transformer<K1, V1, K2, V2> paramTransformer) {
    if (paramMap != null && paramTransformer != null)
      try {
        Map<K2, V2> map = (Map)paramMap.getClass().newInstance();
        Closure<K1, V1> closure = new Closure<K1, V1>() {
            final Map val$transMap;
            
            final MapUtils.Transformer val$transformer;
            
            public void execute(K1 param1K1, V1 param1V1) {
              Pair pair = transformer.transform(param1K1, param1V1);
              transMap.put(pair.first, pair.second);
            }
          };
        super(paramTransformer, map);
        forAllDo(paramMap, closure);
        return map;
      } catch (IllegalAccessException illegalAccessException) {
        illegalAccessException.printStackTrace();
      } catch (InstantiationException instantiationException) {
        instantiationException.printStackTrace();
      }  
    return null;
  }
  
  public static interface Closure<K, V> {
    void execute(K param1K, V param1V);
  }
  
  public static interface Transformer<K1, V1, K2, V2> {
    Pair<K2, V2> transform(K1 param1K1, V1 param1V1);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\MapUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */