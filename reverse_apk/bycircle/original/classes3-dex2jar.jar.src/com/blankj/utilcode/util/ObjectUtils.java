package com.blankj.utilcode.util;

import android.util.LongSparseArray;
import android.util.SparseArray;
import android.util.SparseBooleanArray;
import android.util.SparseIntArray;
import android.util.SparseLongArray;
import androidx.collection.LongSparseArray;
import androidx.collection.SimpleArrayMap;
import java.lang.reflect.Array;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Map;

public final class ObjectUtils {
  private ObjectUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static <T> int compare(T paramT1, T paramT2, Comparator<? super T> paramComparator) {
    int i;
    if (paramT1 == paramT2) {
      i = 0;
    } else {
      i = paramComparator.compare(paramT1, paramT2);
    } 
    return i;
  }
  
  public static boolean equals(Object paramObject1, Object paramObject2) {
    return (paramObject1 == paramObject2 || (paramObject1 != null && paramObject1.equals(paramObject2)));
  }
  
  public static <T> T getOrDefault(T paramT1, T paramT2) {
    return (paramT1 == null) ? paramT2 : paramT1;
  }
  
  public static int hashCode(Object paramObject) {
    boolean bool;
    if (paramObject != null) {
      bool = paramObject.hashCode();
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static int hashCodes(Object... paramVarArgs) {
    return Arrays.hashCode(paramVarArgs);
  }
  
  public static boolean isEmpty(LongSparseArray paramLongSparseArray) {
    return (paramLongSparseArray == null || paramLongSparseArray.size() == 0);
  }
  
  public static boolean isEmpty(SparseArray paramSparseArray) {
    return (paramSparseArray == null || paramSparseArray.size() == 0);
  }
  
  public static boolean isEmpty(SparseBooleanArray paramSparseBooleanArray) {
    return (paramSparseBooleanArray == null || paramSparseBooleanArray.size() == 0);
  }
  
  public static boolean isEmpty(SparseIntArray paramSparseIntArray) {
    return (paramSparseIntArray == null || paramSparseIntArray.size() == 0);
  }
  
  public static boolean isEmpty(SparseLongArray paramSparseLongArray) {
    return (paramSparseLongArray == null || paramSparseLongArray.size() == 0);
  }
  
  public static boolean isEmpty(LongSparseArray paramLongSparseArray) {
    return (paramLongSparseArray == null || paramLongSparseArray.size() == 0);
  }
  
  public static boolean isEmpty(SimpleArrayMap paramSimpleArrayMap) {
    return (paramSimpleArrayMap == null || paramSimpleArrayMap.isEmpty());
  }
  
  public static boolean isEmpty(CharSequence paramCharSequence) {
    return (paramCharSequence == null || paramCharSequence.toString().length() == 0);
  }
  
  public static boolean isEmpty(Object paramObject) {
    return (paramObject == null) ? true : ((paramObject.getClass().isArray() && Array.getLength(paramObject) == 0) ? true : ((paramObject instanceof CharSequence && paramObject.toString().length() == 0) ? true : ((paramObject instanceof Collection && ((Collection)paramObject).isEmpty()) ? true : ((paramObject instanceof Map && ((Map)paramObject).isEmpty()) ? true : ((paramObject instanceof SimpleArrayMap && ((SimpleArrayMap)paramObject).isEmpty()) ? true : ((paramObject instanceof SparseArray && ((SparseArray)paramObject).size() == 0) ? true : ((paramObject instanceof SparseBooleanArray && ((SparseBooleanArray)paramObject).size() == 0) ? true : ((paramObject instanceof SparseIntArray && ((SparseIntArray)paramObject).size() == 0) ? true : ((paramObject instanceof SparseLongArray && ((SparseLongArray)paramObject).size() == 0) ? true : ((paramObject instanceof LongSparseArray && ((LongSparseArray)paramObject).size() == 0) ? true : ((paramObject instanceof LongSparseArray && ((LongSparseArray)paramObject).size() == 0))))))))))));
  }
  
  public static boolean isEmpty(Collection paramCollection) {
    return (paramCollection == null || paramCollection.isEmpty());
  }
  
  public static boolean isEmpty(Map paramMap) {
    return (paramMap == null || paramMap.isEmpty());
  }
  
  public static boolean isNotEmpty(LongSparseArray paramLongSparseArray) {
    return isEmpty(paramLongSparseArray) ^ true;
  }
  
  public static boolean isNotEmpty(SparseArray paramSparseArray) {
    return isEmpty(paramSparseArray) ^ true;
  }
  
  public static boolean isNotEmpty(SparseBooleanArray paramSparseBooleanArray) {
    return isEmpty(paramSparseBooleanArray) ^ true;
  }
  
  public static boolean isNotEmpty(SparseIntArray paramSparseIntArray) {
    return isEmpty(paramSparseIntArray) ^ true;
  }
  
  public static boolean isNotEmpty(SparseLongArray paramSparseLongArray) {
    return isEmpty(paramSparseLongArray) ^ true;
  }
  
  public static boolean isNotEmpty(LongSparseArray paramLongSparseArray) {
    return isEmpty(paramLongSparseArray) ^ true;
  }
  
  public static boolean isNotEmpty(SimpleArrayMap paramSimpleArrayMap) {
    return isEmpty(paramSimpleArrayMap) ^ true;
  }
  
  public static boolean isNotEmpty(CharSequence paramCharSequence) {
    return isEmpty(paramCharSequence) ^ true;
  }
  
  public static boolean isNotEmpty(Object paramObject) {
    return isEmpty(paramObject) ^ true;
  }
  
  public static boolean isNotEmpty(Collection paramCollection) {
    return isEmpty(paramCollection) ^ true;
  }
  
  public static boolean isNotEmpty(Map paramMap) {
    return isEmpty(paramMap) ^ true;
  }
  
  public static <T> T requireNonNull(T paramT) {
    paramT.getClass();
    return paramT;
  }
  
  public static <T> T requireNonNull(T paramT, String paramString) {
    if (paramT != null)
      return paramT; 
    throw new NullPointerException(paramString);
  }
  
  public static void requireNonNulls(Object... paramVarArgs) {
    paramVarArgs.getClass();
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++)
      paramVarArgs[b].getClass(); 
  }
  
  public static String toString(Object paramObject) {
    return String.valueOf(paramObject);
  }
  
  public static String toString(Object paramObject, String paramString) {
    if (paramObject != null)
      paramString = paramObject.toString(); 
    return paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ObjectUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */