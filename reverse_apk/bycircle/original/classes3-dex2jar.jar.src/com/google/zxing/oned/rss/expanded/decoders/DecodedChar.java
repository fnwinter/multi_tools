package com.google.zxing.oned.rss.expanded.decoders;

final class DecodedChar extends DecodedObject {
  static final char FNC1 = '$';
  
  private final char value;
  
  DecodedChar(int paramInt, char paramChar) {
    super(paramInt);
    this.value = paramChar;
  }
  
  char getValue() {
    return this.value;
  }
  
  boolean isFNC1() {
    boolean bool;
    if (this.value == '$') {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\decoders\DecodedChar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */