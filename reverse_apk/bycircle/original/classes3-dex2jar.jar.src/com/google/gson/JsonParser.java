package com.google.gson;

import com.google.gson.internal.Streams;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.MalformedJsonException;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;

public final class JsonParser {
  public static JsonElement parseReader(JsonReader paramJsonReader) throws JsonIOException, JsonSyntaxException {
    Exception exception;
    Strictness strictness = paramJsonReader.getStrictness();
    if (strictness == Strictness.LEGACY_STRICT)
      paramJsonReader.setStrictness(Strictness.LENIENT); 
    try {
      JsonElement jsonElement = Streams.parse(paramJsonReader);
      paramJsonReader.setStrictness(strictness);
      return jsonElement;
    } catch (StackOverflowError stackOverflowError) {
      JsonParseException jsonParseException = new JsonParseException();
      StringBuilder stringBuilder = new StringBuilder();
      this("Failed parsing JSON source: ");
      this(stringBuilder.append(paramJsonReader).append(" to Json").toString(), stackOverflowError);
      throw jsonParseException;
    } catch (OutOfMemoryError outOfMemoryError) {
      exception = new JsonParseException();
      StringBuilder stringBuilder = new StringBuilder();
      this("Failed parsing JSON source: ");
      this(stringBuilder.append(paramJsonReader).append(" to Json").toString(), outOfMemoryError);
      throw exception;
    } finally {}
    paramJsonReader.setStrictness(strictness);
    throw exception;
  }
  
  public static JsonElement parseReader(Reader paramReader) throws JsonIOException, JsonSyntaxException {
    try {
      JsonReader jsonReader = new JsonReader();
      this(paramReader);
      JsonElement jsonElement = parseReader(jsonReader);
      if (jsonElement.isJsonNull() || jsonReader.peek() == JsonToken.END_DOCUMENT)
        return jsonElement; 
      JsonSyntaxException jsonSyntaxException = new JsonSyntaxException();
      this("Did not consume the entire document.");
      throw jsonSyntaxException;
    } catch (MalformedJsonException malformedJsonException) {
      throw new JsonSyntaxException(malformedJsonException);
    } catch (IOException iOException) {
      throw new JsonIOException(iOException);
    } catch (NumberFormatException numberFormatException) {
      throw new JsonSyntaxException(numberFormatException);
    } 
  }
  
  public static JsonElement parseString(String paramString) throws JsonSyntaxException {
    return parseReader(new StringReader(paramString));
  }
  
  @Deprecated
  public JsonElement parse(JsonReader paramJsonReader) throws JsonIOException, JsonSyntaxException {
    return parseReader(paramJsonReader);
  }
  
  @Deprecated
  public JsonElement parse(Reader paramReader) throws JsonIOException, JsonSyntaxException {
    return parseReader(paramReader);
  }
  
  @Deprecated
  public JsonElement parse(String paramString) throws JsonSyntaxException {
    return parseString(paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\JsonParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */