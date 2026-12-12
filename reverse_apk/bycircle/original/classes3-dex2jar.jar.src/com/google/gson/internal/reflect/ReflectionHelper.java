package com.google.gson.internal.reflect;

import com.google.gson.JsonIOException;
import com.google.gson.internal.TroubleshootingGuide;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;

public class ReflectionHelper {
  private static final RecordHelper RECORD_HELPER;
  
  static {
    RecordNotSupportedHelper recordNotSupportedHelper;
    try {
      RecordSupportedHelper recordSupportedHelper = new RecordSupportedHelper();
      this();
    } catch (ReflectiveOperationException reflectiveOperationException) {
      recordNotSupportedHelper = new RecordNotSupportedHelper();
    } 
    RECORD_HELPER = recordNotSupportedHelper;
  }
  
  private static void appendExecutableParameters(AccessibleObject paramAccessibleObject, StringBuilder paramStringBuilder) {
    Class[] arrayOfClass;
    paramStringBuilder.append('(');
    if (paramAccessibleObject instanceof Method) {
      arrayOfClass = ((Method)paramAccessibleObject).getParameterTypes();
    } else {
      arrayOfClass = ((Constructor)arrayOfClass).getParameterTypes();
    } 
    for (byte b = 0; b < arrayOfClass.length; b++) {
      if (b > 0)
        paramStringBuilder.append(", "); 
      paramStringBuilder.append(arrayOfClass[b].getSimpleName());
    } 
    paramStringBuilder.append(')');
  }
  
  public static String constructorToString(Constructor<?> paramConstructor) {
    StringBuilder stringBuilder = new StringBuilder(paramConstructor.getDeclaringClass().getName());
    appendExecutableParameters(paramConstructor, stringBuilder);
    return stringBuilder.toString();
  }
  
  private static RuntimeException createExceptionForRecordReflectionException(ReflectiveOperationException paramReflectiveOperationException) {
    throw new RuntimeException("Unexpected ReflectiveOperationException occurred (Gson 2.11.0). To support Java records, reflection is utilized to read out information about records. All these invocations happens after it is established that records exist in the JVM. This exception is unexpected behavior.", paramReflectiveOperationException);
  }
  
  public static RuntimeException createExceptionForUnexpectedIllegalAccess(IllegalAccessException paramIllegalAccessException) {
    throw new RuntimeException("Unexpected IllegalAccessException occurred (Gson 2.11.0). Certain ReflectionAccessFilter features require Java >= 9 to work correctly. If you are not using ReflectionAccessFilter, report this to the Gson maintainers.", paramIllegalAccessException);
  }
  
  public static String fieldToString(Field paramField) {
    return paramField.getDeclaringClass().getName() + "#" + paramField.getName();
  }
  
  public static String getAccessibleObjectDescription(AccessibleObject paramAccessibleObject, boolean paramBoolean) {
    String str1;
    if (paramAccessibleObject instanceof Field) {
      str1 = "field '" + fieldToString((Field)paramAccessibleObject) + "'";
    } else if (str1 instanceof Method) {
      Method method = (Method)str1;
      StringBuilder stringBuilder = new StringBuilder(method.getName());
      appendExecutableParameters(method, stringBuilder);
      String str = stringBuilder.toString();
      str1 = "method '" + method.getDeclaringClass().getName() + "#" + str + "'";
    } else if (str1 instanceof Constructor) {
      str1 = "constructor '" + constructorToString((Constructor)str1) + "'";
    } else {
      str1 = "<unknown AccessibleObject> " + str1.toString();
    } 
    String str2 = str1;
    if (paramBoolean) {
      str2 = str1;
      if (Character.isLowerCase(str1.charAt(0)))
        str2 = Character.toUpperCase(str1.charAt(0)) + str1.substring(1); 
    } 
    return str2;
  }
  
  public static Method getAccessor(Class<?> paramClass, Field paramField) {
    return RECORD_HELPER.getAccessor(paramClass, paramField);
  }
  
  public static <T> Constructor<T> getCanonicalRecordConstructor(Class<T> paramClass) {
    return RECORD_HELPER.getCanonicalRecordConstructor(paramClass);
  }
  
  private static String getInaccessibleTroubleshootingSuffix(Exception paramException) {
    if (paramException.getClass().getName().equals("java.lang.reflect.InaccessibleObjectException")) {
      String str = paramException.getMessage();
      if (str != null && str.contains("to module com.google.gson")) {
        str = "reflection-inaccessible-to-module-gson";
      } else {
        str = "reflection-inaccessible";
      } 
      return "\nSee " + TroubleshootingGuide.createUrl(str);
    } 
    return "";
  }
  
  public static String[] getRecordComponentNames(Class<?> paramClass) {
    return RECORD_HELPER.getRecordComponentNames(paramClass);
  }
  
  public static boolean isAnonymousOrNonStaticLocal(Class<?> paramClass) {
    boolean bool;
    if (!isStatic(paramClass) && (paramClass.isAnonymousClass() || paramClass.isLocalClass())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isRecord(Class<?> paramClass) {
    return RECORD_HELPER.isRecord(paramClass);
  }
  
  public static boolean isStatic(Class<?> paramClass) {
    return Modifier.isStatic(paramClass.getModifiers());
  }
  
  public static void makeAccessible(AccessibleObject paramAccessibleObject) throws JsonIOException {
    try {
      paramAccessibleObject.setAccessible(true);
      return;
    } catch (Exception exception) {
      String str = getAccessibleObjectDescription(paramAccessibleObject, false);
      throw new JsonIOException("Failed making " + str + " accessible; either increase its visibility or write a custom TypeAdapter for its declaring type." + getInaccessibleTroubleshootingSuffix(exception), exception);
    } 
  }
  
  public static String tryMakeAccessible(Constructor<?> paramConstructor) {
    try {
      paramConstructor.setAccessible(true);
      return null;
    } catch (Exception exception) {
      return "Failed making constructor '" + constructorToString(paramConstructor) + "' accessible; either increase its visibility or write a custom InstanceCreator or TypeAdapter for its declaring type: " + exception.getMessage() + getInaccessibleTroubleshootingSuffix(exception);
    } 
  }
  
  private static abstract class RecordHelper {
    private RecordHelper() {}
    
    public abstract Method getAccessor(Class<?> param1Class, Field param1Field);
    
    abstract <T> Constructor<T> getCanonicalRecordConstructor(Class<T> param1Class);
    
    abstract String[] getRecordComponentNames(Class<?> param1Class);
    
    abstract boolean isRecord(Class<?> param1Class);
  }
  
  private static class RecordNotSupportedHelper extends RecordHelper {
    private RecordNotSupportedHelper() {}
    
    public Method getAccessor(Class<?> param1Class, Field param1Field) {
      throw new UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
    }
    
    <T> Constructor<T> getCanonicalRecordConstructor(Class<T> param1Class) {
      throw new UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
    }
    
    String[] getRecordComponentNames(Class<?> param1Class) {
      throw new UnsupportedOperationException("Records are not supported on this JVM, this method should not be called");
    }
    
    boolean isRecord(Class<?> param1Class) {
      return false;
    }
  }
  
  private static class RecordSupportedHelper extends RecordHelper {
    private final Method getName;
    
    private final Method getRecordComponents = Class.class.getMethod("getRecordComponents", new Class[0]);
    
    private final Method getType;
    
    private final Method isRecord = Class.class.getMethod("isRecord", new Class[0]);
    
    private RecordSupportedHelper() throws NoSuchMethodException, ClassNotFoundException {
      Class<?> clazz = Class.forName("java.lang.reflect.RecordComponent");
      this.getName = clazz.getMethod("getName", new Class[0]);
      this.getType = clazz.getMethod("getType", new Class[0]);
    }
    
    public Method getAccessor(Class<?> param1Class, Field param1Field) {
      try {
        return param1Class.getMethod(param1Field.getName(), new Class[0]);
      } catch (ReflectiveOperationException reflectiveOperationException) {
        throw ReflectionHelper.createExceptionForRecordReflectionException(reflectiveOperationException);
      } 
    }
    
    public <T> Constructor<T> getCanonicalRecordConstructor(Class<T> param1Class) {
      try {
        Object[] arrayOfObject = (Object[])this.getRecordComponents.invoke(param1Class, new Object[0]);
        Class[] arrayOfClass = new Class[arrayOfObject.length];
        for (byte b = 0; b < arrayOfObject.length; b++)
          arrayOfClass[b] = (Class)this.getType.invoke(arrayOfObject[b], new Object[0]); 
        return param1Class.getDeclaredConstructor(arrayOfClass);
      } catch (ReflectiveOperationException reflectiveOperationException) {
        throw ReflectionHelper.createExceptionForRecordReflectionException(reflectiveOperationException);
      } 
    }
    
    String[] getRecordComponentNames(Class<?> param1Class) {
      try {
        Object[] arrayOfObject = (Object[])this.getRecordComponents.invoke(param1Class, new Object[0]);
        String[] arrayOfString = new String[arrayOfObject.length];
        for (byte b = 0; b < arrayOfObject.length; b++)
          arrayOfString[b] = (String)this.getName.invoke(arrayOfObject[b], new Object[0]); 
        return arrayOfString;
      } catch (ReflectiveOperationException reflectiveOperationException) {
        throw ReflectionHelper.createExceptionForRecordReflectionException(reflectiveOperationException);
      } 
    }
    
    boolean isRecord(Class<?> param1Class) {
      try {
        return ((Boolean)this.isRecord.invoke(param1Class, new Object[0])).booleanValue();
      } catch (ReflectiveOperationException reflectiveOperationException) {
        throw ReflectionHelper.createExceptionForRecordReflectionException(reflectiveOperationException);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\reflect\ReflectionHelper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */