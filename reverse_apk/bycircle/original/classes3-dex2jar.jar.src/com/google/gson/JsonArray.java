package com.google.gson;

import com.google.gson.internal.NonNullElementWrapperList;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public final class JsonArray extends JsonElement implements Iterable<JsonElement> {
  private final ArrayList<JsonElement> elements = new ArrayList<>();
  
  public JsonArray() {}
  
  public JsonArray(int paramInt) {}
  
  private JsonElement getAsSingleElement() {
    int i = this.elements.size();
    if (i == 1)
      return this.elements.get(0); 
    throw new IllegalStateException("Array must have size 1, but has size " + i);
  }
  
  public void add(JsonElement paramJsonElement) {
    JsonElement jsonElement = paramJsonElement;
    if (paramJsonElement == null)
      jsonElement = JsonNull.INSTANCE; 
    this.elements.add(jsonElement);
  }
  
  public void add(Boolean paramBoolean) {
    JsonNull jsonNull;
    JsonPrimitive jsonPrimitive;
    ArrayList<JsonElement> arrayList = this.elements;
    if (paramBoolean == null) {
      jsonNull = JsonNull.INSTANCE;
    } else {
      jsonPrimitive = new JsonPrimitive((Boolean)jsonNull);
    } 
    arrayList.add(jsonPrimitive);
  }
  
  public void add(Character paramCharacter) {
    JsonNull jsonNull;
    JsonPrimitive jsonPrimitive;
    ArrayList<JsonElement> arrayList = this.elements;
    if (paramCharacter == null) {
      jsonNull = JsonNull.INSTANCE;
    } else {
      jsonPrimitive = new JsonPrimitive((Character)jsonNull);
    } 
    arrayList.add(jsonPrimitive);
  }
  
  public void add(Number paramNumber) {
    JsonNull jsonNull;
    JsonPrimitive jsonPrimitive;
    ArrayList<JsonElement> arrayList = this.elements;
    if (paramNumber == null) {
      jsonNull = JsonNull.INSTANCE;
    } else {
      jsonPrimitive = new JsonPrimitive((Number)jsonNull);
    } 
    arrayList.add(jsonPrimitive);
  }
  
  public void add(String paramString) {
    JsonNull jsonNull;
    JsonPrimitive jsonPrimitive;
    ArrayList<JsonElement> arrayList = this.elements;
    if (paramString == null) {
      jsonNull = JsonNull.INSTANCE;
    } else {
      jsonPrimitive = new JsonPrimitive((String)jsonNull);
    } 
    arrayList.add(jsonPrimitive);
  }
  
  public void addAll(JsonArray paramJsonArray) {
    this.elements.addAll(paramJsonArray.elements);
  }
  
  public List<JsonElement> asList() {
    return (List<JsonElement>)new NonNullElementWrapperList(this.elements);
  }
  
  public boolean contains(JsonElement paramJsonElement) {
    return this.elements.contains(paramJsonElement);
  }
  
  public JsonArray deepCopy() {
    if (!this.elements.isEmpty()) {
      JsonArray jsonArray = new JsonArray(this.elements.size());
      Iterator<JsonElement> iterator = this.elements.iterator();
      while (iterator.hasNext())
        jsonArray.add(((JsonElement)iterator.next()).deepCopy()); 
      return jsonArray;
    } 
    return new JsonArray();
  }
  
  public boolean equals(Object paramObject) {
    return (paramObject == this || (paramObject instanceof JsonArray && ((JsonArray)paramObject).elements.equals(this.elements)));
  }
  
  public JsonElement get(int paramInt) {
    return this.elements.get(paramInt);
  }
  
  public BigDecimal getAsBigDecimal() {
    return getAsSingleElement().getAsBigDecimal();
  }
  
  public BigInteger getAsBigInteger() {
    return getAsSingleElement().getAsBigInteger();
  }
  
  public boolean getAsBoolean() {
    return getAsSingleElement().getAsBoolean();
  }
  
  public byte getAsByte() {
    return getAsSingleElement().getAsByte();
  }
  
  @Deprecated
  public char getAsCharacter() {
    return getAsSingleElement().getAsCharacter();
  }
  
  public double getAsDouble() {
    return getAsSingleElement().getAsDouble();
  }
  
  public float getAsFloat() {
    return getAsSingleElement().getAsFloat();
  }
  
  public int getAsInt() {
    return getAsSingleElement().getAsInt();
  }
  
  public long getAsLong() {
    return getAsSingleElement().getAsLong();
  }
  
  public Number getAsNumber() {
    return getAsSingleElement().getAsNumber();
  }
  
  public short getAsShort() {
    return getAsSingleElement().getAsShort();
  }
  
  public String getAsString() {
    return getAsSingleElement().getAsString();
  }
  
  public int hashCode() {
    return this.elements.hashCode();
  }
  
  public boolean isEmpty() {
    return this.elements.isEmpty();
  }
  
  public Iterator<JsonElement> iterator() {
    return this.elements.iterator();
  }
  
  public JsonElement remove(int paramInt) {
    return this.elements.remove(paramInt);
  }
  
  public boolean remove(JsonElement paramJsonElement) {
    return this.elements.remove(paramJsonElement);
  }
  
  public JsonElement set(int paramInt, JsonElement paramJsonElement) {
    ArrayList<JsonElement> arrayList = this.elements;
    JsonElement jsonElement = paramJsonElement;
    if (paramJsonElement == null)
      jsonElement = JsonNull.INSTANCE; 
    return arrayList.set(paramInt, jsonElement);
  }
  
  public int size() {
    return this.elements.size();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\JsonArray.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */