package com.google.gson.reflect;

import com.google.gson.internal.;
import com.google.gson.internal.TroubleshootingGuide;
import java.lang.reflect.GenericArrayType;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;
import java.lang.reflect.WildcardType;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

public class TypeToken<T> {
  private final int hashCode;
  
  private final Class<? super T> rawType;
  
  private final Type type;
  
  protected TypeToken() {
    Type type = getTypeTokenTypeArgument();
    this.type = type;
    this.rawType = .Gson.Types.getRawType(type);
    this.hashCode = type.hashCode();
  }
  
  private TypeToken(Type paramType) {
    paramType = .Gson.Types.canonicalize(Objects.<Type>requireNonNull(paramType));
    this.type = paramType;
    this.rawType = .Gson.Types.getRawType(paramType);
    this.hashCode = paramType.hashCode();
  }
  
  private static IllegalArgumentException buildUnsupportedTypeException(Type paramType, Class<?>... paramVarArgs) {
    StringBuilder stringBuilder = new StringBuilder("Unsupported type, expected one of: ");
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++)
      stringBuilder.append(paramVarArgs[b].getName()).append(", "); 
    stringBuilder.append("but got: ").append(paramType.getClass().getName()).append(", for type token: ").append(paramType.toString());
    return new IllegalArgumentException(stringBuilder.toString());
  }
  
  public static <T> TypeToken<T> get(Class<T> paramClass) {
    return new TypeToken<>(paramClass);
  }
  
  public static TypeToken<?> get(Type paramType) {
    return new TypeToken(paramType);
  }
  
  public static TypeToken<?> getArray(Type paramType) {
    return new TypeToken(.Gson.Types.arrayOf(paramType));
  }
  
  public static TypeToken<?> getParameterized(Type paramType, Type... paramVarArgs) {
    Objects.requireNonNull(paramType);
    Objects.requireNonNull(paramVarArgs);
    if (paramType instanceof Class) {
      Type type = paramType;
      TypeVariable[] arrayOfTypeVariable = type.getTypeParameters();
      int j = arrayOfTypeVariable.length;
      int i = paramVarArgs.length;
      if (i == j) {
        if (paramVarArgs.length == 0)
          return get((Class<?>)type); 
        if (!.Gson.Types.requiresOwnerType(paramType)) {
          for (i = 0; i < j; i++) {
            type = Objects.<Type>requireNonNull(paramVarArgs[i], "Type argument must not be null");
            Class<?> clazz = .Gson.Types.getRawType(type);
            TypeVariable typeVariable = arrayOfTypeVariable[i];
            Type[] arrayOfType = typeVariable.getBounds();
            int k = arrayOfType.length;
            byte b = 0;
            while (b < k) {
              if (.Gson.Types.getRawType(arrayOfType[b]).isAssignableFrom(clazz)) {
                b++;
                continue;
              } 
              throw new IllegalArgumentException("Type argument " + type + " does not satisfy bounds for type variable " + typeVariable + " declared by " + paramType);
            } 
          } 
          return new TypeToken(.Gson.Types.newParameterizedTypeWithOwner(null, paramType, paramVarArgs));
        } 
        throw new IllegalArgumentException("Raw type " + type.getName() + " is not supported because it requires specifying an owner type");
      } 
      throw new IllegalArgumentException(type.getName() + " requires " + j + " type arguments, but got " + i);
    } 
    throw new IllegalArgumentException("rawType must be of type Class, but was " + paramType);
  }
  
  private Type getTypeTokenTypeArgument() {
    Type type = getClass().getGenericSuperclass();
    if (type instanceof ParameterizedType) {
      type = type;
      if (type.getRawType() == TypeToken.class) {
        type = .Gson.Types.canonicalize(type.getActualTypeArguments()[0]);
        if (isCapturingTypeVariablesForbidden())
          verifyNoTypeVariable(type); 
        return type;
      } 
    } else if (type == TypeToken.class) {
      throw new IllegalStateException("TypeToken must be created with a type argument: new TypeToken<...>() {}; When using code shrinkers (ProGuard, R8, ...) make sure that generic signatures are preserved.\nSee " + TroubleshootingGuide.createUrl("type-token-raw"));
    } 
    throw new IllegalStateException("Must only create direct subclasses of TypeToken");
  }
  
  private static boolean isAssignableFrom(Type<?> paramType, GenericArrayType paramGenericArrayType) {
    Type type = paramGenericArrayType.getGenericComponentType();
    if (type instanceof ParameterizedType) {
      Type<?> type1;
      if (paramType instanceof GenericArrayType) {
        type1 = ((GenericArrayType)paramType).getGenericComponentType();
      } else {
        type1 = paramType;
        if (paramType instanceof Class) {
          paramType = paramType;
          while (true) {
            type1 = paramType;
            if (paramType.isArray()) {
              paramType = paramType.getComponentType();
              continue;
            } 
            break;
          } 
        } 
      } 
      return isAssignableFrom(type1, (ParameterizedType)type, new HashMap<>());
    } 
    return true;
  }
  
  private static boolean isAssignableFrom(Type paramType, ParameterizedType paramParameterizedType, Map<String, Type> paramMap) {
    byte b2 = 0;
    if (paramType == null)
      return false; 
    if (paramParameterizedType.equals(paramType))
      return true; 
    Class clazz = .Gson.Types.getRawType(paramType);
    if (paramType instanceof ParameterizedType) {
      paramType = paramType;
    } else {
      paramType = null;
    } 
    if (paramType != null) {
      Type[] arrayOfType1 = paramType.getActualTypeArguments();
      TypeVariable[] arrayOfTypeVariable = clazz.getTypeParameters();
      for (byte b = 0; b < arrayOfType1.length; b++) {
        Type type = arrayOfType1[b];
        TypeVariable typeVariable = arrayOfTypeVariable[b];
        while (type instanceof TypeVariable)
          type = paramMap.get(((TypeVariable)type).getName()); 
        paramMap.put(typeVariable.getName(), type);
      } 
      if (typeEquals((ParameterizedType)paramType, paramParameterizedType, paramMap))
        return true; 
    } 
    Type[] arrayOfType = clazz.getGenericInterfaces();
    int i = arrayOfType.length;
    for (byte b1 = b2; b1 < i; b1++) {
      if (isAssignableFrom(arrayOfType[b1], paramParameterizedType, new HashMap<>(paramMap)))
        return true; 
    } 
    return isAssignableFrom(clazz.getGenericSuperclass(), paramParameterizedType, new HashMap<>(paramMap));
  }
  
  private static boolean isCapturingTypeVariablesForbidden() {
    return Objects.equals(System.getProperty("gson.allowCapturingTypeVariables"), "true") ^ true;
  }
  
  private static boolean matches(Type paramType1, Type paramType2, Map<String, Type> paramMap) {
    return (paramType2.equals(paramType1) || (paramType1 instanceof TypeVariable && paramType2.equals(paramMap.get(((TypeVariable)paramType1).getName()))));
  }
  
  private static boolean typeEquals(ParameterizedType paramParameterizedType1, ParameterizedType paramParameterizedType2, Map<String, Type> paramMap) {
    if (paramParameterizedType1.getRawType().equals(paramParameterizedType2.getRawType())) {
      Type[] arrayOfType1 = paramParameterizedType1.getActualTypeArguments();
      Type[] arrayOfType2 = paramParameterizedType2.getActualTypeArguments();
      for (byte b = 0; b < arrayOfType1.length; b++) {
        if (!matches(arrayOfType1[b], arrayOfType2[b], paramMap))
          return false; 
      } 
      return true;
    } 
    return false;
  }
  
  private static void verifyNoTypeVariable(Type paramType) {
    Type[] arrayOfType;
    if (!(paramType instanceof TypeVariable)) {
      if (paramType instanceof GenericArrayType) {
        verifyNoTypeVariable(((GenericArrayType)paramType).getGenericComponentType());
      } else {
        boolean bool = paramType instanceof ParameterizedType;
        int j = 0;
        int i = 0;
        if (bool) {
          paramType = paramType;
          Type type = paramType.getOwnerType();
          if (type != null)
            verifyNoTypeVariable(type); 
          arrayOfType = paramType.getActualTypeArguments();
          j = arrayOfType.length;
          while (i < j) {
            verifyNoTypeVariable(arrayOfType[i]);
            i++;
          } 
        } else if (arrayOfType instanceof WildcardType) {
          WildcardType wildcardType = (WildcardType)arrayOfType;
          arrayOfType = wildcardType.getLowerBounds();
          int k = arrayOfType.length;
          for (i = 0; i < k; i++)
            verifyNoTypeVariable(arrayOfType[i]); 
          arrayOfType = wildcardType.getUpperBounds();
          k = arrayOfType.length;
          for (i = j; i < k; i++)
            verifyNoTypeVariable(arrayOfType[i]); 
        } else if (arrayOfType == null) {
          throw new IllegalArgumentException("TypeToken captured `null` as type argument; probably a compiler / runtime bug");
        } 
      } 
      return;
    } 
    TypeVariable typeVariable = (TypeVariable)arrayOfType;
    throw new IllegalArgumentException("TypeToken type argument must not contain a type variable; captured type variable " + typeVariable.getName() + " declared by " + typeVariable.getGenericDeclaration() + "\nSee " + TroubleshootingGuide.createUrl("typetoken-type-variable"));
  }
  
  public final boolean equals(Object paramObject) {
    boolean bool;
    if (paramObject instanceof TypeToken && .Gson.Types.equals(this.type, ((TypeToken)paramObject).type)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public final Class<? super T> getRawType() {
    return this.rawType;
  }
  
  public final Type getType() {
    return this.type;
  }
  
  public final int hashCode() {
    return this.hashCode;
  }
  
  @Deprecated
  public boolean isAssignableFrom(TypeToken<?> paramTypeToken) {
    return isAssignableFrom(paramTypeToken.getType());
  }
  
  @Deprecated
  public boolean isAssignableFrom(Class<?> paramClass) {
    return isAssignableFrom(paramClass);
  }
  
  @Deprecated
  public boolean isAssignableFrom(Type paramType) {
    boolean bool = false;
    if (paramType == null)
      return false; 
    if (this.type.equals(paramType))
      return true; 
    Type type = this.type;
    if (type instanceof Class)
      return this.rawType.isAssignableFrom(.Gson.Types.getRawType(paramType)); 
    if (type instanceof ParameterizedType)
      return isAssignableFrom(paramType, (ParameterizedType)type, new HashMap<>()); 
    if (type instanceof GenericArrayType) {
      boolean bool1 = bool;
      if (this.rawType.isAssignableFrom(.Gson.Types.getRawType(paramType))) {
        bool1 = bool;
        if (isAssignableFrom(paramType, (GenericArrayType)this.type))
          bool1 = true; 
      } 
      return bool1;
    } 
    throw buildUnsupportedTypeException(type, new Class[] { Class.class, ParameterizedType.class, GenericArrayType.class });
  }
  
  public final String toString() {
    return .Gson.Types.typeToString(this.type);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\reflect\TypeToken.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */