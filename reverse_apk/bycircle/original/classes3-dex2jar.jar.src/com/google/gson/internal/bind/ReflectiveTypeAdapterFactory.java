package com.google.gson.internal.bind;

import com.google.gson.FieldNamingStrategy;
import com.google.gson.Gson;
import com.google.gson.JsonIOException;
import com.google.gson.JsonParseException;
import com.google.gson.JsonSyntaxException;
import com.google.gson.ReflectionAccessFilter;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.annotations.JsonAdapter;
import com.google.gson.annotations.SerializedName;
import com.google.gson.internal.;
import com.google.gson.internal.ConstructorConstructor;
import com.google.gson.internal.Excluder;
import com.google.gson.internal.ObjectConstructor;
import com.google.gson.internal.Primitives;
import com.google.gson.internal.ReflectionAccessFilterHelper;
import com.google.gson.internal.TroubleshootingGuide;
import com.google.gson.internal.reflect.ReflectionHelper;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public final class ReflectiveTypeAdapterFactory implements TypeAdapterFactory {
  private final ConstructorConstructor constructorConstructor;
  
  private final Excluder excluder;
  
  private final FieldNamingStrategy fieldNamingPolicy;
  
  private final JsonAdapterAnnotationTypeAdapterFactory jsonAdapterFactory;
  
  private final List<ReflectionAccessFilter> reflectionFilters;
  
  public ReflectiveTypeAdapterFactory(ConstructorConstructor paramConstructorConstructor, FieldNamingStrategy paramFieldNamingStrategy, Excluder paramExcluder, JsonAdapterAnnotationTypeAdapterFactory paramJsonAdapterAnnotationTypeAdapterFactory, List<ReflectionAccessFilter> paramList) {
    this.constructorConstructor = paramConstructorConstructor;
    this.fieldNamingPolicy = paramFieldNamingStrategy;
    this.excluder = paramExcluder;
    this.jsonAdapterFactory = paramJsonAdapterAnnotationTypeAdapterFactory;
    this.reflectionFilters = paramList;
  }
  
  private static <M extends AccessibleObject & Member> void checkAccessible(Object paramObject, M paramM) {
    if (Modifier.isStatic(((Member)paramM).getModifiers()))
      paramObject = null; 
    if (ReflectionAccessFilterHelper.canAccess((AccessibleObject)paramM, paramObject))
      return; 
    paramObject = ReflectionHelper.getAccessibleObjectDescription((AccessibleObject)paramM, true);
    throw new JsonIOException(paramObject + " is not accessible and ReflectionAccessFilter does not permit making it accessible. Register a TypeAdapter for the declaring type, adjust the access filter or increase the visibility of the element and its declaring type.");
  }
  
  private BoundField createBoundField(Gson paramGson, Field paramField, final Method accessor, String paramString, TypeToken<?> paramTypeToken, boolean paramBoolean1, final boolean blockInaccessible) {
    final TypeAdapter<?> writeTypeAdapter;
    final TypeAdapter<?> typeAdapter;
    JsonAdapter jsonAdapter2;
    final boolean isPrimitive = Primitives.isPrimitive(paramTypeToken.getRawType());
    int i = paramField.getModifiers();
    final boolean isStaticFinalField = Modifier.isStatic(i);
    boolean bool = true;
    if (bool1 && Modifier.isFinal(i)) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    JsonAdapter jsonAdapter1 = paramField.<JsonAdapter>getAnnotation(JsonAdapter.class);
    if (jsonAdapter1 != null) {
      jsonAdapter2 = (JsonAdapter)this.jsonAdapterFactory.getTypeAdapter(this.constructorConstructor, paramGson, paramTypeToken, jsonAdapter1, false);
    } else {
      jsonAdapter2 = null;
    } 
    if (jsonAdapter2 == null)
      bool = false; 
    jsonAdapter1 = jsonAdapter2;
    if (jsonAdapter2 == null)
      typeAdapter2 = paramGson.getAdapter(paramTypeToken); 
    if (paramBoolean1) {
      if (bool) {
        typeAdapter1 = typeAdapter2;
      } else {
        typeAdapter1 = new TypeAdapterRuntimeTypeWrapper((Gson)typeAdapter1, typeAdapter2, paramTypeToken.getType());
      } 
    } else {
      typeAdapter1 = typeAdapter2;
    } 
    return new BoundField(paramString, paramField) {
        final ReflectiveTypeAdapterFactory this$0;
        
        final Method val$accessor;
        
        final boolean val$blockInaccessible;
        
        final boolean val$isPrimitive;
        
        final boolean val$isStaticFinalField;
        
        final TypeAdapter val$typeAdapter;
        
        final TypeAdapter val$writeTypeAdapter;
        
        void readIntoArray(JsonReader param1JsonReader, int param1Int, Object[] param1ArrayOfObject) throws IOException, JsonParseException {
          Object object = typeAdapter.read(param1JsonReader);
          if (object != null || !isPrimitive) {
            param1ArrayOfObject[param1Int] = object;
            return;
          } 
          throw new JsonParseException("null is not allowed as value for record component '" + this.fieldName + "' of primitive type; at path " + param1JsonReader.getPath());
        }
        
        void readIntoField(JsonReader param1JsonReader, Object param1Object) throws IOException, IllegalAccessException {
          Object object = typeAdapter.read(param1JsonReader);
          if (object != null || !isPrimitive) {
            if (blockInaccessible) {
              ReflectiveTypeAdapterFactory.checkAccessible(param1Object, (M)this.field);
            } else if (isStaticFinalField) {
              object = ReflectionHelper.getAccessibleObjectDescription(this.field, false);
              throw new JsonIOException("Cannot set value of 'static final' " + object);
            } 
            this.field.set(param1Object, object);
          } 
        }
        
        void write(JsonWriter param1JsonWriter, Object param1Object) throws IOException, IllegalAccessException {
          String str;
          if (blockInaccessible) {
            Method method = accessor;
            if (method == null) {
              ReflectiveTypeAdapterFactory.checkAccessible(param1Object, (M)this.field);
            } else {
              ReflectiveTypeAdapterFactory.checkAccessible(param1Object, (M)method);
            } 
          } 
          Object object = accessor;
          if (object != null) {
            try {
              Object object1 = object.invoke(param1Object, new Object[0]);
            } catch (InvocationTargetException invocationTargetException) {
              str = ReflectionHelper.getAccessibleObjectDescription(accessor, false);
              throw new JsonIOException("Accessor " + str + " threw exception", invocationTargetException.getCause());
            } 
          } else {
            object = this.field.get(invocationTargetException);
          } 
          if (object == invocationTargetException)
            return; 
          str.name(this.serializedName);
          writeTypeAdapter.write((JsonWriter)str, object);
        }
      };
  }
  
  private static IllegalArgumentException createDuplicateFieldException(Class<?> paramClass, String paramString, Field paramField1, Field paramField2) {
    throw new IllegalArgumentException("Class " + paramClass.getName() + " declares multiple JSON fields named '" + paramString + "'; conflict is caused by fields " + ReflectionHelper.fieldToString(paramField1) + " and " + ReflectionHelper.fieldToString(paramField2) + "\nSee " + TroubleshootingGuide.createUrl("duplicate-fields"));
  }
  
  private FieldsData getBoundFields(Gson paramGson, TypeToken<?> paramTypeToken, Class<?> paramClass, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramClass.isInterface())
      return FieldsData.EMPTY; 
    LinkedHashMap<Object, Object> linkedHashMap2 = new LinkedHashMap<>();
    LinkedHashMap<Object, Object> linkedHashMap1 = new LinkedHashMap<>();
    Class<?> clazz = paramClass;
    TypeToken<?> typeToken = paramTypeToken;
    boolean bool;
    for (bool = paramBoolean1; clazz != Object.class; bool = paramBoolean1) {
      Field[] arrayOfField = clazz.getDeclaredFields();
      boolean bool1 = false;
      paramBoolean1 = bool;
      if (clazz != paramClass) {
        paramBoolean1 = bool;
        if (arrayOfField.length > 0) {
          ReflectionAccessFilter.FilterResult filterResult = ReflectionAccessFilterHelper.getFilterResult(this.reflectionFilters, clazz);
          if (filterResult != ReflectionAccessFilter.FilterResult.BLOCK_ALL) {
            if (filterResult == ReflectionAccessFilter.FilterResult.BLOCK_INACCESSIBLE) {
              paramBoolean1 = true;
            } else {
              paramBoolean1 = false;
            } 
          } else {
            throw new JsonIOException("ReflectionAccessFilter does not permit using reflection for " + clazz + " (supertype of " + paramClass + "). Register a TypeAdapter for this type or adjust the access filter.");
          } 
        } 
      } 
      int i = arrayOfField.length;
      for (byte b = 0; b < i; b++) {
        Field field = arrayOfField[b];
        bool = includeField(field, true);
        boolean bool2 = includeField(field, bool1);
        if (bool || bool2) {
          String str1;
          Method method;
          paramTypeToken = null;
          if (paramBoolean2)
            if (Modifier.isStatic(field.getModifiers())) {
              paramTypeToken = null;
              bool2 = bool1;
            } else {
              Method method1 = ReflectionHelper.getAccessor(clazz, field);
              if (!paramBoolean1)
                ReflectionHelper.makeAccessible(method1); 
              method = method1;
              if (method1.getAnnotation(SerializedName.class) != null)
                if (field.getAnnotation(SerializedName.class) != null) {
                  method = method1;
                } else {
                  str1 = ReflectionHelper.getAccessibleObjectDescription(method1, bool1);
                  throw new JsonIOException("@SerializedName on " + str1 + " is not supported");
                }  
            }  
          if (!paramBoolean1 && method == null)
            ReflectionHelper.makeAccessible(field); 
          Type type = .Gson.Types.resolve(typeToken.getType(), clazz, field.getGenericType());
          List<String> list = getFieldNames(field);
          String str2 = list.get(bool1);
          BoundField boundField = createBoundField((Gson)str1, field, method, str2, TypeToken.get(type), bool, paramBoolean1);
          if (bool2)
            for (String str : list) {
              BoundField boundField1 = (BoundField)linkedHashMap2.put(str, boundField);
              if (boundField1 == null)
                continue; 
              throw createDuplicateFieldException(paramClass, str, boundField1.field, field);
            }  
          if (bool) {
            boundField = (BoundField)linkedHashMap1.put(str2, boundField);
            if (boundField != null)
              throw createDuplicateFieldException(paramClass, str2, boundField.field, field); 
          } 
        } 
      } 
      typeToken = TypeToken.get(.Gson.Types.resolve(typeToken.getType(), clazz, clazz.getGenericSuperclass()));
      clazz = typeToken.getRawType();
    } 
    return new FieldsData((Map)linkedHashMap2, new ArrayList<>(linkedHashMap1.values()));
  }
  
  private List<String> getFieldNames(Field paramField) {
    SerializedName serializedName = paramField.<SerializedName>getAnnotation(SerializedName.class);
    if (serializedName == null)
      return Collections.singletonList(this.fieldNamingPolicy.translateName(paramField)); 
    String str = serializedName.value();
    String[] arrayOfString = serializedName.alternate();
    if (arrayOfString.length == 0)
      return Collections.singletonList(str); 
    ArrayList<String> arrayList = new ArrayList(arrayOfString.length + 1);
    arrayList.add(str);
    Collections.addAll(arrayList, arrayOfString);
    return arrayList;
  }
  
  private boolean includeField(Field paramField, boolean paramBoolean) {
    return this.excluder.excludeField(paramField, paramBoolean) ^ true;
  }
  
  public <T> TypeAdapter<T> create(Gson paramGson, TypeToken<T> paramTypeToken) {
    Class<?> clazz = paramTypeToken.getRawType();
    if (!Object.class.isAssignableFrom(clazz))
      return null; 
    if (ReflectionHelper.isAnonymousOrNonStaticLocal(clazz))
      return new TypeAdapter<T>() {
          final ReflectiveTypeAdapterFactory this$0;
          
          public T read(JsonReader param1JsonReader) throws IOException {
            param1JsonReader.skipValue();
            return null;
          }
          
          public String toString() {
            return "AnonymousOrNonStaticLocalClassAdapter";
          }
          
          public void write(JsonWriter param1JsonWriter, T param1T) throws IOException {
            param1JsonWriter.nullValue();
          }
        }; 
    ReflectionAccessFilter.FilterResult filterResult = ReflectionAccessFilterHelper.getFilterResult(this.reflectionFilters, clazz);
    if (filterResult != ReflectionAccessFilter.FilterResult.BLOCK_ALL) {
      boolean bool;
      if (filterResult == ReflectionAccessFilter.FilterResult.BLOCK_INACCESSIBLE) {
        bool = true;
      } else {
        bool = false;
      } 
      return (TypeAdapter<T>)(ReflectionHelper.isRecord(clazz) ? new RecordAdapter<>((Class)clazz, getBoundFields(paramGson, paramTypeToken, clazz, bool, true), bool) : new FieldReflectionAdapter<>(this.constructorConstructor.get(paramTypeToken), getBoundFields(paramGson, paramTypeToken, clazz, bool, false)));
    } 
    throw new JsonIOException("ReflectionAccessFilter does not permit using reflection for " + clazz + ". Register a TypeAdapter for this type or adjust the access filter.");
  }
  
  public static abstract class Adapter<T, A> extends TypeAdapter<T> {
    private final ReflectiveTypeAdapterFactory.FieldsData fieldsData;
    
    Adapter(ReflectiveTypeAdapterFactory.FieldsData param1FieldsData) {
      this.fieldsData = param1FieldsData;
    }
    
    abstract A createAccumulator();
    
    abstract T finalize(A param1A);
    
    public T read(JsonReader param1JsonReader) throws IOException {
      if (param1JsonReader.peek() == JsonToken.NULL) {
        param1JsonReader.nextNull();
        return null;
      } 
      A a = createAccumulator();
      Map<String, ReflectiveTypeAdapterFactory.BoundField> map = this.fieldsData.deserializedFields;
      try {
        param1JsonReader.beginObject();
        while (param1JsonReader.hasNext()) {
          ReflectiveTypeAdapterFactory.BoundField boundField = map.get(param1JsonReader.nextName());
          if (boundField == null) {
            param1JsonReader.skipValue();
            continue;
          } 
          readField(a, param1JsonReader, boundField);
        } 
        param1JsonReader.endObject();
        return finalize(a);
      } catch (IllegalStateException illegalStateException) {
        throw new JsonSyntaxException(illegalStateException);
      } catch (IllegalAccessException illegalAccessException) {
        throw ReflectionHelper.createExceptionForUnexpectedIllegalAccess(illegalAccessException);
      } 
    }
    
    abstract void readField(A param1A, JsonReader param1JsonReader, ReflectiveTypeAdapterFactory.BoundField param1BoundField) throws IllegalAccessException, IOException;
    
    public void write(JsonWriter param1JsonWriter, T param1T) throws IOException {
      if (param1T == null) {
        param1JsonWriter.nullValue();
        return;
      } 
      param1JsonWriter.beginObject();
      try {
        Iterator<ReflectiveTypeAdapterFactory.BoundField> iterator = this.fieldsData.serializedFields.iterator();
        while (iterator.hasNext())
          ((ReflectiveTypeAdapterFactory.BoundField)iterator.next()).write(param1JsonWriter, param1T); 
        param1JsonWriter.endObject();
        return;
      } catch (IllegalAccessException illegalAccessException) {
        throw ReflectionHelper.createExceptionForUnexpectedIllegalAccess(illegalAccessException);
      } 
    }
  }
  
  static abstract class BoundField {
    final Field field;
    
    final String fieldName;
    
    final String serializedName;
    
    protected BoundField(String param1String, Field param1Field) {
      this.serializedName = param1String;
      this.field = param1Field;
      this.fieldName = param1Field.getName();
    }
    
    abstract void readIntoArray(JsonReader param1JsonReader, int param1Int, Object[] param1ArrayOfObject) throws IOException, JsonParseException;
    
    abstract void readIntoField(JsonReader param1JsonReader, Object param1Object) throws IOException, IllegalAccessException;
    
    abstract void write(JsonWriter param1JsonWriter, Object param1Object) throws IOException, IllegalAccessException;
  }
  
  private static final class FieldReflectionAdapter<T> extends Adapter<T, T> {
    private final ObjectConstructor<T> constructor;
    
    FieldReflectionAdapter(ObjectConstructor<T> param1ObjectConstructor, ReflectiveTypeAdapterFactory.FieldsData param1FieldsData) {
      super(param1FieldsData);
      this.constructor = param1ObjectConstructor;
    }
    
    T createAccumulator() {
      return (T)this.constructor.construct();
    }
    
    T finalize(T param1T) {
      return param1T;
    }
    
    void readField(T param1T, JsonReader param1JsonReader, ReflectiveTypeAdapterFactory.BoundField param1BoundField) throws IllegalAccessException, IOException {
      param1BoundField.readIntoField(param1JsonReader, param1T);
    }
  }
  
  private static class FieldsData {
    public static final FieldsData EMPTY = new FieldsData(Collections.emptyMap(), Collections.emptyList());
    
    public final Map<String, ReflectiveTypeAdapterFactory.BoundField> deserializedFields;
    
    public final List<ReflectiveTypeAdapterFactory.BoundField> serializedFields;
    
    public FieldsData(Map<String, ReflectiveTypeAdapterFactory.BoundField> param1Map, List<ReflectiveTypeAdapterFactory.BoundField> param1List) {
      this.deserializedFields = param1Map;
      this.serializedFields = param1List;
    }
  }
  
  private static final class RecordAdapter<T> extends Adapter<T, Object[]> {
    static final Map<Class<?>, Object> PRIMITIVE_DEFAULTS = primitiveDefaults();
    
    private final Map<String, Integer> componentIndices = new HashMap<>();
    
    private final Constructor<T> constructor;
    
    private final Object[] constructorArgsDefaults;
    
    RecordAdapter(Class<T> param1Class, ReflectiveTypeAdapterFactory.FieldsData param1FieldsData, boolean param1Boolean) {
      super(param1FieldsData);
      Constructor<T> constructor = ReflectionHelper.getCanonicalRecordConstructor(param1Class);
      this.constructor = constructor;
      if (param1Boolean) {
        ReflectiveTypeAdapterFactory.checkAccessible(null, (M)constructor);
      } else {
        ReflectionHelper.makeAccessible(constructor);
      } 
      String[] arrayOfString = ReflectionHelper.getRecordComponentNames(param1Class);
      boolean bool = false;
      byte b;
      for (b = 0; b < arrayOfString.length; b++)
        this.componentIndices.put(arrayOfString[b], Integer.valueOf(b)); 
      Class[] arrayOfClass = this.constructor.getParameterTypes();
      this.constructorArgsDefaults = new Object[arrayOfClass.length];
      for (b = bool; b < arrayOfClass.length; b++)
        this.constructorArgsDefaults[b] = PRIMITIVE_DEFAULTS.get(arrayOfClass[b]); 
    }
    
    private static Map<Class<?>, Object> primitiveDefaults() {
      HashMap<Object, Object> hashMap = new HashMap<>();
      hashMap.put(byte.class, Byte.valueOf((byte)0));
      hashMap.put(short.class, Short.valueOf((short)0));
      hashMap.put(int.class, Integer.valueOf(0));
      hashMap.put(long.class, Long.valueOf(0L));
      hashMap.put(float.class, Float.valueOf(0.0F));
      hashMap.put(double.class, Double.valueOf(0.0D));
      hashMap.put(char.class, Character.valueOf(false));
      hashMap.put(boolean.class, Boolean.valueOf(false));
      return (Map)hashMap;
    }
    
    Object[] createAccumulator() {
      return (Object[])this.constructorArgsDefaults.clone();
    }
    
    T finalize(Object[] param1ArrayOfObject) {
      try {
        return this.constructor.newInstance(param1ArrayOfObject);
      } catch (IllegalAccessException illegalAccessException) {
        throw ReflectionHelper.createExceptionForUnexpectedIllegalAccess(illegalAccessException);
      } catch (InstantiationException instantiationException) {
        throw new RuntimeException("Failed to invoke constructor '" + ReflectionHelper.constructorToString(this.constructor) + "' with args " + Arrays.toString(illegalAccessException), instantiationException);
      } catch (IllegalArgumentException illegalArgumentException) {
        throw new RuntimeException("Failed to invoke constructor '" + ReflectionHelper.constructorToString(this.constructor) + "' with args " + Arrays.toString(illegalAccessException), illegalArgumentException);
      } catch (InvocationTargetException invocationTargetException) {
        throw new RuntimeException("Failed to invoke constructor '" + ReflectionHelper.constructorToString(this.constructor) + "' with args " + Arrays.toString(illegalAccessException), invocationTargetException.getCause());
      } 
    }
    
    void readField(Object[] param1ArrayOfObject, JsonReader param1JsonReader, ReflectiveTypeAdapterFactory.BoundField param1BoundField) throws IOException {
      Integer integer = this.componentIndices.get(param1BoundField.fieldName);
      if (integer != null) {
        param1BoundField.readIntoArray(param1JsonReader, integer.intValue(), param1ArrayOfObject);
        return;
      } 
      throw new IllegalStateException("Could not find the index in the constructor '" + ReflectionHelper.constructorToString(this.constructor) + "' for field with name '" + param1BoundField.fieldName + "', unable to determine which argument in the constructor the field corresponds to. This is unexpected behavior, as we expect the RecordComponents to have the same names as the fields in the Java class, and that the order of the RecordComponents is the same as the order of the canonical constructor parameters.");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\ReflectiveTypeAdapterFactory.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */