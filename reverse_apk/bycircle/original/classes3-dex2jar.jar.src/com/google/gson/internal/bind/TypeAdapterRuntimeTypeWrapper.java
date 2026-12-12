package com.google.gson.internal.bind;

import com.google.gson.Gson;
import com.google.gson.TypeAdapter;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.lang.reflect.Type;

final class TypeAdapterRuntimeTypeWrapper<T> extends TypeAdapter<T> {
  private final Gson context;
  
  private final TypeAdapter<T> delegate;
  
  private final Type type;
  
  TypeAdapterRuntimeTypeWrapper(Gson paramGson, TypeAdapter<T> paramTypeAdapter, Type paramType) {
    this.context = paramGson;
    this.delegate = paramTypeAdapter;
    this.type = paramType;
  }
  
  private static Type getRuntimeTypeIfMoreSpecific(Type<?> paramType, Object paramObject) {
    null = paramType;
    if (paramObject != null) {
      if (!(paramType instanceof Class)) {
        null = paramType;
        return (paramType instanceof java.lang.reflect.TypeVariable) ? paramObject.getClass() : null;
      } 
    } else {
      return null;
    } 
    return paramObject.getClass();
  }
  
  private static boolean isReflective(TypeAdapter<?> paramTypeAdapter) {
    while (paramTypeAdapter instanceof SerializationDelegatingTypeAdapter) {
      TypeAdapter<?> typeAdapter = ((SerializationDelegatingTypeAdapter)paramTypeAdapter).getSerializationDelegate();
      if (typeAdapter == paramTypeAdapter)
        break; 
      paramTypeAdapter = typeAdapter;
    } 
    return paramTypeAdapter instanceof ReflectiveTypeAdapterFactory.Adapter;
  }
  
  public T read(JsonReader paramJsonReader) throws IOException {
    return (T)this.delegate.read(paramJsonReader);
  }
  
  public void write(JsonWriter paramJsonWriter, T paramT) throws IOException {
    TypeAdapter<T> typeAdapter = this.delegate;
    Type type = getRuntimeTypeIfMoreSpecific(this.type, paramT);
    if (type != this.type) {
      typeAdapter = this.context.getAdapter(TypeToken.get(type));
      if (typeAdapter instanceof ReflectiveTypeAdapterFactory.Adapter && !isReflective(this.delegate))
        typeAdapter = this.delegate; 
    } 
    typeAdapter.write(paramJsonWriter, paramT);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\TypeAdapterRuntimeTypeWrapper.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */