package com.google.gson;

import com.google.gson.internal.;
import com.google.gson.internal.Excluder;
import com.google.gson.internal.bind.TreeTypeAdapter;
import com.google.gson.internal.bind.TypeAdapters;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.text.SimpleDateFormat;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;

public final class GsonBuilder {
  private boolean complexMapKeySerialization;
  
  private String datePattern;
  
  private int dateStyle;
  
  private boolean escapeHtmlChars;
  
  private Excluder excluder = Excluder.DEFAULT;
  
  private final List<TypeAdapterFactory> factories;
  
  private FieldNamingStrategy fieldNamingPolicy = FieldNamingPolicy.IDENTITY;
  
  private FormattingStyle formattingStyle;
  
  private boolean generateNonExecutableJson;
  
  private final List<TypeAdapterFactory> hierarchyFactories;
  
  private final Map<Type, InstanceCreator<?>> instanceCreators;
  
  private LongSerializationPolicy longSerializationPolicy = LongSerializationPolicy.DEFAULT;
  
  private ToNumberStrategy numberToNumberStrategy;
  
  private ToNumberStrategy objectToNumberStrategy;
  
  private final ArrayDeque<ReflectionAccessFilter> reflectionFilters;
  
  private boolean serializeNulls;
  
  private boolean serializeSpecialFloatingPointValues;
  
  private Strictness strictness;
  
  private int timeStyle;
  
  private boolean useJdkUnsafe;
  
  public GsonBuilder() {
    this.instanceCreators = new HashMap<>();
    this.factories = new ArrayList<>();
    this.hierarchyFactories = new ArrayList<>();
    this.serializeNulls = false;
    this.datePattern = Gson.DEFAULT_DATE_PATTERN;
    this.dateStyle = 2;
    this.timeStyle = 2;
    this.complexMapKeySerialization = false;
    this.serializeSpecialFloatingPointValues = false;
    this.escapeHtmlChars = true;
    this.formattingStyle = Gson.DEFAULT_FORMATTING_STYLE;
    this.generateNonExecutableJson = false;
    this.strictness = Gson.DEFAULT_STRICTNESS;
    this.useJdkUnsafe = true;
    this.objectToNumberStrategy = Gson.DEFAULT_OBJECT_TO_NUMBER_STRATEGY;
    this.numberToNumberStrategy = Gson.DEFAULT_NUMBER_TO_NUMBER_STRATEGY;
    this.reflectionFilters = new ArrayDeque<>();
  }
  
  GsonBuilder(Gson paramGson) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    this.instanceCreators = (Map)hashMap;
    ArrayList<TypeAdapterFactory> arrayList2 = new ArrayList();
    this.factories = arrayList2;
    ArrayList<TypeAdapterFactory> arrayList1 = new ArrayList();
    this.hierarchyFactories = arrayList1;
    this.serializeNulls = false;
    this.datePattern = Gson.DEFAULT_DATE_PATTERN;
    this.dateStyle = 2;
    this.timeStyle = 2;
    this.complexMapKeySerialization = false;
    this.serializeSpecialFloatingPointValues = false;
    this.escapeHtmlChars = true;
    this.formattingStyle = Gson.DEFAULT_FORMATTING_STYLE;
    this.generateNonExecutableJson = false;
    this.strictness = Gson.DEFAULT_STRICTNESS;
    this.useJdkUnsafe = true;
    this.objectToNumberStrategy = Gson.DEFAULT_OBJECT_TO_NUMBER_STRATEGY;
    this.numberToNumberStrategy = Gson.DEFAULT_NUMBER_TO_NUMBER_STRATEGY;
    ArrayDeque<ReflectionAccessFilter> arrayDeque = new ArrayDeque();
    this.reflectionFilters = arrayDeque;
    this.excluder = paramGson.excluder;
    this.fieldNamingPolicy = paramGson.fieldNamingStrategy;
    hashMap.putAll(paramGson.instanceCreators);
    this.serializeNulls = paramGson.serializeNulls;
    this.complexMapKeySerialization = paramGson.complexMapKeySerialization;
    this.generateNonExecutableJson = paramGson.generateNonExecutableJson;
    this.escapeHtmlChars = paramGson.htmlSafe;
    this.formattingStyle = paramGson.formattingStyle;
    this.strictness = paramGson.strictness;
    this.serializeSpecialFloatingPointValues = paramGson.serializeSpecialFloatingPointValues;
    this.longSerializationPolicy = paramGson.longSerializationPolicy;
    this.datePattern = paramGson.datePattern;
    this.dateStyle = paramGson.dateStyle;
    this.timeStyle = paramGson.timeStyle;
    arrayList2.addAll(paramGson.builderFactories);
    arrayList1.addAll(paramGson.builderHierarchyFactories);
    this.useJdkUnsafe = paramGson.useJdkUnsafe;
    this.objectToNumberStrategy = paramGson.objectToNumberStrategy;
    this.numberToNumberStrategy = paramGson.numberToNumberStrategy;
    arrayDeque.addAll(paramGson.reflectionFilters);
  }
  
  private static void addTypeAdaptersForDate(String paramString, int paramInt1, int paramInt2, List<TypeAdapterFactory> paramList) {
    // Byte code:
    //   0: getstatic com/google/gson/internal/sql/SqlTypesSupport.SUPPORTS_SQL_TYPES : Z
    //   3: istore #4
    //   5: aconst_null
    //   6: astore #8
    //   8: aload_0
    //   9: ifnull -> 68
    //   12: aload_0
    //   13: invokevirtual trim : ()Ljava/lang/String;
    //   16: invokevirtual isEmpty : ()Z
    //   19: ifne -> 68
    //   22: getstatic com/google/gson/internal/bind/DefaultDateTypeAdapter$DateType.DATE : Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    //   25: aload_0
    //   26: invokevirtual createAdapterFactory : (Ljava/lang/String;)Lcom/google/gson/TypeAdapterFactory;
    //   29: astore #7
    //   31: aload #7
    //   33: astore #6
    //   35: iload #4
    //   37: ifeq -> 119
    //   40: getstatic com/google/gson/internal/sql/SqlTypesSupport.TIMESTAMP_DATE_TYPE : Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    //   43: aload_0
    //   44: invokevirtual createAdapterFactory : (Ljava/lang/String;)Lcom/google/gson/TypeAdapterFactory;
    //   47: astore #6
    //   49: getstatic com/google/gson/internal/sql/SqlTypesSupport.DATE_DATE_TYPE : Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    //   52: aload_0
    //   53: invokevirtual createAdapterFactory : (Ljava/lang/String;)Lcom/google/gson/TypeAdapterFactory;
    //   56: astore #5
    //   58: aload #6
    //   60: astore_0
    //   61: aload #7
    //   63: astore #6
    //   65: goto -> 125
    //   68: iload_1
    //   69: iconst_2
    //   70: if_icmpne -> 82
    //   73: iload_2
    //   74: iconst_2
    //   75: if_icmpeq -> 81
    //   78: goto -> 82
    //   81: return
    //   82: getstatic com/google/gson/internal/bind/DefaultDateTypeAdapter$DateType.DATE : Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    //   85: iload_1
    //   86: iload_2
    //   87: invokevirtual createAdapterFactory : (II)Lcom/google/gson/TypeAdapterFactory;
    //   90: astore #6
    //   92: iload #4
    //   94: ifeq -> 119
    //   97: getstatic com/google/gson/internal/sql/SqlTypesSupport.TIMESTAMP_DATE_TYPE : Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    //   100: iload_1
    //   101: iload_2
    //   102: invokevirtual createAdapterFactory : (II)Lcom/google/gson/TypeAdapterFactory;
    //   105: astore_0
    //   106: getstatic com/google/gson/internal/sql/SqlTypesSupport.DATE_DATE_TYPE : Lcom/google/gson/internal/bind/DefaultDateTypeAdapter$DateType;
    //   109: iload_1
    //   110: iload_2
    //   111: invokevirtual createAdapterFactory : (II)Lcom/google/gson/TypeAdapterFactory;
    //   114: astore #5
    //   116: goto -> 125
    //   119: aconst_null
    //   120: astore #5
    //   122: aload #8
    //   124: astore_0
    //   125: aload_3
    //   126: aload #6
    //   128: invokeinterface add : (Ljava/lang/Object;)Z
    //   133: pop
    //   134: iload #4
    //   136: ifeq -> 156
    //   139: aload_3
    //   140: aload_0
    //   141: invokeinterface add : (Ljava/lang/Object;)Z
    //   146: pop
    //   147: aload_3
    //   148: aload #5
    //   150: invokeinterface add : (Ljava/lang/Object;)Z
    //   155: pop
    //   156: return
  }
  
  private static int checkDateFormatStyle(int paramInt) {
    if (paramInt >= 0 && paramInt <= 3)
      return paramInt; 
    throw new IllegalArgumentException("Invalid style: " + paramInt);
  }
  
  private static boolean isTypeObjectOrJsonElement(Type paramType) {
    boolean bool;
    if (paramType instanceof Class && (paramType == Object.class || JsonElement.class.isAssignableFrom((Class)paramType))) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public GsonBuilder addDeserializationExclusionStrategy(ExclusionStrategy paramExclusionStrategy) {
    Objects.requireNonNull(paramExclusionStrategy);
    this.excluder = this.excluder.withExclusionStrategy(paramExclusionStrategy, false, true);
    return this;
  }
  
  public GsonBuilder addReflectionAccessFilter(ReflectionAccessFilter paramReflectionAccessFilter) {
    Objects.requireNonNull(paramReflectionAccessFilter);
    this.reflectionFilters.addFirst(paramReflectionAccessFilter);
    return this;
  }
  
  public GsonBuilder addSerializationExclusionStrategy(ExclusionStrategy paramExclusionStrategy) {
    Objects.requireNonNull(paramExclusionStrategy);
    this.excluder = this.excluder.withExclusionStrategy(paramExclusionStrategy, true, false);
    return this;
  }
  
  public Gson create() {
    ArrayList<TypeAdapterFactory> arrayList1 = new ArrayList(this.factories.size() + this.hierarchyFactories.size() + 3);
    arrayList1.addAll(this.factories);
    Collections.reverse(arrayList1);
    ArrayList<TypeAdapterFactory> arrayList2 = new ArrayList<>(this.hierarchyFactories);
    Collections.reverse(arrayList2);
    arrayList1.addAll(arrayList2);
    addTypeAdaptersForDate(this.datePattern, this.dateStyle, this.timeStyle, arrayList1);
    return new Gson(this.excluder, this.fieldNamingPolicy, new HashMap<>(this.instanceCreators), this.serializeNulls, this.complexMapKeySerialization, this.generateNonExecutableJson, this.escapeHtmlChars, this.formattingStyle, this.strictness, this.serializeSpecialFloatingPointValues, this.useJdkUnsafe, this.longSerializationPolicy, this.datePattern, this.dateStyle, this.timeStyle, new ArrayList<>(this.factories), new ArrayList<>(this.hierarchyFactories), arrayList1, this.objectToNumberStrategy, this.numberToNumberStrategy, new ArrayList<>(this.reflectionFilters));
  }
  
  public GsonBuilder disableHtmlEscaping() {
    this.escapeHtmlChars = false;
    return this;
  }
  
  public GsonBuilder disableInnerClassSerialization() {
    this.excluder = this.excluder.disableInnerClassSerialization();
    return this;
  }
  
  public GsonBuilder disableJdkUnsafe() {
    this.useJdkUnsafe = false;
    return this;
  }
  
  public GsonBuilder enableComplexMapKeySerialization() {
    this.complexMapKeySerialization = true;
    return this;
  }
  
  public GsonBuilder excludeFieldsWithModifiers(int... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs);
    this.excluder = this.excluder.withModifiers(paramVarArgs);
    return this;
  }
  
  public GsonBuilder excludeFieldsWithoutExposeAnnotation() {
    this.excluder = this.excluder.excludeFieldsWithoutExposeAnnotation();
    return this;
  }
  
  public GsonBuilder generateNonExecutableJson() {
    this.generateNonExecutableJson = true;
    return this;
  }
  
  public GsonBuilder registerTypeAdapter(Type paramType, Object paramObject) {
    TypeAdapterFactory typeAdapterFactory;
    boolean bool;
    Objects.requireNonNull(paramType);
    boolean bool1 = paramObject instanceof JsonSerializer;
    if (bool1 || paramObject instanceof JsonDeserializer || paramObject instanceof InstanceCreator || paramObject instanceof TypeAdapter) {
      bool = true;
    } else {
      bool = false;
    } 
    .Gson.Preconditions.checkArgument(bool);
    if (!isTypeObjectOrJsonElement(paramType)) {
      if (paramObject instanceof InstanceCreator)
        this.instanceCreators.put(paramType, (InstanceCreator)paramObject); 
      if (bool1 || paramObject instanceof JsonDeserializer) {
        TypeToken typeToken = TypeToken.get(paramType);
        this.factories.add(TreeTypeAdapter.newFactoryWithMatchRawType(typeToken, paramObject));
      } 
      if (paramObject instanceof TypeAdapter) {
        typeAdapterFactory = TypeAdapters.newFactory(TypeToken.get(paramType), (TypeAdapter)paramObject);
        this.factories.add(typeAdapterFactory);
      } 
      return this;
    } 
    throw new IllegalArgumentException("Cannot override built-in adapter for " + typeAdapterFactory);
  }
  
  public GsonBuilder registerTypeAdapterFactory(TypeAdapterFactory paramTypeAdapterFactory) {
    Objects.requireNonNull(paramTypeAdapterFactory);
    this.factories.add(paramTypeAdapterFactory);
    return this;
  }
  
  public GsonBuilder registerTypeHierarchyAdapter(Class<?> paramClass, Object paramObject) {
    TypeAdapterFactory typeAdapterFactory;
    boolean bool;
    Objects.requireNonNull(paramClass);
    boolean bool1 = paramObject instanceof JsonSerializer;
    if (bool1 || paramObject instanceof JsonDeserializer || paramObject instanceof TypeAdapter) {
      bool = true;
    } else {
      bool = false;
    } 
    .Gson.Preconditions.checkArgument(bool);
    if (!JsonElement.class.isAssignableFrom(paramClass)) {
      if (paramObject instanceof JsonDeserializer || bool1)
        this.hierarchyFactories.add(TreeTypeAdapter.newTypeHierarchyFactory(paramClass, paramObject)); 
      if (paramObject instanceof TypeAdapter) {
        typeAdapterFactory = TypeAdapters.newTypeHierarchyFactory(paramClass, (TypeAdapter)paramObject);
        this.factories.add(typeAdapterFactory);
      } 
      return this;
    } 
    throw new IllegalArgumentException("Cannot override built-in adapter for " + typeAdapterFactory);
  }
  
  public GsonBuilder serializeNulls() {
    this.serializeNulls = true;
    return this;
  }
  
  public GsonBuilder serializeSpecialFloatingPointValues() {
    this.serializeSpecialFloatingPointValues = true;
    return this;
  }
  
  @Deprecated
  public GsonBuilder setDateFormat(int paramInt) {
    this.dateStyle = checkDateFormatStyle(paramInt);
    this.datePattern = null;
    return this;
  }
  
  public GsonBuilder setDateFormat(int paramInt1, int paramInt2) {
    this.dateStyle = checkDateFormatStyle(paramInt1);
    this.timeStyle = checkDateFormatStyle(paramInt2);
    this.datePattern = null;
    return this;
  }
  
  public GsonBuilder setDateFormat(String paramString) {
    if (paramString != null)
      try {
        new SimpleDateFormat(paramString);
      } catch (IllegalArgumentException illegalArgumentException) {
        throw new IllegalArgumentException("The date pattern '" + paramString + "' is not valid", illegalArgumentException);
      }  
    this.datePattern = paramString;
    return this;
  }
  
  public GsonBuilder setExclusionStrategies(ExclusionStrategy... paramVarArgs) {
    Objects.requireNonNull(paramVarArgs);
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      ExclusionStrategy exclusionStrategy = paramVarArgs[b];
      this.excluder = this.excluder.withExclusionStrategy(exclusionStrategy, true, true);
    } 
    return this;
  }
  
  public GsonBuilder setFieldNamingPolicy(FieldNamingPolicy paramFieldNamingPolicy) {
    return setFieldNamingStrategy(paramFieldNamingPolicy);
  }
  
  public GsonBuilder setFieldNamingStrategy(FieldNamingStrategy paramFieldNamingStrategy) {
    this.fieldNamingPolicy = Objects.<FieldNamingStrategy>requireNonNull(paramFieldNamingStrategy);
    return this;
  }
  
  public GsonBuilder setFormattingStyle(FormattingStyle paramFormattingStyle) {
    this.formattingStyle = Objects.<FormattingStyle>requireNonNull(paramFormattingStyle);
    return this;
  }
  
  @Deprecated
  public GsonBuilder setLenient() {
    return setStrictness(Strictness.LENIENT);
  }
  
  public GsonBuilder setLongSerializationPolicy(LongSerializationPolicy paramLongSerializationPolicy) {
    this.longSerializationPolicy = Objects.<LongSerializationPolicy>requireNonNull(paramLongSerializationPolicy);
    return this;
  }
  
  public GsonBuilder setNumberToNumberStrategy(ToNumberStrategy paramToNumberStrategy) {
    this.numberToNumberStrategy = Objects.<ToNumberStrategy>requireNonNull(paramToNumberStrategy);
    return this;
  }
  
  public GsonBuilder setObjectToNumberStrategy(ToNumberStrategy paramToNumberStrategy) {
    this.objectToNumberStrategy = Objects.<ToNumberStrategy>requireNonNull(paramToNumberStrategy);
    return this;
  }
  
  public GsonBuilder setPrettyPrinting() {
    return setFormattingStyle(FormattingStyle.PRETTY);
  }
  
  public GsonBuilder setStrictness(Strictness paramStrictness) {
    this.strictness = Objects.<Strictness>requireNonNull(paramStrictness);
    return this;
  }
  
  public GsonBuilder setVersion(double paramDouble) {
    if (!Double.isNaN(paramDouble) && paramDouble >= 0.0D) {
      this.excluder = this.excluder.withVersion(paramDouble);
      return this;
    } 
    throw new IllegalArgumentException("Invalid version: " + paramDouble);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\GsonBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */