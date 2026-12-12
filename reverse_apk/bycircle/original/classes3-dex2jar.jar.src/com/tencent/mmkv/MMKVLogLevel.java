package com.tencent.mmkv;

public enum MMKVLogLevel {
  LevelDebug, LevelError, LevelInfo, LevelNone, LevelWarning;
  
  private static final MMKVLogLevel[] $VALUES;
  
  static {
    LevelError = new MMKVLogLevel("LevelError", 3);
    LevelNone = new MMKVLogLevel("LevelNone", 4);
    $VALUES = $values();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\MMKVLogLevel.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */