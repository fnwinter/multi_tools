package com.google.gson.internal.bind;

import com.google.gson.Gson;
import com.google.gson.ToNumberPolicy;
import com.google.gson.ToNumberStrategy;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.internal.LinkedTreeMap;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public final class ObjectTypeAdapter extends TypeAdapter<Object> {
  private static final TypeAdapterFactory DOUBLE_FACTORY = newFactory((ToNumberStrategy)ToNumberPolicy.DOUBLE);
  
  private final Gson gson;
  
  private final ToNumberStrategy toNumberStrategy;
  
  private ObjectTypeAdapter(Gson paramGson, ToNumberStrategy paramToNumberStrategy) {
    this.gson = paramGson;
    this.toNumberStrategy = paramToNumberStrategy;
  }
  
  public static TypeAdapterFactory getFactory(ToNumberStrategy paramToNumberStrategy) {
    return (paramToNumberStrategy == ToNumberPolicy.DOUBLE) ? DOUBLE_FACTORY : newFactory(paramToNumberStrategy);
  }
  
  private static TypeAdapterFactory newFactory(final ToNumberStrategy toNumberStrategy) {
    return new TypeAdapterFactory() {
        final ToNumberStrategy val$toNumberStrategy;
        
        public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
          return (param1TypeToken.getRawType() == Object.class) ? new ObjectTypeAdapter(param1Gson, toNumberStrategy) : null;
        }
      };
  }
  
  private Object readTerminal(JsonReader paramJsonReader, JsonToken paramJsonToken) throws IOException {
    int i = null.$SwitchMap$com$google$gson$stream$JsonToken[paramJsonToken.ordinal()];
    if (i != 3) {
      if (i != 4) {
        if (i != 5) {
          if (i == 6) {
            paramJsonReader.nextNull();
            return null;
          } 
          throw new IllegalStateException("Unexpected token: " + paramJsonToken);
        } 
        return Boolean.valueOf(paramJsonReader.nextBoolean());
      } 
      return this.toNumberStrategy.readNumber(paramJsonReader);
    } 
    return paramJsonReader.nextString();
  }
  
  private Object tryBeginNesting(JsonReader paramJsonReader, JsonToken paramJsonToken) throws IOException {
    int i = null.$SwitchMap$com$google$gson$stream$JsonToken[paramJsonToken.ordinal()];
    if (i != 1) {
      if (i != 2)
        return null; 
      paramJsonReader.beginObject();
      return new LinkedTreeMap();
    } 
    paramJsonReader.beginArray();
    return new ArrayList();
  }
  
  public Object read(JsonReader paramJsonReader) throws IOException {
    JsonToken jsonToken = paramJsonReader.peek();
    Object object = tryBeginNesting(paramJsonReader, jsonToken);
    if (object == null)
      return readTerminal(paramJsonReader, jsonToken); 
    ArrayDeque<Object> arrayDeque = new ArrayDeque();
    while (true) {
      while (paramJsonReader.hasNext()) {
        boolean bool;
        Object object2;
        if (object instanceof Map) {
          object2 = paramJsonReader.nextName();
        } else {
          object2 = null;
        } 
        JsonToken jsonToken1 = paramJsonReader.peek();
        Object object3 = tryBeginNesting(paramJsonReader, jsonToken1);
        if (object3 != null) {
          bool = true;
        } else {
          bool = false;
        } 
        Object object1 = object3;
        if (object3 == null)
          object1 = readTerminal(paramJsonReader, jsonToken1); 
        if (object instanceof List) {
          ((List<Object>)object).add(object1);
        } else {
          ((Map)object).put(object2, object1);
        } 
        if (bool) {
          arrayDeque.addLast(object);
          object = object1;
        } 
      } 
      if (object instanceof List) {
        paramJsonReader.endArray();
      } else {
        paramJsonReader.endObject();
      } 
      if (arrayDeque.isEmpty())
        return object; 
      object = arrayDeque.removeLast();
    } 
  }
  
  public void write(JsonWriter paramJsonWriter, Object paramObject) throws IOException {
    if (paramObject == null) {
      paramJsonWriter.nullValue();
      return;
    } 
    TypeAdapter typeAdapter = this.gson.getAdapter(paramObject.getClass());
    if (typeAdapter instanceof ObjectTypeAdapter) {
      paramJsonWriter.beginObject();
      paramJsonWriter.endObject();
      return;
    } 
    typeAdapter.write(paramJsonWriter, paramObject);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\ObjectTypeAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */