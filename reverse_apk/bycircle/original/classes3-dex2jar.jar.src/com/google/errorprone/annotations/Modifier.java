package com.google.errorprone.annotations;

public enum Modifier {
  ABSTRACT, DEFAULT, FINAL, NATIVE, PRIVATE, PROTECTED, PUBLIC, STATIC, STRICTFP, SYNCHRONIZED, TRANSIENT, VOLATILE;
  
  private static final Modifier[] $VALUES;
  
  static {
    PROTECTED = new Modifier("PROTECTED", 1);
    PRIVATE = new Modifier("PRIVATE", 2);
    ABSTRACT = new Modifier("ABSTRACT", 3);
    DEFAULT = new Modifier("DEFAULT", 4);
    STATIC = new Modifier("STATIC", 5);
    FINAL = new Modifier("FINAL", 6);
    TRANSIENT = new Modifier("TRANSIENT", 7);
    VOLATILE = new Modifier("VOLATILE", 8);
    SYNCHRONIZED = new Modifier("SYNCHRONIZED", 9);
    NATIVE = new Modifier("NATIVE", 10);
    STRICTFP = new Modifier("STRICTFP", 11);
    $VALUES = $values();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\errorprone\annotations\Modifier.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */