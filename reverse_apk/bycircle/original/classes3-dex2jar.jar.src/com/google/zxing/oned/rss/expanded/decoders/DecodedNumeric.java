package com.google.zxing.oned.rss.expanded.decoders;

import com.google.zxing.FormatException;

final class DecodedNumeric extends DecodedObject {
  static final int FNC1 = 10;
  
  private final int firstDigit;
  
  private final int secondDigit;
  
  DecodedNumeric(int paramInt1, int paramInt2, int paramInt3) throws FormatException {
    super(paramInt1);
    if (paramInt2 >= 0 && paramInt2 <= 10 && paramInt3 >= 0 && paramInt3 <= 10) {
      this.firstDigit = paramInt2;
      this.secondDigit = paramInt3;
      return;
    } 
    throw FormatException.getFormatInstance();
  }
  
  int getFirstDigit() {
    return this.firstDigit;
  }
  
  int getSecondDigit() {
    return this.secondDigit;
  }
  
  int getValue() {
    return this.firstDigit * 10 + this.secondDigit;
  }
  
  boolean isFirstDigitFNC1() {
    boolean bool;
    if (this.firstDigit == 10) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isSecondDigitFNC1() {
    boolean bool;
    if (this.secondDigit == 10) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\decoders\DecodedNumeric.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */