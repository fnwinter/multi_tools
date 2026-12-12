package com.google.gson;

import com.google.gson.internal.LazilyParsedNumber;
import com.google.gson.internal.NumberLimits;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.MalformedJsonException;
import java.io.IOException;
import java.math.BigDecimal;

public enum ToNumberPolicy implements ToNumberStrategy {
  BIG_DECIMAL, DOUBLE, LAZILY_PARSED_NUMBER, LONG_OR_DOUBLE;
  
  private static final ToNumberPolicy[] $VALUES;
  
  static {
    null  = new null("DOUBLE", 0);
    DOUBLE = ;
    null 1 = new null("LAZILY_PARSED_NUMBER", 1);
    LAZILY_PARSED_NUMBER = 1;
    null 3 = new null("LONG_OR_DOUBLE", 2);
    LONG_OR_DOUBLE = 3;
    null 2 = new null("BIG_DECIMAL", 3);
    BIG_DECIMAL = 2;
    $VALUES = new ToNumberPolicy[] { , 1, 3, 2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\ToNumberPolicy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */