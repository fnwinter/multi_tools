package com.google.zxing.oned.rss.expanded.decoders;

abstract class DecodedObject {
  private final int newPosition;
  
  DecodedObject(int paramInt) {
    this.newPosition = paramInt;
  }
  
  final int getNewPosition() {
    return this.newPosition;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\decoders\DecodedObject.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */