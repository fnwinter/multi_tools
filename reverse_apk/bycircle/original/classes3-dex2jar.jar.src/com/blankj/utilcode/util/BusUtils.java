package com.blankj.utilcode.util;

import android.util.Log;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CopyOnWriteArraySet;

public final class BusUtils {
  private static final Object NULL = "nULl";
  
  private static final String TAG = "BusUtils";
  
  private final Map<String, Set<Object>> mClassName_BusesMap = new ConcurrentHashMap<>();
  
  private final Map<String, Map<String, Object>> mClassName_Tag_Arg4StickyMap = new ConcurrentHashMap<>();
  
  private final Map<String, List<String>> mClassName_TagsMap = new ConcurrentHashMap<>();
  
  private final Map<String, List<BusInfo>> mTag_BusInfoListMap = new ConcurrentHashMap<>();
  
  private BusUtils() {
    init();
  }
  
  private void consumeSticky(Object paramObject1, String paramString, Object paramObject2) {
    List list = this.mTag_BusInfoListMap.get(paramString);
    if (list == null) {
      Log.e("BusUtils", "The bus of tag <" + paramString + "> is not exists.");
      return;
    } 
    for (BusInfo busInfo : list) {
      if (!busInfo.subClassNames.contains(paramObject1.getClass().getName()) || !busInfo.sticky)
        continue; 
      synchronized (this.mClassName_Tag_Arg4StickyMap) {
        Map map = this.mClassName_Tag_Arg4StickyMap.get(busInfo.className);
        if (map == null || !map.containsKey(paramString))
          continue; 
        invokeBus(paramObject1, paramObject2, busInfo, true);
      } 
    } 
  }
  
  private void consumeStickyIfExist(Object paramObject) {
    Map map = this.mClassName_Tag_Arg4StickyMap.get(paramObject.getClass().getName());
    if (map == null)
      return; 
    synchronized (this.mClassName_Tag_Arg4StickyMap) {
      for (Map.Entry entry : map.entrySet())
        consumeSticky(paramObject, (String)entry.getKey(), entry.getValue()); 
      return;
    } 
  }
  
  private Class getClassName(String paramString) throws ClassNotFoundException {
    paramString.hashCode();
    int i = paramString.hashCode();
    byte b = -1;
    switch (i) {
      case 109413500:
        if (!paramString.equals("short"))
          break; 
        b = 7;
        break;
      case 97526364:
        if (!paramString.equals("float"))
          break; 
        b = 6;
        break;
      case 64711720:
        if (!paramString.equals("boolean"))
          break; 
        b = 5;
        break;
      case 3327612:
        if (!paramString.equals("long"))
          break; 
        b = 4;
        break;
      case 3052374:
        if (!paramString.equals("char"))
          break; 
        b = 3;
        break;
      case 3039496:
        if (!paramString.equals("byte"))
          break; 
        b = 2;
        break;
      case 104431:
        if (!paramString.equals("int"))
          break; 
        b = 1;
        break;
      case -1325958191:
        if (!paramString.equals("double"))
          break; 
        b = 0;
        break;
    } 
    switch (b) {
      default:
        return Class.forName(paramString);
      case 7:
        return short.class;
      case 6:
        return float.class;
      case 5:
        return boolean.class;
      case 4:
        return long.class;
      case 3:
        return char.class;
      case 2:
        return byte.class;
      case 1:
        return int.class;
      case 0:
        break;
    } 
    return double.class;
  }
  
  private static BusUtils getInstance() {
    return LazyHolder.INSTANCE;
  }
  
  private Method getMethodByBusInfo(BusInfo paramBusInfo) {
    try {
      return "".equals(paramBusInfo.paramType) ? Class.forName(paramBusInfo.className).getDeclaredMethod(paramBusInfo.funName, new Class[0]) : Class.forName(paramBusInfo.className).getDeclaredMethod(paramBusInfo.funName, new Class[] { getClassName(paramBusInfo.paramType) });
    } catch (ClassNotFoundException classNotFoundException) {
      classNotFoundException.printStackTrace();
    } catch (NoSuchMethodException noSuchMethodException) {
      noSuchMethodException.printStackTrace();
    } 
    return null;
  }
  
  private void init() {}
  
  private void invokeBus(Object paramObject, BusInfo paramBusInfo, boolean paramBoolean) {
    invokeBus(null, paramObject, paramBusInfo, paramBoolean);
  }
  
  private void invokeBus(Object paramObject1, Object paramObject2, BusInfo paramBusInfo, boolean paramBoolean) {
    if (paramBusInfo.method == null) {
      Method method = getMethodByBusInfo(paramBusInfo);
      if (method == null)
        return; 
      paramBusInfo.method = method;
    } 
    invokeMethod(paramObject1, paramObject2, paramBusInfo, paramBoolean);
  }
  
  private void invokeBuses(Object paramObject, BusInfo paramBusInfo, Set<Object> paramSet) {
    try {
      if (paramObject == NULL) {
        paramObject = paramSet.iterator();
        while (paramObject.hasNext()) {
          paramSet = paramObject.next();
          paramBusInfo.method.invoke(paramSet, new Object[0]);
        } 
      } else {
        for (Object object : paramSet) {
          paramBusInfo.method.invoke(object, new Object[] { paramObject });
        } 
      } 
    } catch (IllegalAccessException illegalAccessException) {
      illegalAccessException.printStackTrace();
    } catch (InvocationTargetException invocationTargetException) {
      invocationTargetException.printStackTrace();
    } 
  }
  
  private void invokeMethod(Object paramObject, BusInfo paramBusInfo, boolean paramBoolean) {
    invokeMethod(null, paramObject, paramBusInfo, paramBoolean);
  }
  
  private void invokeMethod(final Object bus, final Object arg, final BusInfo busInfo, final boolean sticky) {
    bus = new Runnable() {
        final BusUtils this$0;
        
        final Object val$arg;
        
        final Object val$bus;
        
        final BusUtils.BusInfo val$busInfo;
        
        final boolean val$sticky;
        
        public void run() {
          BusUtils.this.realInvokeMethod(bus, arg, busInfo, sticky);
        }
      };
    arg = busInfo.threadMode;
    arg.hashCode();
    int i = arg.hashCode();
    byte b = -1;
    switch (i) {
      case 1980249378:
        if (!arg.equals("CACHED"))
          break; 
        b = 4;
        break;
      case 2358713:
        if (!arg.equals("MAIN"))
          break; 
        b = 3;
        break;
      case 66952:
        if (!arg.equals("CPU"))
          break; 
        b = 2;
        break;
      case 2342:
        if (!arg.equals("IO"))
          break; 
        b = 1;
        break;
      case -1848936376:
        if (!arg.equals("SINGLE"))
          break; 
        b = 0;
        break;
    } 
    switch (b) {
      default:
        bus.run();
        return;
      case 4:
        ThreadUtils.getCachedPool().execute((Runnable)bus);
        return;
      case 3:
        ThreadUtils.runOnUiThread((Runnable)bus);
        return;
      case 2:
        ThreadUtils.getCpuPool().execute((Runnable)bus);
        return;
      case 1:
        ThreadUtils.getIoPool().execute((Runnable)bus);
        return;
      case 0:
        break;
    } 
    ThreadUtils.getSinglePool().execute((Runnable)bus);
  }
  
  public static void post(String paramString) {
    post(paramString, NULL);
  }
  
  public static void post(String paramString, Object paramObject) {
    getInstance().postInner(paramString, paramObject);
  }
  
  private void postInner(String paramString, Object paramObject) {
    postInner(paramString, paramObject, false);
  }
  
  private void postInner(String paramString, Object paramObject, boolean paramBoolean) {
    List list = this.mTag_BusInfoListMap.get(paramString);
    if (list == null) {
      Log.e("BusUtils", "The bus of tag <" + paramString + "> is not exists.");
      if (this.mTag_BusInfoListMap.isEmpty())
        Log.e("BusUtils", "Please check whether the bus plugin is applied."); 
      return;
    } 
    Iterator<BusInfo> iterator = list.iterator();
    while (iterator.hasNext())
      invokeBus(paramObject, iterator.next(), paramBoolean); 
  }
  
  public static void postSticky(String paramString) {
    postSticky(paramString, NULL);
  }
  
  public static void postSticky(String paramString, Object paramObject) {
    getInstance().postStickyInner(paramString, paramObject);
  }
  
  private void postStickyInner(String paramString, Object paramObject) {
    List list = this.mTag_BusInfoListMap.get(paramString);
    if (list == null) {
      Log.e("BusUtils", "The bus of tag <" + paramString + "> is not exists.");
      return;
    } 
    for (BusInfo busInfo : list) {
      if (!busInfo.sticky) {
        invokeBus(paramObject, busInfo, false);
        continue;
      } 
      synchronized (this.mClassName_Tag_Arg4StickyMap) {
        Map<Object, Object> map2 = (Map)this.mClassName_Tag_Arg4StickyMap.get(busInfo.className);
        Map<Object, Object> map1 = map2;
        if (map2 == null) {
          map1 = new ConcurrentHashMap<>();
          super();
          this.mClassName_Tag_Arg4StickyMap.put(busInfo.className, map1);
        } 
        map1.put(paramString, paramObject);
        invokeBus(paramObject, busInfo, true);
      } 
    } 
  }
  
  private void realInvokeMethod(Object<String> paramObject1, Object paramObject2, BusInfo paramBusInfo, boolean paramBoolean) {
    HashSet<Object<String>> hashSet = new HashSet();
    if (paramObject1 == null) {
      paramObject1 = (Object<String>)paramBusInfo.subClassNames.iterator();
      while (paramObject1.hasNext()) {
        String str = paramObject1.next();
        Set set = this.mClassName_BusesMap.get(str);
        if (set != null && !set.isEmpty())
          hashSet.addAll(set); 
      } 
      if (hashSet.size() == 0) {
        if (!paramBoolean)
          Log.e("BusUtils", "The " + paramBusInfo + " was not registered before."); 
        return;
      } 
    } else {
      hashSet.add(paramObject1);
    } 
    invokeBuses(paramObject2, paramBusInfo, (Set)hashSet);
  }
  
  private void recordTags(Class<?> paramClass, String paramString) {
    if ((List)this.mClassName_TagsMap.get(paramString) == null)
      synchronized (this.mClassName_TagsMap) {
        if ((List)this.mClassName_TagsMap.get(paramString) == null) {
          CopyOnWriteArrayList<String> copyOnWriteArrayList = new CopyOnWriteArrayList();
          this();
          for (Map.Entry<String, List<BusInfo>> entry : this.mTag_BusInfoListMap.entrySet()) {
            for (BusInfo busInfo : entry.getValue()) {
              try {
                if (Class.forName(busInfo.className).isAssignableFrom(paramClass)) {
                  copyOnWriteArrayList.add((String)entry.getKey());
                  busInfo.subClassNames.add(paramString);
                } 
              } catch (ClassNotFoundException classNotFoundException) {
                classNotFoundException.printStackTrace();
              } 
            } 
          } 
          this.mClassName_TagsMap.put(paramString, copyOnWriteArrayList);
        } 
      }  
  }
  
  public static void register(Object paramObject) {
    getInstance().registerInner(paramObject);
  }
  
  private void registerBus(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, boolean paramBoolean, String paramString6) {
    registerBus(paramString1, paramString2, paramString3, paramString4, paramString5, paramBoolean, paramString6, 0);
  }
  
  private void registerBus(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, boolean paramBoolean, String paramString6, int paramInt) {
    List<BusInfo> list2 = this.mTag_BusInfoListMap.get(paramString1);
    List<BusInfo> list1 = list2;
    if (list2 == null) {
      list1 = new CopyOnWriteArrayList();
      this.mTag_BusInfoListMap.put(paramString1, list1);
    } 
    list1.add(new BusInfo(paramString1, paramString2, paramString3, paramString4, paramString5, paramBoolean, paramString6, paramInt));
  }
  
  static void registerBus4Test(String paramString1, String paramString2, String paramString3, String paramString4, String paramString5, boolean paramBoolean, String paramString6, int paramInt) {
    getInstance().registerBus(paramString1, paramString2, paramString3, paramString4, paramString5, paramBoolean, paramString6, paramInt);
  }
  
  private void registerInner(Object paramObject) {
    if (paramObject == null)
      return; 
    Class<?> clazz = paramObject.getClass();
    String str = clazz.getName();
    synchronized (this.mClassName_BusesMap) {
      boolean bool;
      StringBuilder stringBuilder;
      Set<Object> set = this.mClassName_BusesMap.get(str);
      if (set == null) {
        set = new CopyOnWriteArraySet();
        super();
        this.mClassName_BusesMap.put(str, set);
        bool = true;
      } else {
        bool = false;
      } 
      if (set.contains(paramObject)) {
        stringBuilder = new StringBuilder();
        this("The bus of <");
        Log.w("BusUtils", stringBuilder.append(paramObject).append("> already registered.").toString());
        return;
      } 
      stringBuilder.add(paramObject);
      if (bool)
        recordTags(clazz, str); 
      consumeStickyIfExist(paramObject);
      return;
    } 
  }
  
  public static void removeSticky(String paramString) {
    getInstance().removeStickyInner(paramString);
  }
  
  private void removeStickyInner(String paramString) {
    List list = this.mTag_BusInfoListMap.get(paramString);
    if (list == null) {
      Log.e("BusUtils", "The bus of tag <" + paramString + "> is not exists.");
      return;
    } 
    for (BusInfo busInfo : list) {
      if (!busInfo.sticky)
        continue; 
      synchronized (this.mClassName_Tag_Arg4StickyMap) {
        Map map = this.mClassName_Tag_Arg4StickyMap.get(busInfo.className);
        if (map == null || !map.containsKey(paramString))
          return; 
        map.remove(paramString);
      } 
    } 
  }
  
  public static String toString_() {
    return getInstance().toString();
  }
  
  public static void unregister(Object paramObject) {
    getInstance().unregisterInner(paramObject);
  }
  
  private void unregisterInner(Object paramObject) {
    if (paramObject == null)
      return; 
    String str = paramObject.getClass().getName();
    synchronized (this.mClassName_BusesMap) {
      StringBuilder stringBuilder;
      Set set = this.mClassName_BusesMap.get(str);
      if (set == null || !set.contains(paramObject)) {
        stringBuilder = new StringBuilder();
        this("The bus of <");
        Log.e("BusUtils", stringBuilder.append(paramObject).append("> was not registered before.").toString());
        return;
      } 
      stringBuilder.remove(paramObject);
      return;
    } 
  }
  
  public String toString() {
    return "BusUtils: " + this.mTag_BusInfoListMap;
  }
  
  @Retention(RetentionPolicy.CLASS)
  @Target({ElementType.METHOD})
  public static @interface Bus {
    int priority() default 0;
    
    boolean sticky() default false;
    
    String tag();
    
    BusUtils.ThreadMode threadMode() default BusUtils.ThreadMode.POSTING;
  }
  
  private static final class BusInfo {
    String className;
    
    String funName;
    
    Method method;
    
    String paramName;
    
    String paramType;
    
    int priority;
    
    boolean sticky;
    
    List<String> subClassNames;
    
    String tag;
    
    String threadMode;
    
    BusInfo(String param1String1, String param1String2, String param1String3, String param1String4, String param1String5, boolean param1Boolean, String param1String6, int param1Int) {
      this.tag = param1String1;
      this.className = param1String2;
      this.funName = param1String3;
      this.paramType = param1String4;
      this.paramName = param1String5;
      this.sticky = param1Boolean;
      this.threadMode = param1String6;
      this.priority = param1Int;
      this.subClassNames = new CopyOnWriteArrayList<>();
    }
    
    private String getDesc() {
      String str;
      StringBuilder stringBuilder = (new StringBuilder()).append(this.className).append("#").append(this.funName);
      if ("".equals(this.paramType)) {
        str = "()";
      } else {
        str = "(" + this.paramType + " " + this.paramName + ")";
      } 
      return stringBuilder.append(str).toString();
    }
    
    public String toString() {
      return "BusInfo { tag : " + this.tag + ", desc: " + getDesc() + ", sticky: " + this.sticky + ", threadMode: " + this.threadMode + ", method: " + this.method + ", priority: " + this.priority + " }";
    }
  }
  
  private static class LazyHolder {
    private static final BusUtils INSTANCE = new BusUtils();
  }
  
  public enum ThreadMode {
    CACHED, CPU, IO, MAIN, POSTING, SINGLE;
    
    private static final ThreadMode[] $VALUES;
    
    static {
      ThreadMode threadMode4 = new ThreadMode("MAIN", 0);
      MAIN = threadMode4;
      ThreadMode threadMode6 = new ThreadMode("IO", 1);
      IO = threadMode6;
      ThreadMode threadMode2 = new ThreadMode("CPU", 2);
      CPU = threadMode2;
      ThreadMode threadMode3 = new ThreadMode("CACHED", 3);
      CACHED = threadMode3;
      ThreadMode threadMode5 = new ThreadMode("SINGLE", 4);
      SINGLE = threadMode5;
      ThreadMode threadMode1 = new ThreadMode("POSTING", 5);
      POSTING = threadMode1;
      $VALUES = new ThreadMode[] { threadMode4, threadMode6, threadMode2, threadMode3, threadMode5, threadMode1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\BusUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */