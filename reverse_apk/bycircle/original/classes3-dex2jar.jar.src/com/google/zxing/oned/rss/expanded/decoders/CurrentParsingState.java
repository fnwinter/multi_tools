package com.google.zxing.oned.rss.expanded.decoders;

final class CurrentParsingState {
  private State encoding = State.NUMERIC;
  
  private int position = 0;
  
  int getPosition() {
    return this.position;
  }
  
  void incrementPosition(int paramInt) {
    this.position += paramInt;
  }
  
  boolean isAlpha() {
    boolean bool;
    if (this.encoding == State.ALPHA) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isIsoIec646() {
    boolean bool;
    if (this.encoding == State.ISO_IEC_646) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isNumeric() {
    boolean bool;
    if (this.encoding == State.NUMERIC) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void setAlpha() {
    this.encoding = State.ALPHA;
  }
  
  void setIsoIec646() {
    this.encoding = State.ISO_IEC_646;
  }
  
  void setNumeric() {
    this.encoding = State.NUMERIC;
  }
  
  void setPosition(int paramInt) {
    this.position = paramInt;
  }
  
  private enum State {
    ALPHA, ISO_IEC_646, NUMERIC;
    
    private static final State[] $VALUES;
    
    static {
      State state1 = new State("NUMERIC", 0);
      NUMERIC = state1;
      State state2 = new State("ALPHA", 1);
      ALPHA = state2;
      State state3 = new State("ISO_IEC_646", 2);
      ISO_IEC_646 = state3;
      $VALUES = new State[] { state1, state2, state3 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\decoders\CurrentParsingState.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */