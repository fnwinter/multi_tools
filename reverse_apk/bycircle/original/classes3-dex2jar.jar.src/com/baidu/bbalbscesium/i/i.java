package com.baidu.bbalbscesium.i;

import com.baidu.bbalbscesium.k.a.c;
import com.baidu.bbalbscesium.k.a.g;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;

public class i {
  private static Class<?> a(Class<?> paramClass) {
    if (paramClass == char.class)
      return Character.class; 
    if (paramClass == boolean.class)
      return Boolean.class; 
    if (paramClass == long.class)
      return Long.class; 
    if (paramClass == int.class)
      return Integer.class; 
    if (paramClass == short.class)
      return Short.class; 
    if (paramClass == byte.class)
      return Byte.class; 
    if (paramClass == float.class)
      return Float.class; 
    if (paramClass == double.class)
      return Double.class; 
    throw new IllegalArgumentException(String.format("Don't know the wrapper type for primitive type %s.", new Object[] { paramClass }));
  }
  
  private static Object a(Class<?> paramClass, Object[] paramArrayOfObject) throws Exception {
    Constructor[] arrayOfConstructor = (Constructor[])paramClass.getConstructors();
    int j = arrayOfConstructor.length;
    paramClass = null;
    byte b = 0;
    while (b < j) {
      Class<?> clazz;
      Constructor constructor = arrayOfConstructor[b];
      Class[] arrayOfClass = constructor.getParameterTypes();
      if (arrayOfClass.length < paramArrayOfObject.length) {
        clazz = paramClass;
      } else {
        byte b2 = 0;
        byte b1 = 0;
        while (b2 < paramArrayOfObject.length) {
          Object object = paramArrayOfObject[b2];
          while (object != null && b1 < arrayOfClass.length) {
            Class<?> clazz2 = arrayOfClass[b1];
            Class<?> clazz1 = clazz2;
            if (clazz2.isPrimitive())
              clazz1 = a(clazz2); 
            if (clazz1.isInstance(object))
              break; 
            b1++;
          } 
          if (b1 == arrayOfClass.length)
            break; 
          b1++;
          b2++;
        } 
        clazz = paramClass;
        if (b2 == paramArrayOfObject.length)
          if (paramClass == null || arrayOfClass.length < (paramClass.getParameterTypes()).length) {
            Constructor constructor1 = constructor;
          } else if (arrayOfClass.length != (paramClass.getParameterTypes()).length) {
            clazz = paramClass;
          } else {
            throw new IllegalArgumentException("Multiple consturctors match parameters");
          }  
      } 
      b++;
      paramClass = clazz;
    } 
    return (paramClass != null) ? paramClass.newInstance(paramArrayOfObject) : null;
  }
  
  public static String a(byte[] paramArrayOfbyte) throws Exception {
    byte[] arrayOfByte = g.a();
    return new String(c.a(arrayOfByte, arrayOfByte, paramArrayOfbyte));
  }
  
  public static Method a(Class<?> paramClass, String paramString, Class<?>[] paramArrayOfClass) throws NoSuchMethodException {
    Method method = paramClass.getDeclaredMethod(paramString, paramArrayOfClass);
    method.setAccessible(true);
    return method;
  }
  
  public static Object b(Class<?> paramClass, Object[] paramArrayOfObject) throws Exception {
    return (paramArrayOfObject != null && paramArrayOfObject.length > 0) ? a(paramClass, paramArrayOfObject) : paramClass.newInstance();
  }
  
  public static class a extends Exception {
    public a(String param1String) {
      super(param1String);
    }
    
    public a(String param1String, Throwable param1Throwable) {
      super(param1String, param1Throwable);
    }
    
    public a(Throwable param1Throwable) {
      super(param1Throwable);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\i\i.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */