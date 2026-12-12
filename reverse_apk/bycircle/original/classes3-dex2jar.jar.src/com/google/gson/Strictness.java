package com.google.gson;

public enum Strictness {
  LEGACY_STRICT, LENIENT, STRICT;
  
  private static final Strictness[] $VALUES;
  
  static {
    Strictness strictness3 = new Strictness("LENIENT", 0);
    LENIENT = strictness3;
    Strictness strictness1 = new Strictness("LEGACY_STRICT", 1);
    LEGACY_STRICT = strictness1;
    Strictness strictness2 = new Strictness("STRICT", 2);
    STRICT = strictness2;
    $VALUES = new Strictness[] { strictness3, strictness1, strictness2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\Strictness.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */