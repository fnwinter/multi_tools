package com.google.gson;

public enum LongSerializationPolicy {
  DEFAULT, STRING;
  
  private static final LongSerializationPolicy[] $VALUES;
  
  static {
    null  = new null("DEFAULT", 0);
    DEFAULT = ;
    null 1 = new null("STRING", 1);
    STRING = 1;
    $VALUES = new LongSerializationPolicy[] { , 1 };
  }
  
  public abstract JsonElement serialize(Long paramLong);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\LongSerializationPolicy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */