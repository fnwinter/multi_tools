package com.bumptech.glide.load;

public enum EncodeStrategy {
  NONE, SOURCE, TRANSFORMED;
  
  private static final EncodeStrategy[] $VALUES;
  
  static {
    EncodeStrategy encodeStrategy1 = new EncodeStrategy("SOURCE", 0);
    SOURCE = encodeStrategy1;
    EncodeStrategy encodeStrategy3 = new EncodeStrategy("TRANSFORMED", 1);
    TRANSFORMED = encodeStrategy3;
    EncodeStrategy encodeStrategy2 = new EncodeStrategy("NONE", 2);
    NONE = encodeStrategy2;
    $VALUES = new EncodeStrategy[] { encodeStrategy1, encodeStrategy3, encodeStrategy2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\EncodeStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */