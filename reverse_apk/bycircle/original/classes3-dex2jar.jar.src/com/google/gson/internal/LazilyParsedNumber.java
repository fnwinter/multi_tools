package com.google.gson.internal;

import java.io.IOException;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.ObjectStreamException;
import java.math.BigDecimal;

public final class LazilyParsedNumber extends Number {
  private final String value;
  
  public LazilyParsedNumber(String paramString) {
    this.value = paramString;
  }
  
  private BigDecimal asBigDecimal() {
    return NumberLimits.parseBigDecimal(this.value);
  }
  
  private void readObject(ObjectInputStream paramObjectInputStream) throws IOException {
    throw new InvalidObjectException("Deserialization is unsupported");
  }
  
  private Object writeReplace() throws ObjectStreamException {
    return asBigDecimal();
  }
  
  public double doubleValue() {
    return Double.parseDouble(this.value);
  }
  
  public boolean equals(Object paramObject) {
    if (this == paramObject)
      return true; 
    if (paramObject instanceof LazilyParsedNumber) {
      paramObject = paramObject;
      return this.value.equals(((LazilyParsedNumber)paramObject).value);
    } 
    return false;
  }
  
  public float floatValue() {
    return Float.parseFloat(this.value);
  }
  
  public int hashCode() {
    return this.value.hashCode();
  }
  
  public int intValue() {
    try {
      return Integer.parseInt(this.value);
    } catch (NumberFormatException numberFormatException) {
      try {
        long l = Long.parseLong(this.value);
        return (int)l;
      } catch (NumberFormatException numberFormatException1) {
        return asBigDecimal().intValue();
      } 
    } 
  }
  
  public long longValue() {
    try {
      return Long.parseLong(this.value);
    } catch (NumberFormatException numberFormatException) {
      return asBigDecimal().longValue();
    } 
  }
  
  public String toString() {
    return this.value;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\LazilyParsedNumber.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */