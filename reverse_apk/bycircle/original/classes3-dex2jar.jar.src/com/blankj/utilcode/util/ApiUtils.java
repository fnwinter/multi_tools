package com.blankj.utilcode.util;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public final class ApiUtils {
  private static final String TAG = "ApiUtils";
  
  private Map<Class, BaseApi> mApiMap = (Map)new ConcurrentHashMap<>();
  
  private Map<Class, Class> mInjectApiImplMap = (Map)new HashMap<>();
  
  private ApiUtils() {
    init();
  }
  
  public static <T extends BaseApi> T getApi(Class<T> paramClass) {
    return (T)getInstance().<BaseApi>getApiInner(paramClass);
  }
  
  private <Result> Result getApiInner(Class paramClass) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mApiMap : Ljava/util/Map;
    //   4: aload_1
    //   5: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   10: checkcast com/blankj/utilcode/util/ApiUtils$BaseApi
    //   13: astore_2
    //   14: aload_2
    //   15: ifnull -> 20
    //   18: aload_2
    //   19: areturn
    //   20: aload_1
    //   21: monitorenter
    //   22: aload_0
    //   23: getfield mApiMap : Ljava/util/Map;
    //   26: aload_1
    //   27: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   32: checkcast com/blankj/utilcode/util/ApiUtils$BaseApi
    //   35: astore_2
    //   36: aload_2
    //   37: ifnull -> 44
    //   40: aload_1
    //   41: monitorexit
    //   42: aload_2
    //   43: areturn
    //   44: aload_0
    //   45: getfield mInjectApiImplMap : Ljava/util/Map;
    //   48: aload_1
    //   49: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   54: checkcast java/lang/Class
    //   57: astore_2
    //   58: aload_2
    //   59: ifnull -> 120
    //   62: aload_2
    //   63: invokevirtual newInstance : ()Ljava/lang/Object;
    //   66: checkcast com/blankj/utilcode/util/ApiUtils$BaseApi
    //   69: astore_3
    //   70: aload_0
    //   71: getfield mApiMap : Ljava/util/Map;
    //   74: aload_1
    //   75: aload_3
    //   76: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   81: pop
    //   82: aload_1
    //   83: monitorexit
    //   84: aload_3
    //   85: areturn
    //   86: astore_3
    //   87: new java/lang/StringBuilder
    //   90: astore_3
    //   91: aload_3
    //   92: ldc 'The <'
    //   94: invokespecial <init> : (Ljava/lang/String;)V
    //   97: ldc 'ApiUtils'
    //   99: aload_3
    //   100: aload_2
    //   101: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   104: ldc '> has no parameterless constructor.'
    //   106: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   109: invokevirtual toString : ()Ljava/lang/String;
    //   112: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   115: pop
    //   116: aload_1
    //   117: monitorexit
    //   118: aconst_null
    //   119: areturn
    //   120: new java/lang/StringBuilder
    //   123: astore_2
    //   124: aload_2
    //   125: ldc 'The <'
    //   127: invokespecial <init> : (Ljava/lang/String;)V
    //   130: ldc 'ApiUtils'
    //   132: aload_2
    //   133: aload_1
    //   134: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   137: ldc '> doesn't implement.'
    //   139: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   142: invokevirtual toString : ()Ljava/lang/String;
    //   145: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   148: pop
    //   149: aload_1
    //   150: monitorexit
    //   151: aconst_null
    //   152: areturn
    //   153: astore_2
    //   154: aload_1
    //   155: monitorexit
    //   156: aload_2
    //   157: athrow
    // Exception table:
    //   from	to	target	type
    //   22	36	153	finally
    //   40	42	153	finally
    //   44	58	153	finally
    //   62	82	86	java/lang/Exception
    //   62	82	153	finally
    //   82	84	153	finally
    //   87	118	153	finally
    //   120	151	153	finally
    //   154	156	153	finally
  }
  
  private static ApiUtils getInstance() {
    return LazyHolder.INSTANCE;
  }
  
  private void init() {}
  
  public static void register(Class<? extends BaseApi> paramClass) {
    if (paramClass == null)
      return; 
    getInstance().registerImpl(paramClass);
  }
  
  private void registerImpl(Class paramClass) {
    this.mInjectApiImplMap.put(paramClass.getSuperclass(), paramClass);
  }
  
  public static String toString_() {
    return getInstance().toString();
  }
  
  public String toString() {
    return "ApiUtils: " + this.mInjectApiImplMap;
  }
  
  @Retention(RetentionPolicy.CLASS)
  @Target({ElementType.TYPE})
  public static @interface Api {
    boolean isMock() default false;
  }
  
  public static class BaseApi {}
  
  private static class LazyHolder {
    private static final ApiUtils INSTANCE = new ApiUtils();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ApiUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */