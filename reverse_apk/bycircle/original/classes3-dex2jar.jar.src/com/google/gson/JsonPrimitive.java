package com.google.gson;

import com.google.gson.internal.LazilyParsedNumber;
import com.google.gson.internal.NumberLimits;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.Objects;

public final class JsonPrimitive extends JsonElement {
  private final Object value;
  
  public JsonPrimitive(Boolean paramBoolean) {
    this.value = Objects.requireNonNull(paramBoolean);
  }
  
  public JsonPrimitive(Character paramCharacter) {
    this.value = ((Character)Objects.<Character>requireNonNull(paramCharacter)).toString();
  }
  
  public JsonPrimitive(Number paramNumber) {
    this.value = Objects.requireNonNull(paramNumber);
  }
  
  public JsonPrimitive(String paramString) {
    this.value = Objects.requireNonNull(paramString);
  }
  
  private static boolean isIntegral(JsonPrimitive paramJsonPrimitive) {
    Object object = paramJsonPrimitive.value;
    boolean bool1 = object instanceof Number;
    boolean bool = false;
    null = bool;
    if (bool1) {
      object = object;
      if (!(object instanceof BigInteger) && !(object instanceof Long) && !(object instanceof Integer) && !(object instanceof Short)) {
        null = bool;
        return (object instanceof Byte) ? true : null;
      } 
    } else {
      return null;
    } 
    return true;
  }
  
  public JsonPrimitive deepCopy() {
    return this;
  }
  
  public boolean equals(Object paramObject) {
    boolean bool1 = true;
    boolean bool4 = true;
    boolean bool2 = true;
    boolean bool3 = true;
    if (this == paramObject)
      return true; 
    if (paramObject == null || getClass() != paramObject.getClass())
      return false; 
    paramObject = paramObject;
    if (this.value == null) {
      if (((JsonPrimitive)paramObject).value == null) {
        bool1 = bool3;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if (isIntegral(this) && isIntegral((JsonPrimitive)paramObject)) {
      if (this.value instanceof BigInteger || ((JsonPrimitive)paramObject).value instanceof BigInteger)
        return getAsBigInteger().equals(paramObject.getAsBigInteger()); 
      if (getAsNumber().longValue() != paramObject.getAsNumber().longValue())
        bool1 = false; 
      return bool1;
    } 
    Object object = this.value;
    if (object instanceof Number) {
      Object object1 = ((JsonPrimitive)paramObject).value;
      if (object1 instanceof Number) {
        if (object instanceof BigDecimal && object1 instanceof BigDecimal) {
          if (getAsBigDecimal().compareTo(paramObject.getAsBigDecimal()) == 0) {
            bool1 = bool4;
          } else {
            bool1 = false;
          } 
          return bool1;
        } 
        double d1 = getAsDouble();
        double d2 = paramObject.getAsDouble();
        bool1 = bool2;
        if (d1 != d2)
          if (Double.isNaN(d1) && Double.isNaN(d2)) {
            bool1 = bool2;
          } else {
            bool1 = false;
          }  
        return bool1;
      } 
    } 
    return object.equals(((JsonPrimitive)paramObject).value);
  }
  
  public BigDecimal getAsBigDecimal() {
    Object object = this.value;
    if (object instanceof BigDecimal) {
      object = object;
    } else {
      object = NumberLimits.parseBigDecimal(getAsString());
    } 
    return (BigDecimal)object;
  }
  
  public BigInteger getAsBigInteger() {
    Object object = this.value;
    if (object instanceof BigInteger) {
      object = object;
    } else if (isIntegral(this)) {
      object = BigInteger.valueOf(getAsNumber().longValue());
    } else {
      object = NumberLimits.parseBigInteger(getAsString());
    } 
    return (BigInteger)object;
  }
  
  public boolean getAsBoolean() {
    return isBoolean() ? ((Boolean)this.value).booleanValue() : Boolean.parseBoolean(getAsString());
  }
  
  public byte getAsByte() {
    byte b;
    if (isNumber()) {
      b = getAsNumber().byteValue();
    } else {
      b = Byte.parseByte(getAsString());
    } 
    return b;
  }
  
  @Deprecated
  public char getAsCharacter() {
    String str = getAsString();
    if (!str.isEmpty())
      return str.charAt(0); 
    throw new UnsupportedOperationException("String value is empty");
  }
  
  public double getAsDouble() {
    double d;
    if (isNumber()) {
      d = getAsNumber().doubleValue();
    } else {
      d = Double.parseDouble(getAsString());
    } 
    return d;
  }
  
  public float getAsFloat() {
    float f;
    if (isNumber()) {
      f = getAsNumber().floatValue();
    } else {
      f = Float.parseFloat(getAsString());
    } 
    return f;
  }
  
  public int getAsInt() {
    int i;
    if (isNumber()) {
      i = getAsNumber().intValue();
    } else {
      i = Integer.parseInt(getAsString());
    } 
    return i;
  }
  
  public long getAsLong() {
    long l;
    if (isNumber()) {
      l = getAsNumber().longValue();
    } else {
      l = Long.parseLong(getAsString());
    } 
    return l;
  }
  
  public Number getAsNumber() {
    Object object = this.value;
    if (object instanceof Number)
      return (Number)object; 
    if (object instanceof String)
      return (Number)new LazilyParsedNumber((String)this.value); 
    throw new UnsupportedOperationException("Primitive is neither a number nor a string");
  }
  
  public short getAsShort() {
    short s;
    if (isNumber()) {
      s = getAsNumber().shortValue();
    } else {
      s = Short.parseShort(getAsString());
    } 
    return s;
  }
  
  public String getAsString() {
    Object object = this.value;
    if (object instanceof String)
      return (String)object; 
    if (isNumber())
      return getAsNumber().toString(); 
    if (isBoolean())
      return ((Boolean)this.value).toString(); 
    throw new AssertionError("Unexpected value type: " + this.value.getClass());
  }
  
  public int hashCode() {
    if (this.value == null)
      return 31; 
    if (isIntegral(this)) {
      long l = getAsNumber().longValue();
      return (int)(l >>> 32L ^ l);
    } 
    Object object = this.value;
    if (object instanceof Number) {
      long l = Double.doubleToLongBits(getAsNumber().doubleValue());
      return (int)(l >>> 32L ^ l);
    } 
    return object.hashCode();
  }
  
  public boolean isBoolean() {
    return this.value instanceof Boolean;
  }
  
  public boolean isNumber() {
    return this.value instanceof Number;
  }
  
  public boolean isString() {
    return this.value instanceof String;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\JsonPrimitive.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */