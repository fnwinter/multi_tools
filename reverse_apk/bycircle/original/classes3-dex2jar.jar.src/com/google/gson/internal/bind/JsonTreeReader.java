package com.google.gson.internal.bind;

import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonPrimitive;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import com.google.gson.stream.MalformedJsonException;
import java.io.IOException;
import java.io.Reader;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Map;

public final class JsonTreeReader extends JsonReader {
  private static final Object SENTINEL_CLOSED;
  
  private static final Reader UNREADABLE_READER = new Reader() {
      public void close() {
        throw new AssertionError();
      }
      
      public int read(char[] param1ArrayOfchar, int param1Int1, int param1Int2) {
        throw new AssertionError();
      }
    };
  
  private int[] pathIndices = new int[32];
  
  private String[] pathNames = new String[32];
  
  private Object[] stack = new Object[32];
  
  private int stackSize = 0;
  
  static {
    SENTINEL_CLOSED = new Object();
  }
  
  public JsonTreeReader(JsonElement paramJsonElement) {
    super(UNREADABLE_READER);
    push(paramJsonElement);
  }
  
  private void expect(JsonToken paramJsonToken) throws IOException {
    if (peek() == paramJsonToken)
      return; 
    throw new IllegalStateException("Expected " + paramJsonToken + " but was " + peek() + locationString());
  }
  
  private String getPath(boolean paramBoolean) {
    // Byte code:
    //   0: new java/lang/StringBuilder
    //   3: dup
    //   4: ldc '$'
    //   6: invokespecial <init> : (Ljava/lang/String;)V
    //   9: astore #6
    //   11: iconst_0
    //   12: istore_3
    //   13: aload_0
    //   14: getfield stackSize : I
    //   17: istore #5
    //   19: iload_3
    //   20: iload #5
    //   22: if_icmpge -> 210
    //   25: aload_0
    //   26: getfield stack : [Ljava/lang/Object;
    //   29: astore #8
    //   31: aload #8
    //   33: iload_3
    //   34: aaload
    //   35: astore #7
    //   37: aload #7
    //   39: instanceof com/google/gson/JsonArray
    //   42: ifeq -> 137
    //   45: iinc #3, 1
    //   48: iload_3
    //   49: istore_2
    //   50: iload_3
    //   51: iload #5
    //   53: if_icmpge -> 203
    //   56: iload_3
    //   57: istore_2
    //   58: aload #8
    //   60: iload_3
    //   61: aaload
    //   62: instanceof java/util/Iterator
    //   65: ifeq -> 203
    //   68: aload_0
    //   69: getfield pathIndices : [I
    //   72: iload_3
    //   73: iaload
    //   74: istore #4
    //   76: iload #4
    //   78: istore_2
    //   79: iload_1
    //   80: ifeq -> 115
    //   83: iload #4
    //   85: istore_2
    //   86: iload #4
    //   88: ifle -> 115
    //   91: iload_3
    //   92: iload #5
    //   94: iconst_1
    //   95: isub
    //   96: if_icmpeq -> 110
    //   99: iload #4
    //   101: istore_2
    //   102: iload_3
    //   103: iload #5
    //   105: iconst_2
    //   106: isub
    //   107: if_icmpne -> 115
    //   110: iload #4
    //   112: iconst_1
    //   113: isub
    //   114: istore_2
    //   115: aload #6
    //   117: bipush #91
    //   119: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   122: iload_2
    //   123: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   126: bipush #93
    //   128: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   131: pop
    //   132: iload_3
    //   133: istore_2
    //   134: goto -> 203
    //   137: iload_3
    //   138: istore_2
    //   139: aload #7
    //   141: instanceof com/google/gson/JsonObject
    //   144: ifeq -> 203
    //   147: iinc #3, 1
    //   150: iload_3
    //   151: istore_2
    //   152: iload_3
    //   153: iload #5
    //   155: if_icmpge -> 203
    //   158: iload_3
    //   159: istore_2
    //   160: aload #8
    //   162: iload_3
    //   163: aaload
    //   164: instanceof java/util/Iterator
    //   167: ifeq -> 203
    //   170: aload #6
    //   172: bipush #46
    //   174: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   177: pop
    //   178: aload_0
    //   179: getfield pathNames : [Ljava/lang/String;
    //   182: iload_3
    //   183: aaload
    //   184: astore #7
    //   186: iload_3
    //   187: istore_2
    //   188: aload #7
    //   190: ifnull -> 203
    //   193: aload #6
    //   195: aload #7
    //   197: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   200: pop
    //   201: iload_3
    //   202: istore_2
    //   203: iload_2
    //   204: iconst_1
    //   205: iadd
    //   206: istore_3
    //   207: goto -> 13
    //   210: aload #6
    //   212: invokevirtual toString : ()Ljava/lang/String;
    //   215: areturn
  }
  
  private String locationString() {
    return " at path " + getPath();
  }
  
  private String nextName(boolean paramBoolean) throws IOException {
    String str1;
    expect(JsonToken.NAME);
    Map.Entry entry = ((Iterator<Map.Entry>)peekStack()).next();
    String str2 = (String)entry.getKey();
    String[] arrayOfString = this.pathNames;
    int i = this.stackSize;
    if (paramBoolean) {
      str1 = "<skipped>";
    } else {
      str1 = str2;
    } 
    arrayOfString[i - 1] = str1;
    push(entry.getValue());
    return str2;
  }
  
  private Object peekStack() {
    return this.stack[this.stackSize - 1];
  }
  
  private Object popStack() {
    Object[] arrayOfObject = this.stack;
    int i = this.stackSize - 1;
    this.stackSize = i;
    Object object = arrayOfObject[i];
    arrayOfObject[i] = null;
    return object;
  }
  
  private void push(Object paramObject) {
    int i = this.stackSize;
    Object[] arrayOfObject = this.stack;
    if (i == arrayOfObject.length) {
      i *= 2;
      this.stack = Arrays.copyOf(arrayOfObject, i);
      this.pathIndices = Arrays.copyOf(this.pathIndices, i);
      this.pathNames = Arrays.<String>copyOf(this.pathNames, i);
    } 
    arrayOfObject = this.stack;
    i = this.stackSize;
    this.stackSize = i + 1;
    arrayOfObject[i] = paramObject;
  }
  
  public void beginArray() throws IOException {
    expect(JsonToken.BEGIN_ARRAY);
    push(((JsonArray)peekStack()).iterator());
    this.pathIndices[this.stackSize - 1] = 0;
  }
  
  public void beginObject() throws IOException {
    expect(JsonToken.BEGIN_OBJECT);
    push(((JsonObject)peekStack()).entrySet().iterator());
  }
  
  public void close() throws IOException {
    this.stack = new Object[] { SENTINEL_CLOSED };
    this.stackSize = 1;
  }
  
  public void endArray() throws IOException {
    expect(JsonToken.END_ARRAY);
    popStack();
    popStack();
    int i = this.stackSize;
    if (i > 0) {
      int[] arrayOfInt = this.pathIndices;
      arrayOfInt[--i] = arrayOfInt[i] + 1;
    } 
  }
  
  public void endObject() throws IOException {
    expect(JsonToken.END_OBJECT);
    this.pathNames[this.stackSize - 1] = null;
    popStack();
    popStack();
    int i = this.stackSize;
    if (i > 0) {
      int[] arrayOfInt = this.pathIndices;
      arrayOfInt[--i] = arrayOfInt[i] + 1;
    } 
  }
  
  public String getPath() {
    return getPath(false);
  }
  
  public String getPreviousPath() {
    return getPath(true);
  }
  
  public boolean hasNext() throws IOException {
    boolean bool;
    JsonToken jsonToken = peek();
    if (jsonToken != JsonToken.END_OBJECT && jsonToken != JsonToken.END_ARRAY && jsonToken != JsonToken.END_DOCUMENT) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean nextBoolean() throws IOException {
    expect(JsonToken.BOOLEAN);
    boolean bool = ((JsonPrimitive)popStack()).getAsBoolean();
    int i = this.stackSize;
    if (i > 0) {
      int[] arrayOfInt = this.pathIndices;
      arrayOfInt[--i] = arrayOfInt[i] + 1;
    } 
    return bool;
  }
  
  public double nextDouble() throws IOException {
    int[] arrayOfInt;
    JsonToken jsonToken = peek();
    if (jsonToken == JsonToken.NUMBER || jsonToken == JsonToken.STRING) {
      double d = ((JsonPrimitive)peekStack()).getAsDouble();
      if (isLenient() || (!Double.isNaN(d) && !Double.isInfinite(d))) {
        popStack();
        int i = this.stackSize;
        if (i > 0) {
          arrayOfInt = this.pathIndices;
          arrayOfInt[--i] = arrayOfInt[i] + 1;
        } 
        return d;
      } 
      throw new MalformedJsonException("JSON forbids NaN and infinities: " + d);
    } 
    throw new IllegalStateException("Expected " + JsonToken.NUMBER + " but was " + arrayOfInt + locationString());
  }
  
  public int nextInt() throws IOException {
    int[] arrayOfInt;
    JsonToken jsonToken = peek();
    if (jsonToken == JsonToken.NUMBER || jsonToken == JsonToken.STRING) {
      int i = ((JsonPrimitive)peekStack()).getAsInt();
      popStack();
      int j = this.stackSize;
      if (j > 0) {
        arrayOfInt = this.pathIndices;
        arrayOfInt[--j] = arrayOfInt[j] + 1;
      } 
      return i;
    } 
    throw new IllegalStateException("Expected " + JsonToken.NUMBER + " but was " + arrayOfInt + locationString());
  }
  
  JsonElement nextJsonElement() throws IOException {
    JsonElement jsonElement;
    JsonToken jsonToken = peek();
    if (jsonToken != JsonToken.NAME && jsonToken != JsonToken.END_ARRAY && jsonToken != JsonToken.END_OBJECT && jsonToken != JsonToken.END_DOCUMENT) {
      jsonElement = (JsonElement)peekStack();
      skipValue();
      return jsonElement;
    } 
    throw new IllegalStateException("Unexpected " + jsonElement + " when reading a JsonElement.");
  }
  
  public long nextLong() throws IOException {
    int[] arrayOfInt;
    JsonToken jsonToken = peek();
    if (jsonToken == JsonToken.NUMBER || jsonToken == JsonToken.STRING) {
      long l = ((JsonPrimitive)peekStack()).getAsLong();
      popStack();
      int i = this.stackSize;
      if (i > 0) {
        arrayOfInt = this.pathIndices;
        arrayOfInt[--i] = arrayOfInt[i] + 1;
      } 
      return l;
    } 
    throw new IllegalStateException("Expected " + JsonToken.NUMBER + " but was " + arrayOfInt + locationString());
  }
  
  public String nextName() throws IOException {
    return nextName(false);
  }
  
  public void nextNull() throws IOException {
    expect(JsonToken.NULL);
    popStack();
    int i = this.stackSize;
    if (i > 0) {
      int[] arrayOfInt = this.pathIndices;
      arrayOfInt[--i] = arrayOfInt[i] + 1;
    } 
  }
  
  public String nextString() throws IOException {
    String str;
    JsonToken jsonToken = peek();
    if (jsonToken == JsonToken.STRING || jsonToken == JsonToken.NUMBER) {
      str = ((JsonPrimitive)popStack()).getAsString();
      int i = this.stackSize;
      if (i > 0) {
        int[] arrayOfInt = this.pathIndices;
        arrayOfInt[--i] = arrayOfInt[i] + 1;
      } 
      return str;
    } 
    throw new IllegalStateException("Expected " + JsonToken.STRING + " but was " + str + locationString());
  }
  
  public JsonToken peek() throws IOException {
    if (this.stackSize == 0)
      return JsonToken.END_DOCUMENT; 
    Object object = peekStack();
    if (object instanceof Iterator) {
      boolean bool = this.stack[this.stackSize - 2] instanceof JsonObject;
      object = object;
      if (object.hasNext()) {
        if (bool)
          return JsonToken.NAME; 
        push(object.next());
        return peek();
      } 
      if (bool) {
        object = JsonToken.END_OBJECT;
      } else {
        object = JsonToken.END_ARRAY;
      } 
      return (JsonToken)object;
    } 
    if (object instanceof JsonObject)
      return JsonToken.BEGIN_OBJECT; 
    if (object instanceof JsonArray)
      return JsonToken.BEGIN_ARRAY; 
    if (object instanceof JsonPrimitive) {
      object = object;
      if (object.isString())
        return JsonToken.STRING; 
      if (object.isBoolean())
        return JsonToken.BOOLEAN; 
      if (object.isNumber())
        return JsonToken.NUMBER; 
      throw new AssertionError();
    } 
    if (object instanceof com.google.gson.JsonNull)
      return JsonToken.NULL; 
    if (object == SENTINEL_CLOSED)
      throw new IllegalStateException("JsonReader is closed"); 
    throw new MalformedJsonException("Custom JsonElement subclass " + object.getClass().getName() + " is not supported");
  }
  
  public void promoteNameToValue() throws IOException {
    expect(JsonToken.NAME);
    Map.Entry entry = ((Iterator<Map.Entry>)peekStack()).next();
    push(entry.getValue());
    push(new JsonPrimitive((String)entry.getKey()));
  }
  
  public void skipValue() throws IOException {
    JsonToken jsonToken = peek();
    int i = null.$SwitchMap$com$google$gson$stream$JsonToken[jsonToken.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i != 4) {
            popStack();
            i = this.stackSize;
            if (i > 0) {
              int[] arrayOfInt = this.pathIndices;
              arrayOfInt[--i] = arrayOfInt[i] + 1;
            } 
          } 
        } else {
          endObject();
        } 
      } else {
        endArray();
      } 
    } else {
      nextName(true);
    } 
  }
  
  public String toString() {
    return getClass().getSimpleName() + locationString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bind\JsonTreeReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */