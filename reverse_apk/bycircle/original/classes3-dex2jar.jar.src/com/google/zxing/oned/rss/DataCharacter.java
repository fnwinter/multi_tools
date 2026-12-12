package com.google.zxing.oned.rss;

public class DataCharacter {
  private final int checksumPortion;
  
  private final int value;
  
  public DataCharacter(int paramInt1, int paramInt2) {
    this.value = paramInt1;
    this.checksumPortion = paramInt2;
  }
  
  public final boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof DataCharacter;
    boolean bool1 = false;
    if (!bool)
      return false; 
    paramObject = paramObject;
    bool = bool1;
    if (this.value == ((DataCharacter)paramObject).value) {
      bool = bool1;
      if (this.checksumPortion == ((DataCharacter)paramObject).checksumPortion)
        bool = true; 
    } 
    return bool;
  }
  
  public final int getChecksumPortion() {
    return this.checksumPortion;
  }
  
  public final int getValue() {
    return this.value;
  }
  
  public final int hashCode() {
    return this.value ^ this.checksumPortion;
  }
  
  public final String toString() {
    return this.value + "(" + this.checksumPortion + ')';
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\DataCharacter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */