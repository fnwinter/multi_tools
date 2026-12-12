package com.google.gson.internal;

import com.google.gson.ReflectionAccessFilter;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Method;
import java.util.Iterator;
import java.util.List;

public class ReflectionAccessFilterHelper {
  public static boolean canAccess(AccessibleObject paramAccessibleObject, Object paramObject) {
    return AccessChecker.INSTANCE.canAccess(paramAccessibleObject, paramObject);
  }
  
  public static ReflectionAccessFilter.FilterResult getFilterResult(List<ReflectionAccessFilter> paramList, Class<?> paramClass) {
    Iterator<ReflectionAccessFilter> iterator = paramList.iterator();
    while (iterator.hasNext()) {
      ReflectionAccessFilter.FilterResult filterResult = ((ReflectionAccessFilter)iterator.next()).check(paramClass);
      if (filterResult != ReflectionAccessFilter.FilterResult.INDECISIVE)
        return filterResult; 
    } 
    return ReflectionAccessFilter.FilterResult.ALLOW;
  }
  
  public static boolean isAndroidType(Class<?> paramClass) {
    return isAndroidType(paramClass.getName());
  }
  
  private static boolean isAndroidType(String paramString) {
    return (paramString.startsWith("android.") || paramString.startsWith("androidx.") || isJavaType(paramString));
  }
  
  public static boolean isAnyPlatformType(Class<?> paramClass) {
    String str = paramClass.getName();
    return (isAndroidType(str) || str.startsWith("kotlin.") || str.startsWith("kotlinx.") || str.startsWith("scala."));
  }
  
  public static boolean isJavaType(Class<?> paramClass) {
    return isJavaType(paramClass.getName());
  }
  
  private static boolean isJavaType(String paramString) {
    return (paramString.startsWith("java.") || paramString.startsWith("javax."));
  }
  
  private static abstract class AccessChecker {
    public static final AccessChecker INSTANCE;
    
    static {
      // Byte code:
      //   0: invokestatic isJava9OrLater : ()Z
      //   3: ifeq -> 35
      //   6: ldc java/lang/reflect/AccessibleObject
      //   8: ldc 'canAccess'
      //   10: iconst_1
      //   11: anewarray java/lang/Class
      //   14: dup
      //   15: iconst_0
      //   16: ldc java/lang/Object
      //   18: aastore
      //   19: invokevirtual getDeclaredMethod : (Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
      //   22: astore_1
      //   23: new com/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$1
      //   26: astore_0
      //   27: aload_0
      //   28: aload_1
      //   29: invokespecial <init> : (Ljava/lang/reflect/Method;)V
      //   32: goto -> 37
      //   35: aconst_null
      //   36: astore_0
      //   37: aload_0
      //   38: astore_1
      //   39: aload_0
      //   40: ifnonnull -> 51
      //   43: new com/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$2
      //   46: dup
      //   47: invokespecial <init> : ()V
      //   50: astore_1
      //   51: aload_1
      //   52: putstatic com/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker.INSTANCE : Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;
      //   55: return
      //   56: astore_0
      //   57: goto -> 35
      // Exception table:
      //   from	to	target	type
      //   6	32	56	java/lang/NoSuchMethodException
    }
    
    private AccessChecker() {}
    
    public abstract boolean canAccess(AccessibleObject param1AccessibleObject, Object param1Object);
  }
  
  class null extends AccessChecker {
    final Method val$canAccessMethod;
    
    public boolean canAccess(AccessibleObject param1AccessibleObject, Object param1Object) {
      try {
        return ((Boolean)canAccessMethod.invoke(param1AccessibleObject, new Object[] { param1Object })).booleanValue();
      } catch (Exception exception) {
        throw new RuntimeException("Failed invoking canAccess", exception);
      } 
    }
  }
  
  class null extends AccessChecker {
    public boolean canAccess(AccessibleObject param1AccessibleObject, Object param1Object) {
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\ReflectionAccessFilterHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */