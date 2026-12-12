package com.google.gson.internal;

import java.io.Serializable;
import java.lang.reflect.Array;
import java.lang.reflect.GenericArrayType;
import java.lang.reflect.Modifier;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;
import java.lang.reflect.WildcardType;
import java.util.Arrays;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Objects;
import java.util.Properties;

public final class $Gson$Types {
  static final boolean $assertionsDisabled = false;
  
  static final Type[] EMPTY_TYPE_ARRAY = new Type[0];
  
  private $Gson$Types() {
    throw new UnsupportedOperationException();
  }
  
  public static GenericArrayType arrayOf(Type paramType) {
    return new GenericArrayTypeImpl(paramType);
  }
  
  public static Type canonicalize(Type paramType) {
    if (paramType instanceof Class) {
      Class clazz = (Class)paramType;
      paramType = clazz;
      if (clazz.isArray())
        paramType = new GenericArrayTypeImpl(canonicalize(clazz.getComponentType())); 
      return paramType;
    } 
    if (paramType instanceof ParameterizedType) {
      paramType = paramType;
      return new ParameterizedTypeImpl(paramType.getOwnerType(), paramType.getRawType(), paramType.getActualTypeArguments());
    } 
    if (paramType instanceof GenericArrayType)
      return new GenericArrayTypeImpl(((GenericArrayType)paramType).getGenericComponentType()); 
    if (paramType instanceof WildcardType) {
      paramType = paramType;
      return new WildcardTypeImpl(paramType.getUpperBounds(), paramType.getLowerBounds());
    } 
    return paramType;
  }
  
  static void checkNotPrimitive(Type paramType) {
    boolean bool;
    if (!(paramType instanceof Class) || !((Class)paramType).isPrimitive()) {
      bool = true;
    } else {
      bool = false;
    } 
    $Gson$Preconditions.checkArgument(bool);
  }
  
  private static Class<?> declaringClassOf(TypeVariable<?> paramTypeVariable) {
    paramTypeVariable = (TypeVariable<?>)paramTypeVariable.getGenericDeclaration();
    if (paramTypeVariable instanceof Class) {
      Class clazz = (Class)paramTypeVariable;
    } else {
      paramTypeVariable = null;
    } 
    return (Class<?>)paramTypeVariable;
  }
  
  private static boolean equal(Object paramObject1, Object paramObject2) {
    return Objects.equals(paramObject1, paramObject2);
  }
  
  public static boolean equals(Type paramType1, Type paramType2) {
    boolean bool1 = true;
    boolean bool2 = true;
    boolean bool3 = true;
    if (paramType1 == paramType2)
      return true; 
    if (paramType1 instanceof Class)
      return paramType1.equals(paramType2); 
    if (paramType1 instanceof ParameterizedType) {
      if (!(paramType2 instanceof ParameterizedType))
        return false; 
      paramType1 = paramType1;
      paramType2 = paramType2;
      if (equal(paramType1.getOwnerType(), paramType2.getOwnerType()) && paramType1.getRawType().equals(paramType2.getRawType()) && Arrays.equals((Object[])paramType1.getActualTypeArguments(), (Object[])paramType2.getActualTypeArguments())) {
        bool1 = bool3;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if (paramType1 instanceof GenericArrayType) {
      if (!(paramType2 instanceof GenericArrayType))
        return false; 
      paramType1 = paramType1;
      paramType2 = paramType2;
      return equals(paramType1.getGenericComponentType(), paramType2.getGenericComponentType());
    } 
    if (paramType1 instanceof WildcardType) {
      if (!(paramType2 instanceof WildcardType))
        return false; 
      paramType1 = paramType1;
      paramType2 = paramType2;
      if (!Arrays.equals((Object[])paramType1.getUpperBounds(), (Object[])paramType2.getUpperBounds()) || !Arrays.equals((Object[])paramType1.getLowerBounds(), (Object[])paramType2.getLowerBounds()))
        bool1 = false; 
      return bool1;
    } 
    if (paramType1 instanceof TypeVariable) {
      if (!(paramType2 instanceof TypeVariable))
        return false; 
      paramType1 = paramType1;
      paramType2 = paramType2;
      if (Objects.equals(paramType1.getGenericDeclaration(), paramType2.getGenericDeclaration()) && paramType1.getName().equals(paramType2.getName())) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    return false;
  }
  
  public static Type getArrayComponentType(Type<?> paramType) {
    if (paramType instanceof GenericArrayType) {
      paramType = ((GenericArrayType)paramType).getGenericComponentType();
    } else {
      paramType = ((Class)paramType).getComponentType();
    } 
    return paramType;
  }
  
  public static Type getCollectionElementType(Type paramType, Class<?> paramClass) {
    paramType = getSupertype(paramType, paramClass, Collection.class);
    return (paramType instanceof ParameterizedType) ? ((ParameterizedType)paramType).getActualTypeArguments()[0] : Object.class;
  }
  
  private static Type getGenericSupertype(Type<?> paramType, Class<?> paramClass1, Class<?> paramClass2) {
    if (paramClass2 == paramClass1)
      return paramType; 
    if (paramClass2.isInterface())
      for (Type<?> paramType : paramClass1.getInterfaces()) {
        if (paramType == paramClass2)
          return paramClass1.getGenericInterfaces()[null]; 
        if (paramClass2.isAssignableFrom((Class<?>)paramType))
          return getGenericSupertype(paramClass1.getGenericInterfaces()[null], null[null], paramClass2); 
      }  
    if (!paramClass1.isInterface())
      while (paramClass1 != Object.class) {
        paramType = paramClass1.getSuperclass();
        if (paramType == paramClass2)
          return paramClass1.getGenericSuperclass(); 
        if (paramClass2.isAssignableFrom((Class<?>)paramType))
          return getGenericSupertype(paramClass1.getGenericSuperclass(), (Class<?>)paramType, paramClass2); 
        Type<?> type = paramType;
      }  
    return paramClass2;
  }
  
  public static Type[] getMapKeyAndValueTypes(Type paramType, Class<?> paramClass) {
    if (paramType == Properties.class)
      return new Type[] { String.class, String.class }; 
    paramType = getSupertype(paramType, paramClass, Map.class);
    return (paramType instanceof ParameterizedType) ? ((ParameterizedType)paramType).getActualTypeArguments() : new Type[] { Object.class, Object.class };
  }
  
  public static Class<?> getRawType(Type paramType) {
    String str;
    if (paramType instanceof Class)
      return (Class)paramType; 
    if (paramType instanceof ParameterizedType) {
      paramType = ((ParameterizedType)paramType).getRawType();
      $Gson$Preconditions.checkArgument(paramType instanceof Class);
      return (Class)paramType;
    } 
    if (paramType instanceof GenericArrayType)
      return Array.newInstance(getRawType(((GenericArrayType)paramType).getGenericComponentType()), 0).getClass(); 
    if (paramType instanceof TypeVariable)
      return Object.class; 
    if (paramType instanceof WildcardType)
      return getRawType(((WildcardType)paramType).getUpperBounds()[0]); 
    if (paramType == null) {
      str = "null";
    } else {
      str = paramType.getClass().getName();
    } 
    throw new IllegalArgumentException("Expected a Class, ParameterizedType, or GenericArrayType, but <" + paramType + "> is of type " + str);
  }
  
  private static Type getSupertype(Type paramType, Class<?> paramClass1, Class<?> paramClass2) {
    Type type = paramType;
    if (paramType instanceof WildcardType)
      type = ((WildcardType)paramType).getUpperBounds()[0]; 
    $Gson$Preconditions.checkArgument(paramClass2.isAssignableFrom(paramClass1));
    return resolve(type, paramClass1, getGenericSupertype(type, paramClass1, paramClass2));
  }
  
  private static int indexOf(Object[] paramArrayOfObject, Object paramObject) {
    int i = paramArrayOfObject.length;
    for (byte b = 0; b < i; b++) {
      if (paramObject.equals(paramArrayOfObject[b]))
        return b; 
    } 
    throw new NoSuchElementException();
  }
  
  public static ParameterizedType newParameterizedTypeWithOwner(Type paramType1, Type paramType2, Type... paramVarArgs) {
    return new ParameterizedTypeImpl(paramType1, paramType2, paramVarArgs);
  }
  
  public static boolean requiresOwnerType(Type paramType) {
    boolean bool = paramType instanceof Class;
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (bool) {
      paramType = paramType;
      bool1 = bool2;
      if (!Modifier.isStatic(paramType.getModifiers())) {
        bool1 = bool2;
        if (paramType.getDeclaringClass() != null)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  public static Type resolve(Type paramType1, Class<?> paramClass, Type paramType2) {
    return resolve(paramType1, paramClass, paramType2, new HashMap<>());
  }
  
  private static Type resolve(Type paramType1, Class<?> paramClass, Type paramType2, Map<TypeVariable<?>, Type> paramMap) {
    // Byte code:
    //   0: aconst_null
    //   1: astore #10
    //   3: aload_2
    //   4: astore #9
    //   6: aload #9
    //   8: instanceof java/lang/reflect/TypeVariable
    //   11: ifeq -> 109
    //   14: aload #9
    //   16: checkcast java/lang/reflect/TypeVariable
    //   19: astore #11
    //   21: aload_3
    //   22: aload #11
    //   24: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   29: checkcast java/lang/reflect/Type
    //   32: astore_2
    //   33: aload_2
    //   34: ifnull -> 54
    //   37: aload_2
    //   38: getstatic java/lang/Void.TYPE : Ljava/lang/Class;
    //   41: if_acmpne -> 50
    //   44: aload #9
    //   46: astore_0
    //   47: goto -> 52
    //   50: aload_2
    //   51: astore_0
    //   52: aload_0
    //   53: areturn
    //   54: aload_3
    //   55: aload #11
    //   57: getstatic java/lang/Void.TYPE : Ljava/lang/Class;
    //   60: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   65: pop
    //   66: aload #10
    //   68: astore_2
    //   69: aload #10
    //   71: ifnonnull -> 77
    //   74: aload #11
    //   76: astore_2
    //   77: aload_0
    //   78: aload_1
    //   79: aload #11
    //   81: invokestatic resolveTypeVariable : (Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/TypeVariable;)Ljava/lang/reflect/Type;
    //   84: astore #12
    //   86: aload_2
    //   87: astore #10
    //   89: aload #12
    //   91: astore #9
    //   93: aload #12
    //   95: aload #11
    //   97: if_acmpne -> 6
    //   100: aload_2
    //   101: astore #11
    //   103: aload #12
    //   105: astore_2
    //   106: goto -> 540
    //   109: aload #9
    //   111: instanceof java/lang/Class
    //   114: ifeq -> 175
    //   117: aload #9
    //   119: checkcast java/lang/Class
    //   122: astore_2
    //   123: aload_2
    //   124: invokevirtual isArray : ()Z
    //   127: ifeq -> 175
    //   130: aload_2
    //   131: invokevirtual getComponentType : ()Ljava/lang/Class;
    //   134: astore #9
    //   136: aload_0
    //   137: aload_1
    //   138: aload #9
    //   140: aload_3
    //   141: invokestatic resolve : (Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    //   144: astore_0
    //   145: aload #9
    //   147: aload_0
    //   148: invokestatic equal : (Ljava/lang/Object;Ljava/lang/Object;)Z
    //   151: ifeq -> 161
    //   154: aload #10
    //   156: astore #11
    //   158: goto -> 540
    //   161: aload_0
    //   162: invokestatic arrayOf : (Ljava/lang/reflect/Type;)Ljava/lang/reflect/GenericArrayType;
    //   165: astore_0
    //   166: aload #10
    //   168: astore #11
    //   170: aload_0
    //   171: astore_2
    //   172: goto -> 540
    //   175: aload #9
    //   177: instanceof java/lang/reflect/GenericArrayType
    //   180: ifeq -> 230
    //   183: aload #9
    //   185: checkcast java/lang/reflect/GenericArrayType
    //   188: astore_2
    //   189: aload_2
    //   190: invokeinterface getGenericComponentType : ()Ljava/lang/reflect/Type;
    //   195: astore #9
    //   197: aload_0
    //   198: aload_1
    //   199: aload #9
    //   201: aload_3
    //   202: invokestatic resolve : (Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    //   205: astore_0
    //   206: aload #9
    //   208: aload_0
    //   209: invokestatic equal : (Ljava/lang/Object;Ljava/lang/Object;)Z
    //   212: ifeq -> 222
    //   215: aload #10
    //   217: astore #11
    //   219: goto -> 540
    //   222: aload_0
    //   223: invokestatic arrayOf : (Ljava/lang/reflect/Type;)Ljava/lang/reflect/GenericArrayType;
    //   226: astore_0
    //   227: goto -> 166
    //   230: aload #9
    //   232: instanceof java/lang/reflect/ParameterizedType
    //   235: istore #8
    //   237: iconst_0
    //   238: istore #6
    //   240: iload #8
    //   242: ifeq -> 406
    //   245: aload #9
    //   247: checkcast java/lang/reflect/ParameterizedType
    //   250: astore #12
    //   252: aload #12
    //   254: invokeinterface getOwnerType : ()Ljava/lang/reflect/Type;
    //   259: astore_2
    //   260: aload_0
    //   261: aload_1
    //   262: aload_2
    //   263: aload_3
    //   264: invokestatic resolve : (Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    //   267: astore #13
    //   269: aload #13
    //   271: aload_2
    //   272: invokestatic equal : (Ljava/lang/Object;Ljava/lang/Object;)Z
    //   275: iconst_1
    //   276: ixor
    //   277: istore #4
    //   279: aload #12
    //   281: invokeinterface getActualTypeArguments : ()[Ljava/lang/reflect/Type;
    //   286: astore #9
    //   288: aload #9
    //   290: arraylength
    //   291: istore #7
    //   293: iload #6
    //   295: iload #7
    //   297: if_icmpge -> 376
    //   300: aload_0
    //   301: aload_1
    //   302: aload #9
    //   304: iload #6
    //   306: aaload
    //   307: aload_3
    //   308: invokestatic resolve : (Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    //   311: astore #11
    //   313: iload #4
    //   315: istore #5
    //   317: aload #9
    //   319: astore_2
    //   320: aload #11
    //   322: aload #9
    //   324: iload #6
    //   326: aaload
    //   327: invokestatic equal : (Ljava/lang/Object;Ljava/lang/Object;)Z
    //   330: ifne -> 363
    //   333: iload #4
    //   335: istore #5
    //   337: aload #9
    //   339: astore_2
    //   340: iload #4
    //   342: ifne -> 357
    //   345: aload #9
    //   347: invokevirtual clone : ()Ljava/lang/Object;
    //   350: checkcast [Ljava/lang/reflect/Type;
    //   353: astore_2
    //   354: iconst_1
    //   355: istore #5
    //   357: aload_2
    //   358: iload #6
    //   360: aload #11
    //   362: aastore
    //   363: iinc #6, 1
    //   366: iload #5
    //   368: istore #4
    //   370: aload_2
    //   371: astore #9
    //   373: goto -> 293
    //   376: aload #10
    //   378: astore #11
    //   380: aload #12
    //   382: astore_2
    //   383: iload #4
    //   385: ifeq -> 540
    //   388: aload #13
    //   390: aload #12
    //   392: invokeinterface getRawType : ()Ljava/lang/reflect/Type;
    //   397: aload #9
    //   399: invokestatic newParameterizedTypeWithOwner : (Ljava/lang/reflect/Type;Ljava/lang/reflect/Type;[Ljava/lang/reflect/Type;)Ljava/lang/reflect/ParameterizedType;
    //   402: astore_0
    //   403: goto -> 166
    //   406: aload #10
    //   408: astore #11
    //   410: aload #9
    //   412: astore_2
    //   413: aload #9
    //   415: instanceof java/lang/reflect/WildcardType
    //   418: ifeq -> 540
    //   421: aload #9
    //   423: checkcast java/lang/reflect/WildcardType
    //   426: astore #9
    //   428: aload #9
    //   430: invokeinterface getLowerBounds : ()[Ljava/lang/reflect/Type;
    //   435: astore #13
    //   437: aload #9
    //   439: invokeinterface getUpperBounds : ()[Ljava/lang/reflect/Type;
    //   444: astore #12
    //   446: aload #13
    //   448: arraylength
    //   449: iconst_1
    //   450: if_icmpne -> 491
    //   453: aload_0
    //   454: aload_1
    //   455: aload #13
    //   457: iconst_0
    //   458: aaload
    //   459: aload_3
    //   460: invokestatic resolve : (Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    //   463: astore_0
    //   464: aload #10
    //   466: astore #11
    //   468: aload #9
    //   470: astore_2
    //   471: aload_0
    //   472: aload #13
    //   474: iconst_0
    //   475: aaload
    //   476: if_acmpeq -> 540
    //   479: aload_0
    //   480: invokestatic supertypeOf : (Ljava/lang/reflect/Type;)Ljava/lang/reflect/WildcardType;
    //   483: astore_2
    //   484: aload #10
    //   486: astore #11
    //   488: goto -> 540
    //   491: aload #10
    //   493: astore #11
    //   495: aload #9
    //   497: astore_2
    //   498: aload #12
    //   500: arraylength
    //   501: iconst_1
    //   502: if_icmpne -> 540
    //   505: aload_0
    //   506: aload_1
    //   507: aload #12
    //   509: iconst_0
    //   510: aaload
    //   511: aload_3
    //   512: invokestatic resolve : (Ljava/lang/reflect/Type;Ljava/lang/Class;Ljava/lang/reflect/Type;Ljava/util/Map;)Ljava/lang/reflect/Type;
    //   515: astore_0
    //   516: aload #10
    //   518: astore #11
    //   520: aload #9
    //   522: astore_2
    //   523: aload_0
    //   524: aload #12
    //   526: iconst_0
    //   527: aaload
    //   528: if_acmpeq -> 540
    //   531: aload_0
    //   532: invokestatic subtypeOf : (Ljava/lang/reflect/Type;)Ljava/lang/reflect/WildcardType;
    //   535: astore_2
    //   536: aload #10
    //   538: astore #11
    //   540: aload #11
    //   542: ifnull -> 555
    //   545: aload_3
    //   546: aload #11
    //   548: aload_2
    //   549: invokeinterface put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   554: pop
    //   555: aload_2
    //   556: areturn
  }
  
  private static Type resolveTypeVariable(Type paramType, Class<?> paramClass, TypeVariable<?> paramTypeVariable) {
    Class<?> clazz = declaringClassOf(paramTypeVariable);
    if (clazz == null)
      return paramTypeVariable; 
    paramType = getGenericSupertype(paramType, paramClass, clazz);
    if (paramType instanceof ParameterizedType) {
      int i = indexOf((Object[])clazz.getTypeParameters(), paramTypeVariable);
      return ((ParameterizedType)paramType).getActualTypeArguments()[i];
    } 
    return paramTypeVariable;
  }
  
  public static WildcardType subtypeOf(Type paramType) {
    Type[] arrayOfType;
    if (paramType instanceof WildcardType) {
      arrayOfType = ((WildcardType)paramType).getUpperBounds();
    } else {
      arrayOfType = new Type[] { (Type)arrayOfType };
    } 
    return new WildcardTypeImpl(arrayOfType, EMPTY_TYPE_ARRAY);
  }
  
  public static WildcardType supertypeOf(Type paramType) {
    Type[] arrayOfType;
    if (paramType instanceof WildcardType) {
      arrayOfType = ((WildcardType)paramType).getLowerBounds();
    } else {
      arrayOfType = new Type[] { (Type)arrayOfType };
    } 
    return new WildcardTypeImpl(new Type[] { Object.class }, arrayOfType);
  }
  
  public static String typeToString(Type paramType) {
    String str;
    if (paramType instanceof Class) {
      str = ((Class)paramType).getName();
    } else {
      str = str.toString();
    } 
    return str;
  }
  
  private static final class GenericArrayTypeImpl implements GenericArrayType, Serializable {
    private static final long serialVersionUID = 0L;
    
    private final Type componentType;
    
    public GenericArrayTypeImpl(Type param1Type) {
      Objects.requireNonNull(param1Type);
      this.componentType = $Gson$Types.canonicalize(param1Type);
    }
    
    public boolean equals(Object param1Object) {
      boolean bool;
      if (param1Object instanceof GenericArrayType && $Gson$Types.equals(this, (GenericArrayType)param1Object)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public Type getGenericComponentType() {
      return this.componentType;
    }
    
    public int hashCode() {
      return this.componentType.hashCode();
    }
    
    public String toString() {
      return $Gson$Types.typeToString(this.componentType) + "[]";
    }
  }
  
  private static final class ParameterizedTypeImpl implements ParameterizedType, Serializable {
    private static final long serialVersionUID = 0L;
    
    private final Type ownerType;
    
    private final Type rawType;
    
    private final Type[] typeArguments;
    
    public ParameterizedTypeImpl(Type param1Type1, Type param1Type2, Type... param1VarArgs) {
      Objects.requireNonNull(param1Type2);
      if (param1Type1 != null || !$Gson$Types.requiresOwnerType(param1Type2)) {
        if (param1Type1 == null) {
          param1Type1 = null;
        } else {
          param1Type1 = $Gson$Types.canonicalize(param1Type1);
        } 
        this.ownerType = param1Type1;
        this.rawType = $Gson$Types.canonicalize(param1Type2);
        Type[] arrayOfType = (Type[])param1VarArgs.clone();
        this.typeArguments = arrayOfType;
        int i = arrayOfType.length;
        for (byte b = 0; b < i; b++) {
          Objects.requireNonNull(this.typeArguments[b]);
          $Gson$Types.checkNotPrimitive(this.typeArguments[b]);
          arrayOfType = this.typeArguments;
          arrayOfType[b] = $Gson$Types.canonicalize(arrayOfType[b]);
        } 
        return;
      } 
      throw new IllegalArgumentException("Must specify owner type for " + param1Type2);
    }
    
    private static int hashCodeOrZero(Object param1Object) {
      boolean bool;
      if (param1Object != null) {
        bool = param1Object.hashCode();
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public boolean equals(Object param1Object) {
      boolean bool;
      if (param1Object instanceof ParameterizedType && $Gson$Types.equals(this, (ParameterizedType)param1Object)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public Type[] getActualTypeArguments() {
      return (Type[])this.typeArguments.clone();
    }
    
    public Type getOwnerType() {
      return this.ownerType;
    }
    
    public Type getRawType() {
      return this.rawType;
    }
    
    public int hashCode() {
      return Arrays.hashCode((Object[])this.typeArguments) ^ this.rawType.hashCode() ^ hashCodeOrZero(this.ownerType);
    }
    
    public String toString() {
      int i = this.typeArguments.length;
      if (i == 0)
        return $Gson$Types.typeToString(this.rawType); 
      StringBuilder stringBuilder = new StringBuilder((i + 1) * 30);
      stringBuilder.append($Gson$Types.typeToString(this.rawType)).append("<").append($Gson$Types.typeToString(this.typeArguments[0]));
      for (byte b = 1; b < i; b++)
        stringBuilder.append(", ").append($Gson$Types.typeToString(this.typeArguments[b])); 
      return stringBuilder.append(">").toString();
    }
  }
  
  private static final class WildcardTypeImpl implements WildcardType, Serializable {
    private static final long serialVersionUID = 0L;
    
    private final Type lowerBound;
    
    private final Type upperBound;
    
    public WildcardTypeImpl(Type[] param1ArrayOfType1, Type[] param1ArrayOfType2) {
      boolean bool1;
      int i = param1ArrayOfType2.length;
      boolean bool2 = true;
      if (i <= 1) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      $Gson$Preconditions.checkArgument(bool1);
      if (param1ArrayOfType1.length == 1) {
        bool1 = true;
      } else {
        bool1 = false;
      } 
      $Gson$Preconditions.checkArgument(bool1);
      if (param1ArrayOfType2.length == 1) {
        Objects.requireNonNull(param1ArrayOfType2[0]);
        $Gson$Types.checkNotPrimitive(param1ArrayOfType2[0]);
        if (param1ArrayOfType1[0] == Object.class) {
          bool1 = bool2;
        } else {
          bool1 = false;
        } 
        $Gson$Preconditions.checkArgument(bool1);
        this.lowerBound = $Gson$Types.canonicalize(param1ArrayOfType2[0]);
        this.upperBound = Object.class;
      } else {
        Objects.requireNonNull(param1ArrayOfType1[0]);
        $Gson$Types.checkNotPrimitive(param1ArrayOfType1[0]);
        this.lowerBound = null;
        this.upperBound = $Gson$Types.canonicalize(param1ArrayOfType1[0]);
      } 
    }
    
    public boolean equals(Object param1Object) {
      boolean bool;
      if (param1Object instanceof WildcardType && $Gson$Types.equals(this, (WildcardType)param1Object)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public Type[] getLowerBounds() {
      Type[] arrayOfType;
      Type type = this.lowerBound;
      if (type != null) {
        arrayOfType = new Type[1];
        arrayOfType[0] = type;
      } else {
        arrayOfType = $Gson$Types.EMPTY_TYPE_ARRAY;
      } 
      return arrayOfType;
    }
    
    public Type[] getUpperBounds() {
      return new Type[] { this.upperBound };
    }
    
    public int hashCode() {
      boolean bool;
      Type type = this.lowerBound;
      if (type != null) {
        bool = type.hashCode() + 31;
      } else {
        bool = true;
      } 
      return bool ^ this.upperBound.hashCode() + 31;
    }
    
    public String toString() {
      return (this.lowerBound != null) ? ("? super " + $Gson$Types.typeToString(this.lowerBound)) : ((this.upperBound == Object.class) ? "?" : ("? extends " + $Gson$Types.typeToString(this.upperBound)));
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\$Gson$Types.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */