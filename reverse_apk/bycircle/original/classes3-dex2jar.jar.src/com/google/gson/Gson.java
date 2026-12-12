package com.google.gson;

import com.google.gson.internal.ConstructorConstructor;
import com.google.gson.internal.Excluder;
import com.google.gson.internal.LazilyParsedNumber;
import com.google.gson.internal.Primitives;
import com.google.gson.internal.Streams;
import com.google.gson.internal.bind.ArrayTypeAdapter;
import com.google.gson.internal.bind.CollectionTypeAdapterFactory;
import com.google.gson.internal.bind.DefaultDateTypeAdapter;
import com.google.gson.internal.bind.JsonAdapterAnnotationTypeAdapterFactory;
import com.google.gson.internal.bind.JsonTreeReader;
import com.google.gson.internal.bind.JsonTreeWriter;
import com.google.gson.internal.bind.MapTypeAdapterFactory;
import com.google.gson.internal.bind.NumberTypeAdapter;
import com.google.gson.internal.bind.ObjectTypeAdapter;
import com.google.gson.internal.bind.ReflectiveTypeAdapterFactory;
import com.google.gson.internal.bind.SerializationDelegatingTypeAdapter;
import com.google.gson.internal.bind.TypeAdapters;
import com.google.gson.internal.sql.SqlTypesSupport;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import com.google.gson.stream.MalformedJsonException;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.io.StringWriter;
import java.io.Writer;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicLongArray;

public final class Gson {
  static final boolean DEFAULT_COMPLEX_MAP_KEYS = false;
  
  static final String DEFAULT_DATE_PATTERN;
  
  static final boolean DEFAULT_ESCAPE_HTML = true;
  
  static final FieldNamingStrategy DEFAULT_FIELD_NAMING_STRATEGY;
  
  static final FormattingStyle DEFAULT_FORMATTING_STYLE = FormattingStyle.COMPACT;
  
  static final boolean DEFAULT_JSON_NON_EXECUTABLE = false;
  
  static final ToNumberStrategy DEFAULT_NUMBER_TO_NUMBER_STRATEGY;
  
  static final ToNumberStrategy DEFAULT_OBJECT_TO_NUMBER_STRATEGY;
  
  static final boolean DEFAULT_SERIALIZE_NULLS = false;
  
  static final boolean DEFAULT_SPECIALIZE_FLOAT_VALUES = false;
  
  static final Strictness DEFAULT_STRICTNESS;
  
  static final boolean DEFAULT_USE_JDK_UNSAFE = true;
  
  private static final String JSON_NON_EXECUTABLE_PREFIX = ")]}'\n";
  
  final List<TypeAdapterFactory> builderFactories;
  
  final List<TypeAdapterFactory> builderHierarchyFactories;
  
  final boolean complexMapKeySerialization;
  
  private final ConstructorConstructor constructorConstructor;
  
  final String datePattern;
  
  final int dateStyle;
  
  final Excluder excluder;
  
  final List<TypeAdapterFactory> factories;
  
  final FieldNamingStrategy fieldNamingStrategy;
  
  final FormattingStyle formattingStyle;
  
  final boolean generateNonExecutableJson;
  
  final boolean htmlSafe;
  
  final Map<Type, InstanceCreator<?>> instanceCreators;
  
  private final JsonAdapterAnnotationTypeAdapterFactory jsonAdapterFactory;
  
  final LongSerializationPolicy longSerializationPolicy;
  
  final ToNumberStrategy numberToNumberStrategy;
  
  final ToNumberStrategy objectToNumberStrategy;
  
  final List<ReflectionAccessFilter> reflectionFilters;
  
  final boolean serializeNulls;
  
  final boolean serializeSpecialFloatingPointValues;
  
  final Strictness strictness;
  
  private final ThreadLocal<Map<TypeToken<?>, TypeAdapter<?>>> threadLocalAdapterResults = new ThreadLocal<>();
  
  final int timeStyle;
  
  private final ConcurrentMap<TypeToken<?>, TypeAdapter<?>> typeTokenCache = new ConcurrentHashMap<>();
  
  final boolean useJdkUnsafe;
  
  static {
    DEFAULT_DATE_PATTERN = null;
    DEFAULT_FIELD_NAMING_STRATEGY = FieldNamingPolicy.IDENTITY;
    DEFAULT_OBJECT_TO_NUMBER_STRATEGY = ToNumberPolicy.DOUBLE;
    DEFAULT_NUMBER_TO_NUMBER_STRATEGY = ToNumberPolicy.LAZILY_PARSED_NUMBER;
  }
  
  public Gson() {
    this(Excluder.DEFAULT, DEFAULT_FIELD_NAMING_STRATEGY, Collections.emptyMap(), false, false, false, true, DEFAULT_FORMATTING_STYLE, DEFAULT_STRICTNESS, false, true, LongSerializationPolicy.DEFAULT, DEFAULT_DATE_PATTERN, 2, 2, Collections.emptyList(), Collections.emptyList(), Collections.emptyList(), DEFAULT_OBJECT_TO_NUMBER_STRATEGY, DEFAULT_NUMBER_TO_NUMBER_STRATEGY, Collections.emptyList());
  }
  
  Gson(Excluder paramExcluder, FieldNamingStrategy paramFieldNamingStrategy, Map<Type, InstanceCreator<?>> paramMap, boolean paramBoolean1, boolean paramBoolean2, boolean paramBoolean3, boolean paramBoolean4, FormattingStyle paramFormattingStyle, Strictness paramStrictness, boolean paramBoolean5, boolean paramBoolean6, LongSerializationPolicy paramLongSerializationPolicy, String paramString, int paramInt1, int paramInt2, List<TypeAdapterFactory> paramList1, List<TypeAdapterFactory> paramList2, List<TypeAdapterFactory> paramList3, ToNumberStrategy paramToNumberStrategy1, ToNumberStrategy paramToNumberStrategy2, List<ReflectionAccessFilter> paramList) {
    this.excluder = paramExcluder;
    this.fieldNamingStrategy = paramFieldNamingStrategy;
    this.instanceCreators = paramMap;
    ConstructorConstructor constructorConstructor = new ConstructorConstructor(paramMap, paramBoolean6, paramList);
    this.constructorConstructor = constructorConstructor;
    this.serializeNulls = paramBoolean1;
    this.complexMapKeySerialization = paramBoolean2;
    this.generateNonExecutableJson = paramBoolean3;
    this.htmlSafe = paramBoolean4;
    this.formattingStyle = paramFormattingStyle;
    this.strictness = paramStrictness;
    this.serializeSpecialFloatingPointValues = paramBoolean5;
    this.useJdkUnsafe = paramBoolean6;
    this.longSerializationPolicy = paramLongSerializationPolicy;
    this.datePattern = paramString;
    this.dateStyle = paramInt1;
    this.timeStyle = paramInt2;
    this.builderFactories = paramList1;
    this.builderHierarchyFactories = paramList2;
    this.objectToNumberStrategy = paramToNumberStrategy1;
    this.numberToNumberStrategy = paramToNumberStrategy2;
    this.reflectionFilters = paramList;
    ArrayList<TypeAdapterFactory> arrayList = new ArrayList();
    arrayList.add(TypeAdapters.JSON_ELEMENT_FACTORY);
    arrayList.add(ObjectTypeAdapter.getFactory(paramToNumberStrategy1));
    arrayList.add(paramExcluder);
    arrayList.addAll(paramList3);
    arrayList.add(TypeAdapters.STRING_FACTORY);
    arrayList.add(TypeAdapters.INTEGER_FACTORY);
    arrayList.add(TypeAdapters.BOOLEAN_FACTORY);
    arrayList.add(TypeAdapters.BYTE_FACTORY);
    arrayList.add(TypeAdapters.SHORT_FACTORY);
    TypeAdapter<Number> typeAdapter = longAdapter(paramLongSerializationPolicy);
    arrayList.add(TypeAdapters.newFactory(long.class, Long.class, typeAdapter));
    arrayList.add(TypeAdapters.newFactory(double.class, Double.class, doubleAdapter(paramBoolean5)));
    arrayList.add(TypeAdapters.newFactory(float.class, Float.class, floatAdapter(paramBoolean5)));
    arrayList.add(NumberTypeAdapter.getFactory(paramToNumberStrategy2));
    arrayList.add(TypeAdapters.ATOMIC_INTEGER_FACTORY);
    arrayList.add(TypeAdapters.ATOMIC_BOOLEAN_FACTORY);
    arrayList.add(TypeAdapters.newFactory(AtomicLong.class, atomicLongAdapter(typeAdapter)));
    arrayList.add(TypeAdapters.newFactory(AtomicLongArray.class, atomicLongArrayAdapter(typeAdapter)));
    arrayList.add(TypeAdapters.ATOMIC_INTEGER_ARRAY_FACTORY);
    arrayList.add(TypeAdapters.CHARACTER_FACTORY);
    arrayList.add(TypeAdapters.STRING_BUILDER_FACTORY);
    arrayList.add(TypeAdapters.STRING_BUFFER_FACTORY);
    arrayList.add(TypeAdapters.newFactory(BigDecimal.class, TypeAdapters.BIG_DECIMAL));
    arrayList.add(TypeAdapters.newFactory(BigInteger.class, TypeAdapters.BIG_INTEGER));
    arrayList.add(TypeAdapters.newFactory(LazilyParsedNumber.class, TypeAdapters.LAZILY_PARSED_NUMBER));
    arrayList.add(TypeAdapters.URL_FACTORY);
    arrayList.add(TypeAdapters.URI_FACTORY);
    arrayList.add(TypeAdapters.UUID_FACTORY);
    arrayList.add(TypeAdapters.CURRENCY_FACTORY);
    arrayList.add(TypeAdapters.LOCALE_FACTORY);
    arrayList.add(TypeAdapters.INET_ADDRESS_FACTORY);
    arrayList.add(TypeAdapters.BIT_SET_FACTORY);
    arrayList.add(DefaultDateTypeAdapter.DEFAULT_STYLE_FACTORY);
    arrayList.add(TypeAdapters.CALENDAR_FACTORY);
    if (SqlTypesSupport.SUPPORTS_SQL_TYPES) {
      arrayList.add(SqlTypesSupport.TIME_FACTORY);
      arrayList.add(SqlTypesSupport.DATE_FACTORY);
      arrayList.add(SqlTypesSupport.TIMESTAMP_FACTORY);
    } 
    arrayList.add(ArrayTypeAdapter.FACTORY);
    arrayList.add(TypeAdapters.CLASS_FACTORY);
    arrayList.add(new CollectionTypeAdapterFactory(constructorConstructor));
    arrayList.add(new MapTypeAdapterFactory(constructorConstructor, paramBoolean2));
    JsonAdapterAnnotationTypeAdapterFactory jsonAdapterAnnotationTypeAdapterFactory = new JsonAdapterAnnotationTypeAdapterFactory(constructorConstructor);
    this.jsonAdapterFactory = jsonAdapterAnnotationTypeAdapterFactory;
    arrayList.add(jsonAdapterAnnotationTypeAdapterFactory);
    arrayList.add(TypeAdapters.ENUM_FACTORY);
    arrayList.add(new ReflectiveTypeAdapterFactory(constructorConstructor, paramFieldNamingStrategy, paramExcluder, jsonAdapterAnnotationTypeAdapterFactory, paramList));
    this.factories = Collections.unmodifiableList(arrayList);
  }
  
  private static void assertFullConsumption(Object paramObject, JsonReader paramJsonReader) {
    if (paramObject != null)
      try {
        if (paramJsonReader.peek() != JsonToken.END_DOCUMENT) {
          paramObject = new JsonSyntaxException();
          super("JSON document was not fully consumed.");
          throw paramObject;
        } 
      } catch (MalformedJsonException malformedJsonException) {
        throw new JsonSyntaxException(malformedJsonException);
      } catch (IOException iOException) {
        throw new JsonIOException(iOException);
      }  
  }
  
  private static TypeAdapter<AtomicLong> atomicLongAdapter(final TypeAdapter<Number> longAdapter) {
    return (new TypeAdapter<AtomicLong>() {
        final TypeAdapter val$longAdapter;
        
        public AtomicLong read(JsonReader param1JsonReader) throws IOException {
          return new AtomicLong(((Number)longAdapter.read(param1JsonReader)).longValue());
        }
        
        public void write(JsonWriter param1JsonWriter, AtomicLong param1AtomicLong) throws IOException {
          longAdapter.write(param1JsonWriter, Long.valueOf(param1AtomicLong.get()));
        }
      }).nullSafe();
  }
  
  private static TypeAdapter<AtomicLongArray> atomicLongArrayAdapter(final TypeAdapter<Number> longAdapter) {
    return (new TypeAdapter<AtomicLongArray>() {
        final TypeAdapter val$longAdapter;
        
        public AtomicLongArray read(JsonReader param1JsonReader) throws IOException {
          ArrayList<Long> arrayList = new ArrayList();
          param1JsonReader.beginArray();
          while (param1JsonReader.hasNext())
            arrayList.add(Long.valueOf(((Number)longAdapter.read(param1JsonReader)).longValue())); 
          param1JsonReader.endArray();
          int i = arrayList.size();
          AtomicLongArray atomicLongArray = new AtomicLongArray(i);
          for (byte b = 0; b < i; b++)
            atomicLongArray.set(b, ((Long)arrayList.get(b)).longValue()); 
          return atomicLongArray;
        }
        
        public void write(JsonWriter param1JsonWriter, AtomicLongArray param1AtomicLongArray) throws IOException {
          param1JsonWriter.beginArray();
          int i = param1AtomicLongArray.length();
          for (byte b = 0; b < i; b++)
            longAdapter.write(param1JsonWriter, Long.valueOf(param1AtomicLongArray.get(b))); 
          param1JsonWriter.endArray();
        }
      }).nullSafe();
  }
  
  static void checkValidFloatingPoint(double paramDouble) {
    if (!Double.isNaN(paramDouble) && !Double.isInfinite(paramDouble))
      return; 
    throw new IllegalArgumentException(paramDouble + " is not a valid double value as per JSON specification. To override this behavior, use GsonBuilder.serializeSpecialFloatingPointValues() method.");
  }
  
  private TypeAdapter<Number> doubleAdapter(boolean paramBoolean) {
    return paramBoolean ? TypeAdapters.DOUBLE : new TypeAdapter<Number>() {
        final Gson this$0;
        
        public Double read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return Double.valueOf(param1JsonReader.nextDouble());
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
            return;
          } 
          double d = param1Number.doubleValue();
          Gson.checkValidFloatingPoint(d);
          param1JsonWriter.value(d);
        }
      };
  }
  
  private TypeAdapter<Number> floatAdapter(boolean paramBoolean) {
    return paramBoolean ? TypeAdapters.FLOAT : new TypeAdapter<Number>() {
        final Gson this$0;
        
        public Float read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return Float.valueOf((float)param1JsonReader.nextDouble());
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
            return;
          } 
          float f = param1Number.floatValue();
          Gson.checkValidFloatingPoint(f);
          if (!(param1Number instanceof Float))
            param1Number = Float.valueOf(f); 
          param1JsonWriter.value(param1Number);
        }
      };
  }
  
  private static TypeAdapter<Number> longAdapter(LongSerializationPolicy paramLongSerializationPolicy) {
    return (paramLongSerializationPolicy == LongSerializationPolicy.DEFAULT) ? TypeAdapters.LONG : new TypeAdapter<Number>() {
        public Number read(JsonReader param1JsonReader) throws IOException {
          if (param1JsonReader.peek() == JsonToken.NULL) {
            param1JsonReader.nextNull();
            return null;
          } 
          return Long.valueOf(param1JsonReader.nextLong());
        }
        
        public void write(JsonWriter param1JsonWriter, Number param1Number) throws IOException {
          if (param1Number == null) {
            param1JsonWriter.nullValue();
            return;
          } 
          param1JsonWriter.value(param1Number.toString());
        }
      };
  }
  
  @Deprecated
  public Excluder excluder() {
    return this.excluder;
  }
  
  public FieldNamingStrategy fieldNamingStrategy() {
    return this.fieldNamingStrategy;
  }
  
  public <T> T fromJson(JsonElement paramJsonElement, TypeToken<T> paramTypeToken) throws JsonSyntaxException {
    return (paramJsonElement == null) ? null : fromJson((JsonReader)new JsonTreeReader(paramJsonElement), paramTypeToken);
  }
  
  public <T> T fromJson(JsonElement paramJsonElement, Class<T> paramClass) throws JsonSyntaxException {
    paramJsonElement = fromJson(paramJsonElement, TypeToken.get(paramClass));
    return Primitives.wrap(paramClass).cast(paramJsonElement);
  }
  
  public <T> T fromJson(JsonElement paramJsonElement, Type paramType) throws JsonSyntaxException {
    return fromJson(paramJsonElement, TypeToken.get(paramType));
  }
  
  public <T> T fromJson(JsonReader paramJsonReader, TypeToken<T> paramTypeToken) throws JsonIOException, JsonSyntaxException {
    Strictness strictness1 = paramJsonReader.getStrictness();
    Strictness strictness2 = this.strictness;
    if (strictness2 != null) {
      paramJsonReader.setStrictness(strictness2);
    } else if (paramJsonReader.getStrictness() == Strictness.LEGACY_STRICT) {
      paramJsonReader.setStrictness(Strictness.LENIENT);
    } 
    try {
      paramJsonReader.peek();
      bool = false;
      try {
        paramTypeToken = getAdapter((TypeToken)paramTypeToken).read(paramJsonReader);
        paramJsonReader.setStrictness(strictness1);
        return (T)paramTypeToken;
      } catch (EOFException eOFException) {}
    } catch (EOFException eOFException) {
      bool = true;
    } catch (IllegalStateException illegalStateException) {
      JsonSyntaxException jsonSyntaxException1 = new JsonSyntaxException();
      this(illegalStateException);
      throw jsonSyntaxException1;
    } catch (IOException iOException) {
      JsonSyntaxException jsonSyntaxException1 = new JsonSyntaxException();
      this(iOException);
      throw jsonSyntaxException1;
    } catch (AssertionError assertionError1) {
      AssertionError assertionError2 = new AssertionError();
      StringBuilder stringBuilder = new StringBuilder();
      this("AssertionError (GSON 2.11.0): ");
      this(stringBuilder.append(assertionError1.getMessage()).toString(), assertionError1);
      throw assertionError2;
    } finally {}
    if (bool) {
      paramJsonReader.setStrictness(strictness1);
      return null;
    } 
    JsonSyntaxException jsonSyntaxException = new JsonSyntaxException();
    this((Throwable)paramTypeToken);
    boolean bool;
    throw jsonSyntaxException;
  }
  
  public <T> T fromJson(JsonReader paramJsonReader, Type paramType) throws JsonIOException, JsonSyntaxException {
    return fromJson(paramJsonReader, TypeToken.get(paramType));
  }
  
  public <T> T fromJson(Reader paramReader, TypeToken<T> paramTypeToken) throws JsonIOException, JsonSyntaxException {
    JsonReader jsonReader = newJsonReader(paramReader);
    paramTypeToken = fromJson(jsonReader, (TypeToken)paramTypeToken);
    assertFullConsumption(paramTypeToken, jsonReader);
    return (T)paramTypeToken;
  }
  
  public <T> T fromJson(Reader paramReader, Class<T> paramClass) throws JsonSyntaxException, JsonIOException {
    paramReader = fromJson(paramReader, TypeToken.get(paramClass));
    return Primitives.wrap(paramClass).cast(paramReader);
  }
  
  public <T> T fromJson(Reader paramReader, Type paramType) throws JsonIOException, JsonSyntaxException {
    return fromJson(paramReader, TypeToken.get(paramType));
  }
  
  public <T> T fromJson(String paramString, TypeToken<T> paramTypeToken) throws JsonSyntaxException {
    return (paramString == null) ? null : fromJson(new StringReader(paramString), paramTypeToken);
  }
  
  public <T> T fromJson(String paramString, Class<T> paramClass) throws JsonSyntaxException {
    paramString = fromJson(paramString, TypeToken.get(paramClass));
    return Primitives.wrap(paramClass).cast(paramString);
  }
  
  public <T> T fromJson(String paramString, Type paramType) throws JsonSyntaxException {
    return fromJson(paramString, TypeToken.get(paramType));
  }
  
  public <T> TypeAdapter<T> getAdapter(TypeToken<T> paramTypeToken) {
    boolean bool;
    Objects.requireNonNull(paramTypeToken, "type must not be null");
    TypeAdapter<T> typeAdapter = (TypeAdapter)this.typeTokenCache.get(paramTypeToken);
    if (typeAdapter != null)
      return typeAdapter; 
    Map<Object, Object> map = (Map)this.threadLocalAdapterResults.get();
    if (map == null) {
      map = new HashMap<>();
      this.threadLocalAdapterResults.set(map);
      bool = true;
    } else {
      typeAdapter = (TypeAdapter<T>)map.get(paramTypeToken);
      if (typeAdapter != null)
        return typeAdapter; 
      bool = false;
    } 
    try {
      FutureTypeAdapter<T> futureTypeAdapter = new FutureTypeAdapter();
      this();
      map.put(paramTypeToken, futureTypeAdapter);
      Iterator<TypeAdapterFactory> iterator = this.factories.iterator();
      typeAdapter = null;
      while (iterator.hasNext()) {
        TypeAdapter<T> typeAdapter1 = ((TypeAdapterFactory)iterator.next()).create(this, paramTypeToken);
        typeAdapter = typeAdapter1;
        if (typeAdapter1 != null) {
          futureTypeAdapter.setDelegate(typeAdapter1);
          map.put(paramTypeToken, typeAdapter1);
          typeAdapter = typeAdapter1;
          break;
        } 
      } 
      if (bool)
        this.threadLocalAdapterResults.remove(); 
      if (typeAdapter != null)
        return typeAdapter; 
      throw new IllegalArgumentException("GSON (2.11.0) cannot handle " + paramTypeToken);
    } finally {
      if (bool)
        this.threadLocalAdapterResults.remove(); 
    } 
  }
  
  public <T> TypeAdapter<T> getAdapter(Class<T> paramClass) {
    return getAdapter(TypeToken.get(paramClass));
  }
  
  public <T> TypeAdapter<T> getDelegateAdapter(TypeAdapterFactory paramTypeAdapterFactory, TypeToken<T> paramTypeToken) {
    JsonAdapterAnnotationTypeAdapterFactory jsonAdapterAnnotationTypeAdapterFactory;
    Objects.requireNonNull(paramTypeAdapterFactory, "skipPast must not be null");
    Objects.requireNonNull(paramTypeToken, "type must not be null");
    TypeAdapterFactory typeAdapterFactory = paramTypeAdapterFactory;
    if (this.jsonAdapterFactory.isClassJsonAdapterFactory(paramTypeToken, paramTypeAdapterFactory))
      jsonAdapterAnnotationTypeAdapterFactory = this.jsonAdapterFactory; 
    Iterator<TypeAdapterFactory> iterator = this.factories.iterator();
    boolean bool = false;
    while (iterator.hasNext()) {
      TypeAdapterFactory typeAdapterFactory1 = iterator.next();
      if (!bool) {
        if (typeAdapterFactory1 == jsonAdapterAnnotationTypeAdapterFactory)
          bool = true; 
        continue;
      } 
      TypeAdapter<T> typeAdapter = typeAdapterFactory1.create(this, paramTypeToken);
      if (typeAdapter != null)
        return typeAdapter; 
    } 
    if (!bool)
      return getAdapter(paramTypeToken); 
    throw new IllegalArgumentException("GSON cannot serialize or deserialize " + paramTypeToken);
  }
  
  public boolean htmlSafe() {
    return this.htmlSafe;
  }
  
  public GsonBuilder newBuilder() {
    return new GsonBuilder(this);
  }
  
  public JsonReader newJsonReader(Reader paramReader) {
    JsonReader jsonReader = new JsonReader(paramReader);
    Strictness strictness2 = this.strictness;
    Strictness strictness1 = strictness2;
    if (strictness2 == null)
      strictness1 = Strictness.LEGACY_STRICT; 
    jsonReader.setStrictness(strictness1);
    return jsonReader;
  }
  
  public JsonWriter newJsonWriter(Writer paramWriter) throws IOException {
    if (this.generateNonExecutableJson)
      paramWriter.write(")]}'\n"); 
    JsonWriter jsonWriter = new JsonWriter(paramWriter);
    jsonWriter.setFormattingStyle(this.formattingStyle);
    jsonWriter.setHtmlSafe(this.htmlSafe);
    Strictness strictness2 = this.strictness;
    Strictness strictness1 = strictness2;
    if (strictness2 == null)
      strictness1 = Strictness.LEGACY_STRICT; 
    jsonWriter.setStrictness(strictness1);
    jsonWriter.setSerializeNulls(this.serializeNulls);
    return jsonWriter;
  }
  
  public boolean serializeNulls() {
    return this.serializeNulls;
  }
  
  public String toJson(JsonElement paramJsonElement) {
    StringWriter stringWriter = new StringWriter();
    toJson(paramJsonElement, stringWriter);
    return stringWriter.toString();
  }
  
  public String toJson(Object paramObject) {
    return (paramObject == null) ? toJson(JsonNull.INSTANCE) : toJson(paramObject, paramObject.getClass());
  }
  
  public String toJson(Object paramObject, Type paramType) {
    StringWriter stringWriter = new StringWriter();
    toJson(paramObject, paramType, stringWriter);
    return stringWriter.toString();
  }
  
  public void toJson(JsonElement paramJsonElement, JsonWriter paramJsonWriter) throws JsonIOException {
    Strictness strictness1 = paramJsonWriter.getStrictness();
    boolean bool2 = paramJsonWriter.isHtmlSafe();
    boolean bool1 = paramJsonWriter.getSerializeNulls();
    paramJsonWriter.setHtmlSafe(this.htmlSafe);
    paramJsonWriter.setSerializeNulls(this.serializeNulls);
    Strictness strictness2 = this.strictness;
    if (strictness2 != null) {
      paramJsonWriter.setStrictness(strictness2);
    } else if (paramJsonWriter.getStrictness() == Strictness.LEGACY_STRICT) {
      paramJsonWriter.setStrictness(Strictness.LENIENT);
    } 
    try {
      Streams.write(paramJsonElement, paramJsonWriter);
      paramJsonWriter.setStrictness(strictness1);
      paramJsonWriter.setHtmlSafe(bool2);
      paramJsonWriter.setSerializeNulls(bool1);
      return;
    } catch (IOException iOException) {
      JsonIOException jsonIOException = new JsonIOException();
      this(iOException);
      throw jsonIOException;
    } catch (AssertionError assertionError1) {
      AssertionError assertionError2 = new AssertionError();
      StringBuilder stringBuilder = new StringBuilder();
      this("AssertionError (GSON 2.11.0): ");
      this(stringBuilder.append(assertionError1.getMessage()).toString(), assertionError1);
      throw assertionError2;
    } finally {}
    paramJsonWriter.setStrictness(strictness1);
    paramJsonWriter.setHtmlSafe(bool2);
    paramJsonWriter.setSerializeNulls(bool1);
    throw paramJsonElement;
  }
  
  public void toJson(JsonElement paramJsonElement, Appendable paramAppendable) throws JsonIOException {
    try {
      toJson(paramJsonElement, newJsonWriter(Streams.writerForAppendable(paramAppendable)));
      return;
    } catch (IOException iOException) {
      throw new JsonIOException(iOException);
    } 
  }
  
  public void toJson(Object paramObject, Appendable paramAppendable) throws JsonIOException {
    if (paramObject != null) {
      toJson(paramObject, paramObject.getClass(), paramAppendable);
    } else {
      toJson(JsonNull.INSTANCE, paramAppendable);
    } 
  }
  
  public void toJson(Object paramObject, Type paramType, JsonWriter paramJsonWriter) throws JsonIOException {
    TypeAdapter<?> typeAdapter = getAdapter(TypeToken.get(paramType));
    Strictness strictness1 = paramJsonWriter.getStrictness();
    Strictness strictness2 = this.strictness;
    if (strictness2 != null) {
      paramJsonWriter.setStrictness(strictness2);
    } else if (paramJsonWriter.getStrictness() == Strictness.LEGACY_STRICT) {
      paramJsonWriter.setStrictness(Strictness.LENIENT);
    } 
    boolean bool1 = paramJsonWriter.isHtmlSafe();
    boolean bool2 = paramJsonWriter.getSerializeNulls();
    paramJsonWriter.setHtmlSafe(this.htmlSafe);
    paramJsonWriter.setSerializeNulls(this.serializeNulls);
    try {
      typeAdapter.write(paramJsonWriter, paramObject);
      paramJsonWriter.setStrictness(strictness1);
      paramJsonWriter.setHtmlSafe(bool1);
      paramJsonWriter.setSerializeNulls(bool2);
      return;
    } catch (IOException iOException) {
      paramObject = new JsonIOException();
      super(iOException);
      throw paramObject;
    } catch (AssertionError assertionError1) {
      AssertionError assertionError2 = new AssertionError();
      StringBuilder stringBuilder = new StringBuilder();
      this("AssertionError (GSON 2.11.0): ");
      this(stringBuilder.append(assertionError1.getMessage()).toString(), assertionError1);
      throw assertionError2;
    } finally {}
    paramJsonWriter.setStrictness(strictness1);
    paramJsonWriter.setHtmlSafe(bool1);
    paramJsonWriter.setSerializeNulls(bool2);
    throw paramObject;
  }
  
  public void toJson(Object paramObject, Type paramType, Appendable paramAppendable) throws JsonIOException {
    try {
      toJson(paramObject, paramType, newJsonWriter(Streams.writerForAppendable(paramAppendable)));
      return;
    } catch (IOException iOException) {
      throw new JsonIOException(iOException);
    } 
  }
  
  public JsonElement toJsonTree(Object paramObject) {
    return (paramObject == null) ? JsonNull.INSTANCE : toJsonTree(paramObject, paramObject.getClass());
  }
  
  public JsonElement toJsonTree(Object paramObject, Type paramType) {
    JsonTreeWriter jsonTreeWriter = new JsonTreeWriter();
    toJson(paramObject, paramType, (JsonWriter)jsonTreeWriter);
    return jsonTreeWriter.get();
  }
  
  public String toString() {
    return "{serializeNulls:" + this.serializeNulls + ",factories:" + this.factories + ",instanceCreators:" + this.constructorConstructor + "}";
  }
  
  static class FutureTypeAdapter<T> extends SerializationDelegatingTypeAdapter<T> {
    private TypeAdapter<T> delegate = null;
    
    private TypeAdapter<T> delegate() {
      TypeAdapter<T> typeAdapter = this.delegate;
      if (typeAdapter != null)
        return typeAdapter; 
      throw new IllegalStateException("Adapter for type with cyclic dependency has been used before dependency has been resolved");
    }
    
    public TypeAdapter<T> getSerializationDelegate() {
      return delegate();
    }
    
    public T read(JsonReader param1JsonReader) throws IOException {
      return delegate().read(param1JsonReader);
    }
    
    public void setDelegate(TypeAdapter<T> param1TypeAdapter) {
      if (this.delegate == null) {
        this.delegate = param1TypeAdapter;
        return;
      } 
      throw new AssertionError("Delegate is already set");
    }
    
    public void write(JsonWriter param1JsonWriter, T param1T) throws IOException {
      delegate().write(param1JsonWriter, param1T);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\Gson.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */