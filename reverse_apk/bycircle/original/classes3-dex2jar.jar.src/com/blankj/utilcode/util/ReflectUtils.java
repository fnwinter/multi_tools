package com.blankj.utilcode.util;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

public final class ReflectUtils {
  private final Object object;
  
  private final Class<?> type;
  
  private ReflectUtils(Class<?> paramClass) {
    this(paramClass, paramClass);
  }
  
  private ReflectUtils(Class<?> paramClass, Object paramObject) {
    this.type = paramClass;
    this.object = paramObject;
  }
  
  private <T extends java.lang.reflect.AccessibleObject> T accessible(T paramT) {
    if (paramT == null)
      return null; 
    if (paramT instanceof Member) {
      Member member = (Member)paramT;
      if (Modifier.isPublic(member.getModifiers()) && Modifier.isPublic(member.getDeclaringClass().getModifiers()))
        return paramT; 
    } 
    if (!paramT.isAccessible())
      paramT.setAccessible(true); 
    return paramT;
  }
  
  private Method exactMethod(String paramString, Class<?>[] paramArrayOfClass) throws NoSuchMethodException {
    Class<?> clazz = type();
    try {
      return clazz.getMethod(paramString, paramArrayOfClass);
    } catch (NoSuchMethodException noSuchMethodException) {
      while (true) {
        try {
          return clazz.getDeclaredMethod(paramString, paramArrayOfClass);
        } catch (NoSuchMethodException noSuchMethodException1) {
          clazz = clazz.getSuperclass();
          if (clazz != null)
            continue; 
          throw new NoSuchMethodException();
        } 
      } 
    } 
  }
  
  private static Class<?> forName(String paramString) {
    try {
      return Class.forName(paramString);
    } catch (ClassNotFoundException classNotFoundException) {
      throw new ReflectException(classNotFoundException);
    } 
  }
  
  private static Class<?> forName(String paramString, ClassLoader paramClassLoader) {
    try {
      return Class.forName(paramString, true, paramClassLoader);
    } catch (ClassNotFoundException classNotFoundException) {
      throw new ReflectException(classNotFoundException);
    } 
  }
  
  private Field getAccessibleField(String paramString) {
    Class<?> clazz = type();
    try {
      return accessible(clazz.getField(paramString));
    } catch (NoSuchFieldException noSuchFieldException) {
      while (true) {
        try {
          return accessible(clazz.getDeclaredField(paramString));
        } catch (NoSuchFieldException noSuchFieldException1) {
          clazz = clazz.getSuperclass();
          if (clazz != null)
            continue; 
          throw new ReflectException(noSuchFieldException);
        } 
      } 
    } 
  }
  
  private Class<?>[] getArgsType(Object... paramVarArgs) {
    byte b = 0;
    if (paramVarArgs == null)
      return new Class[0]; 
    Class[] arrayOfClass = new Class[paramVarArgs.length];
    while (b < paramVarArgs.length) {
      Object<NULL> object = (Object<NULL>)paramVarArgs[b];
      if (object == null) {
        object = (Object<NULL>)NULL.class;
      } else {
        object = (Object)object.getClass();
      } 
      arrayOfClass[b] = (Class)object;
      b++;
    } 
    return arrayOfClass;
  }
  
  private Field getField(String paramString) throws IllegalAccessException {
    Field field = getAccessibleField(paramString);
    if ((field.getModifiers() & 0x10) == 16)
      try {
        Field field1 = Field.class.getDeclaredField("modifiers");
        field1.setAccessible(true);
        field1.setInt(field, field.getModifiers() & 0xFFFFFFEF);
      } catch (NoSuchFieldException noSuchFieldException) {
        field.setAccessible(true);
      }  
    return field;
  }
  
  private boolean isSimilarSignature(Method paramMethod, String paramString, Class<?>[] paramArrayOfClass) {
    boolean bool;
    if (paramMethod.getName().equals(paramString) && match(paramMethod.getParameterTypes(), paramArrayOfClass)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean match(Class<?>[] paramArrayOfClass1, Class<?>[] paramArrayOfClass2) {
    if (paramArrayOfClass1.length == paramArrayOfClass2.length) {
      byte b = 0;
      while (b < paramArrayOfClass2.length) {
        if (paramArrayOfClass2[b] == NULL.class || wrapper(paramArrayOfClass1[b]).isAssignableFrom(wrapper(paramArrayOfClass2[b]))) {
          b++;
          continue;
        } 
        return false;
      } 
      return true;
    } 
    return false;
  }
  
  private ReflectUtils method(Method paramMethod, Object paramObject, Object... paramVarArgs) {
    try {
      accessible(paramMethod);
      if (paramMethod.getReturnType() == void.class) {
        paramMethod.invoke(paramObject, paramVarArgs);
        return reflect(paramObject);
      } 
      return reflect(paramMethod.invoke(paramObject, paramVarArgs));
    } catch (Exception exception) {
      throw new ReflectException(exception);
    } 
  }
  
  private ReflectUtils newInstance(Constructor<?> paramConstructor, Object... paramVarArgs) {
    try {
      return new ReflectUtils(paramConstructor.getDeclaringClass(), ((Constructor)accessible(paramConstructor)).newInstance(paramVarArgs));
    } catch (Exception exception) {
      throw new ReflectException(exception);
    } 
  }
  
  private static String property(String paramString) {
    int i = paramString.length();
    return (i == 0) ? "" : ((i == 1) ? paramString.toLowerCase() : (paramString.substring(0, 1).toLowerCase() + paramString.substring(1)));
  }
  
  public static ReflectUtils reflect(Class<?> paramClass) throws ReflectException {
    return new ReflectUtils(paramClass);
  }
  
  public static ReflectUtils reflect(Object paramObject) throws ReflectException {
    Class<?> clazz;
    if (paramObject == null) {
      clazz = Object.class;
    } else {
      clazz = paramObject.getClass();
    } 
    return new ReflectUtils(clazz, paramObject);
  }
  
  public static ReflectUtils reflect(String paramString) throws ReflectException {
    return reflect(forName(paramString));
  }
  
  public static ReflectUtils reflect(String paramString, ClassLoader paramClassLoader) throws ReflectException {
    return reflect(forName(paramString, paramClassLoader));
  }
  
  private Method similarMethod(String paramString, Class<?>[] paramArrayOfClass) throws NoSuchMethodException {
    Class<?> clazz = type();
    ArrayList<Method> arrayList = new ArrayList();
    for (Method method : clazz.getMethods()) {
      if (isSimilarSignature(method, paramString, paramArrayOfClass))
        arrayList.add(method); 
    } 
    if (!arrayList.isEmpty()) {
      sortMethods(arrayList);
      return arrayList.get(0);
    } 
    while (true) {
      for (Method method : clazz.getDeclaredMethods()) {
        if (isSimilarSignature(method, paramString, paramArrayOfClass))
          arrayList.add(method); 
      } 
      if (!arrayList.isEmpty()) {
        sortMethods(arrayList);
        return arrayList.get(0);
      } 
      clazz = clazz.getSuperclass();
      if (clazz != null)
        continue; 
      throw new NoSuchMethodException("No similar method " + paramString + " with params " + Arrays.toString(paramArrayOfClass) + " could be found on type " + type() + ".");
    } 
  }
  
  private void sortConstructors(List<Constructor<?>> paramList) {
    Collections.sort(paramList, new Comparator<Constructor<?>>() {
          final ReflectUtils this$0;
          
          public int compare(Constructor<?> param1Constructor1, Constructor<?> param1Constructor2) {
            Class[] arrayOfClass1 = param1Constructor1.getParameterTypes();
            Class[] arrayOfClass2 = param1Constructor2.getParameterTypes();
            int i = arrayOfClass1.length;
            for (byte b = 0; b < i; b++) {
              if (!arrayOfClass1[b].equals(arrayOfClass2[b]))
                return ReflectUtils.this.wrapper(arrayOfClass1[b]).isAssignableFrom(ReflectUtils.this.wrapper(arrayOfClass2[b])) ? 1 : -1; 
            } 
            return 0;
          }
        });
  }
  
  private void sortMethods(List<Method> paramList) {
    Collections.sort(paramList, new Comparator<Method>() {
          final ReflectUtils this$0;
          
          public int compare(Method param1Method1, Method param1Method2) {
            Class[] arrayOfClass1 = param1Method1.getParameterTypes();
            Class[] arrayOfClass2 = param1Method2.getParameterTypes();
            int i = arrayOfClass1.length;
            for (byte b = 0; b < i; b++) {
              if (!arrayOfClass1[b].equals(arrayOfClass2[b]))
                return ReflectUtils.this.wrapper(arrayOfClass1[b]).isAssignableFrom(ReflectUtils.this.wrapper(arrayOfClass2[b])) ? 1 : -1; 
            } 
            return 0;
          }
        });
  }
  
  private Class<?> type() {
    return this.type;
  }
  
  private Object unwrap(Object paramObject) {
    Object object = paramObject;
    if (paramObject instanceof ReflectUtils)
      object = ((ReflectUtils)paramObject).get(); 
    return object;
  }
  
  private Class<?> wrapper(Class<?> paramClass) {
    if (paramClass == null)
      return null; 
    Class<?> clazz = paramClass;
    if (paramClass.isPrimitive()) {
      if (boolean.class == paramClass)
        return Boolean.class; 
      if (int.class == paramClass)
        return Integer.class; 
      if (long.class == paramClass)
        return Long.class; 
      if (short.class == paramClass)
        return Short.class; 
      if (byte.class == paramClass)
        return Byte.class; 
      if (double.class == paramClass)
        return Double.class; 
      if (float.class == paramClass)
        return Float.class; 
      if (char.class == paramClass)
        return Character.class; 
      clazz = paramClass;
      if (void.class == paramClass)
        clazz = Void.class; 
    } 
    return clazz;
  }
  
  public boolean equals(Object paramObject) {
    boolean bool;
    if (paramObject instanceof ReflectUtils && this.object.equals(((ReflectUtils)paramObject).get())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public ReflectUtils field(String paramString) {
    try {
      Field field = getField(paramString);
      return new ReflectUtils(field.getType(), field.get(this.object));
    } catch (IllegalAccessException illegalAccessException) {
      throw new ReflectException(illegalAccessException);
    } 
  }
  
  public ReflectUtils field(String paramString, Object paramObject) {
    try {
      getField(paramString).set(this.object, unwrap(paramObject));
      return this;
    } catch (Exception exception) {
      throw new ReflectException(exception);
    } 
  }
  
  public <T> T get() {
    return (T)this.object;
  }
  
  public int hashCode() {
    return this.object.hashCode();
  }
  
  public ReflectUtils method(String paramString) throws ReflectException {
    return method(paramString, new Object[0]);
  }
  
  public ReflectUtils method(String paramString, Object... paramVarArgs) throws ReflectException {
    Class[] arrayOfClass = getArgsType(paramVarArgs);
    try {
      return method(exactMethod(paramString, arrayOfClass), this.object, paramVarArgs);
    } catch (NoSuchMethodException noSuchMethodException) {
      try {
        return method(similarMethod(paramString, arrayOfClass), this.object, paramVarArgs);
      } catch (NoSuchMethodException noSuchMethodException1) {
        throw new ReflectException(noSuchMethodException1);
      } 
    } 
  }
  
  public ReflectUtils newInstance() {
    return newInstance(new Object[0]);
  }
  
  public ReflectUtils newInstance(Object... paramVarArgs) {
    Class[] arrayOfClass = getArgsType(paramVarArgs);
    try {
      return newInstance(type().getDeclaredConstructor(arrayOfClass), paramVarArgs);
    } catch (NoSuchMethodException noSuchMethodException) {
      ArrayList<Constructor> arrayList = new ArrayList();
      for (Constructor<?> constructor : type().getDeclaredConstructors()) {
        if (match(constructor.getParameterTypes(), arrayOfClass))
          arrayList.add(constructor); 
      } 
      if (!arrayList.isEmpty()) {
        sortConstructors((List)arrayList);
        return newInstance(arrayList.get(0), paramVarArgs);
      } 
      throw new ReflectException(noSuchMethodException);
    } 
  }
  
  public <P> P proxy(Class<P> paramClass) {
    InvocationHandler invocationHandler = new InvocationHandler() {
        final ReflectUtils this$0;
        
        final boolean val$isMap;
        
        public Object invoke(Object param1Object, Method param1Method, Object[] param1ArrayOfObject) {
          param1Object = param1Method.getName();
          try {
            return ReflectUtils.reflect(ReflectUtils.this.object).method((String)param1Object, param1ArrayOfObject).get();
          } catch (ReflectException reflectException) {
            if (isMap) {
              int i;
              Map<String, Object> map = (Map)ReflectUtils.this.object;
              if (param1ArrayOfObject == null) {
                i = 0;
              } else {
                i = param1ArrayOfObject.length;
              } 
              if (i == 0 && param1Object.startsWith("get"))
                return map.get(ReflectUtils.property(param1Object.substring(3))); 
              if (i == 0 && param1Object.startsWith("is"))
                return map.get(ReflectUtils.property(param1Object.substring(2))); 
              if (i == 1 && param1Object.startsWith("set")) {
                map.put(ReflectUtils.property(param1Object.substring(3)), param1ArrayOfObject[0]);
                return null;
              } 
            } 
            throw reflectException;
          } 
        }
      };
    return (P)Proxy.newProxyInstance(paramClass.getClassLoader(), new Class[] { paramClass }, invocationHandler);
  }
  
  public String toString() {
    return this.object.toString();
  }
  
  private static class NULL {}
  
  public static class ReflectException extends RuntimeException {
    private static final long serialVersionUID = 858774075258496016L;
    
    public ReflectException(String param1String) {
      super(param1String);
    }
    
    public ReflectException(String param1String, Throwable param1Throwable) {
      super(param1String, param1Throwable);
    }
    
    public ReflectException(Throwable param1Throwable) {
      super(param1Throwable);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ReflectUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */