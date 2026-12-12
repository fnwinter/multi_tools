package com.google.gson.internal.bind;

import com.google.gson.Gson;
import com.google.gson.JsonDeserializer;
import com.google.gson.JsonSerializer;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.annotations.JsonAdapter;
import com.google.gson.internal.ConstructorConstructor;
import com.google.gson.reflect.TypeToken;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

public final class JsonAdapterAnnotationTypeAdapterFactory implements TypeAdapterFactory {
  private static final TypeAdapterFactory TREE_TYPE_CLASS_DUMMY_FACTORY = new DummyTypeAdapterFactory();
  
  private static final TypeAdapterFactory TREE_TYPE_FIELD_DUMMY_FACTORY = new DummyTypeAdapterFactory();
  
  private final ConcurrentMap<Class<?>, TypeAdapterFactory> adapterFactoryMap;
  
  private final ConstructorConstructor constructorConstructor;
  
  public JsonAdapterAnnotationTypeAdapterFactory(ConstructorConstructor paramConstructorConstructor) {
    this.constructorConstructor = paramConstructorConstructor;
    this.adapterFactoryMap = new ConcurrentHashMap<>();
  }
  
  private static Object createAdapter(ConstructorConstructor paramConstructorConstructor, Class<?> paramClass) {
    return paramConstructorConstructor.get(TypeToken.get(paramClass)).construct();
  }
  
  private static JsonAdapter getAnnotation(Class<?> paramClass) {
    return paramClass.<JsonAdapter>getAnnotation(JsonAdapter.class);
  }
  
  private TypeAdapterFactory putFactoryAndGetCurrent(Class<?> paramClass, TypeAdapterFactory paramTypeAdapterFactory) {
    TypeAdapterFactory typeAdapterFactory = this.adapterFactoryMap.putIfAbsent(paramClass, paramTypeAdapterFactory);
    if (typeAdapterFactory != null)
      paramTypeAdapterFactory = typeAdapterFactory; 
    return paramTypeAdapterFactory;
  }
  
  public <T> TypeAdapter<T> create(Gson paramGson, TypeToken<T> paramTypeToken) {
    JsonAdapter jsonAdapter = getAnnotation(paramTypeToken.getRawType());
    return (TypeAdapter)((jsonAdapter == null) ? null : getTypeAdapter(this.constructorConstructor, paramGson, paramTypeToken, jsonAdapter, true));
  }
  
  TypeAdapter<?> getTypeAdapter(ConstructorConstructor paramConstructorConstructor, Gson paramGson, TypeToken<?> paramTypeToken, JsonAdapter paramJsonAdapter, boolean paramBoolean) {
    TypeAdapter<?> typeAdapter1;
    Object object = createAdapter(paramConstructorConstructor, paramJsonAdapter.value());
    boolean bool = paramJsonAdapter.nullSafe();
    if (object instanceof TypeAdapter) {
      typeAdapter1 = (TypeAdapter)object;
      paramBoolean = bool;
    } else if (object instanceof TypeAdapterFactory) {
      TypeAdapterFactory typeAdapterFactory2 = (TypeAdapterFactory)object;
      TypeAdapterFactory typeAdapterFactory1 = typeAdapterFactory2;
      if (paramBoolean)
        typeAdapterFactory1 = putFactoryAndGetCurrent(paramTypeToken.getRawType(), typeAdapterFactory2); 
      typeAdapter1 = typeAdapterFactory1.create(paramGson, paramTypeToken);
      paramBoolean = bool;
    } else {
      boolean bool1 = object instanceof JsonSerializer;
      if (bool1 || object instanceof JsonDeserializer) {
        if (bool1) {
          JsonSerializer jsonSerializer = (JsonSerializer)object;
        } else {
          paramConstructorConstructor = null;
        } 
        if (object instanceof JsonDeserializer) {
          JsonDeserializer jsonDeserializer = (JsonDeserializer)object;
        } else {
          paramJsonAdapter = null;
        } 
        if (paramBoolean) {
          object = TREE_TYPE_CLASS_DUMMY_FACTORY;
        } else {
          object = TREE_TYPE_FIELD_DUMMY_FACTORY;
        } 
        typeAdapter1 = new TreeTypeAdapter((JsonSerializer<?>)paramConstructorConstructor, (JsonDeserializer<?>)paramJsonAdapter, paramGson, paramTypeToken, (TypeAdapterFactory)object, bool);
        paramBoolean = false;
      } else {
        throw new IllegalArgumentException("Invalid attempt to bind an instance of " + object.getClass().getName() + " as a @JsonAdapter for " + paramTypeToken.toString() + ". @JsonAdapter value must be a TypeAdapter, TypeAdapterFactory, JsonSerializer or JsonDeserializer.");
      } 
    } 
    TypeAdapter<?> typeAdapter2 = typeAdapter1;
    if (typeAdapter1 != null) {
      typeAdapter2 = typeAdapter1;
      if (paramBoolean)
        typeAdapter2 = typeAdapter1.nullSafe(); 
    } 
    return typeAdapter2;
  }
  
  public boolean isClassJsonAdapterFactory(TypeToken<?> paramTypeToken, TypeAdapterFactory paramTypeAdapterFactory) {
    Objects.requireNonNull(paramTypeToken);
    Objects.requireNonNull(paramTypeAdapterFactory);
    TypeAdapterFactory typeAdapterFactory = TREE_TYPE_CLASS_DUMMY_FACTORY;
    boolean bool1 = true;
    boolean bool2 = true;
    if (paramTypeAdapterFactory == typeAdapterFactory)
      return true; 
    Class<?> clazz1 = paramTypeToken.getRawType();
    typeAdapterFactory = this.adapterFactoryMap.get(clazz1);
    if (typeAdapterFactory != null) {
      if (typeAdapterFactory == paramTypeAdapterFactory) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    JsonAdapter jsonAdapter = getAnnotation(clazz1);
    if (jsonAdapter == null)
      return false; 
    Class<?> clazz2 = jsonAdapter.value();
    if (!TypeAdapterFactory.class.isAssignableFrom(clazz2))
      return false; 
    if (putFactoryAndGetCurrent(clazz1, (TypeAdapterFactory)createAdapter(this.constructorConstructor, clazz2)) != paramTypeAdapterFactory)
      bool1 = false; 
    return bool1;
  }
  
  private static class DummyTypeAdapterFactory implements TypeAdapterFactory {
    private DummyTypeAdapterFactory() {}
    
    public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
      throw new AssertionError("Factory should not be used");
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\JsonAdapterAnnotationTypeAdapterFactory.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */