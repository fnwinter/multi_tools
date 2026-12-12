package com.google.gson.internal.bind;

import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import com.google.gson.ToNumberPolicy;
import com.google.gson.ToNumberStrategy;
import com.google.gson.TypeAdapter;
import com.google.gson.TypeAdapterFactory;
import com.google.gson.reflect.TypeToken;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.JsonWriter;
import java.io.IOException;

public final class NumberTypeAdapter extends TypeAdapter<Number> {
  private static final TypeAdapterFactory LAZILY_PARSED_NUMBER_FACTORY = newFactory((ToNumberStrategy)ToNumberPolicy.LAZILY_PARSED_NUMBER);
  
  private final ToNumberStrategy toNumberStrategy;
  
  private NumberTypeAdapter(ToNumberStrategy paramToNumberStrategy) {
    this.toNumberStrategy = paramToNumberStrategy;
  }
  
  public static TypeAdapterFactory getFactory(ToNumberStrategy paramToNumberStrategy) {
    return (paramToNumberStrategy == ToNumberPolicy.LAZILY_PARSED_NUMBER) ? LAZILY_PARSED_NUMBER_FACTORY : newFactory(paramToNumberStrategy);
  }
  
  private static TypeAdapterFactory newFactory(ToNumberStrategy paramToNumberStrategy) {
    return new TypeAdapterFactory(new NumberTypeAdapter(paramToNumberStrategy)) {
        final NumberTypeAdapter val$adapter;
        
        public <T> TypeAdapter<T> create(Gson param1Gson, TypeToken<T> param1TypeToken) {
          if (param1TypeToken.getRawType() == Number.class) {
            NumberTypeAdapter numberTypeAdapter = adapter;
          } else {
            param1Gson = null;
          } 
          return (TypeAdapter<T>)param1Gson;
        }
      };
  }
  
  public Number read(JsonReader paramJsonReader) throws IOException {
    JsonToken jsonToken = paramJsonReader.peek();
    int i = null.$SwitchMap$com$google$gson$stream$JsonToken[jsonToken.ordinal()];
    if (i != 1) {
      if (i == 2 || i == 3)
        return this.toNumberStrategy.readNumber(paramJsonReader); 
      throw new JsonSyntaxException("Expecting number, got: " + jsonToken + "; at path " + paramJsonReader.getPath());
    } 
    paramJsonReader.nextNull();
    return null;
  }
  
  public void write(JsonWriter paramJsonWriter, Number paramNumber) throws IOException {
    paramJsonWriter.value(paramNumber);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\NumberTypeAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */