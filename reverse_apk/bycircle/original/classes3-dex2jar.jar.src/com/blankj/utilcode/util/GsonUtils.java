package com.blankj.utilcode.util;

import android.text.TextUtils;
import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.reflect.TypeToken;
import java.io.Reader;
import java.lang.reflect.Type;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

public final class GsonUtils {
  private static final Map<String, Gson> GSONS = new ConcurrentHashMap<>();
  
  private static final String KEY_DEFAULT = "defaultGson";
  
  private static final String KEY_DELEGATE = "delegateGson";
  
  private static final String KEY_LOG_UTILS = "logUtilsGson";
  
  private GsonUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static Gson createGson() {
    return (new GsonBuilder()).serializeNulls().disableHtmlEscaping().create();
  }
  
  public static <T> T fromJson(Gson paramGson, Reader paramReader, Class<T> paramClass) {
    return (T)paramGson.fromJson(paramReader, paramClass);
  }
  
  public static <T> T fromJson(Gson paramGson, Reader paramReader, Type paramType) {
    return (T)paramGson.fromJson(paramReader, paramType);
  }
  
  public static <T> T fromJson(Gson paramGson, String paramString, Class<T> paramClass) {
    return (T)paramGson.fromJson(paramString, paramClass);
  }
  
  public static <T> T fromJson(Gson paramGson, String paramString, Type paramType) {
    return (T)paramGson.fromJson(paramString, paramType);
  }
  
  public static <T> T fromJson(Reader paramReader, Class<T> paramClass) {
    return fromJson(getGson(), paramReader, paramClass);
  }
  
  public static <T> T fromJson(Reader paramReader, Type paramType) {
    return fromJson(getGson(), paramReader, paramType);
  }
  
  public static <T> T fromJson(String paramString, Class<T> paramClass) {
    return fromJson(getGson(), paramString, paramClass);
  }
  
  public static <T> T fromJson(String paramString, Type paramType) {
    return fromJson(getGson(), paramString, paramType);
  }
  
  public static Type getArrayType(Type paramType) {
    return TypeToken.getArray(paramType).getType();
  }
  
  public static Gson getGson() {
    Map<String, Gson> map = GSONS;
    Gson gson1 = map.get("delegateGson");
    if (gson1 != null)
      return gson1; 
    Gson gson2 = map.get("defaultGson");
    gson1 = gson2;
    if (gson2 == null) {
      gson1 = createGson();
      map.put("defaultGson", gson1);
    } 
    return gson1;
  }
  
  public static Gson getGson(String paramString) {
    return GSONS.get(paramString);
  }
  
  static Gson getGson4LogUtils() {
    Map<String, Gson> map = GSONS;
    Gson gson2 = map.get("logUtilsGson");
    Gson gson1 = gson2;
    if (gson2 == null) {
      gson1 = (new GsonBuilder()).setPrettyPrinting().serializeNulls().create();
      map.put("logUtilsGson", gson1);
    } 
    return gson1;
  }
  
  public static Type getListType(Type paramType) {
    return TypeToken.getParameterized(List.class, new Type[] { paramType }).getType();
  }
  
  public static Type getMapType(Type paramType1, Type paramType2) {
    return TypeToken.getParameterized(Map.class, new Type[] { paramType1, paramType2 }).getType();
  }
  
  public static Type getSetType(Type paramType) {
    return TypeToken.getParameterized(Set.class, new Type[] { paramType }).getType();
  }
  
  public static Type getType(Type paramType, Type... paramVarArgs) {
    return TypeToken.getParameterized(paramType, paramVarArgs).getType();
  }
  
  public static void setGson(String paramString, Gson paramGson) {
    if (!TextUtils.isEmpty(paramString) && paramGson != null)
      GSONS.put(paramString, paramGson); 
  }
  
  public static void setGsonDelegate(Gson paramGson) {
    if (paramGson == null)
      return; 
    GSONS.put("delegateGson", paramGson);
  }
  
  public static String toJson(Gson paramGson, Object paramObject) {
    return paramGson.toJson(paramObject);
  }
  
  public static String toJson(Gson paramGson, Object paramObject, Type paramType) {
    return paramGson.toJson(paramObject, paramType);
  }
  
  public static String toJson(Object paramObject) {
    return toJson(getGson(), paramObject);
  }
  
  public static String toJson(Object paramObject, Type paramType) {
    return toJson(getGson(), paramObject, paramType);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\GsonUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */