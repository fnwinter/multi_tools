package com.google.zxing.pdf417.decoder;

import java.util.Formatter;

class DetectionResultColumn {
  private static final int MAX_NEARBY_DISTANCE = 5;
  
  private final BoundingBox boundingBox;
  
  private final Codeword[] codewords;
  
  DetectionResultColumn(BoundingBox paramBoundingBox) {
    this.boundingBox = new BoundingBox(paramBoundingBox);
    this.codewords = new Codeword[paramBoundingBox.getMaxY() - paramBoundingBox.getMinY() + 1];
  }
  
  final BoundingBox getBoundingBox() {
    return this.boundingBox;
  }
  
  final Codeword getCodeword(int paramInt) {
    return this.codewords[imageRowToCodewordIndex(paramInt)];
  }
  
  final Codeword getCodewordNearby(int paramInt) {
    Codeword codeword = getCodeword(paramInt);
    if (codeword != null)
      return codeword; 
    for (byte b = 1; b < 5; b++) {
      int i = imageRowToCodewordIndex(paramInt) - b;
      if (i >= 0) {
        codeword = this.codewords[i];
        if (codeword != null)
          return codeword; 
      } 
      i = imageRowToCodewordIndex(paramInt) + b;
      Codeword[] arrayOfCodeword = this.codewords;
      if (i < arrayOfCodeword.length) {
        Codeword codeword1 = arrayOfCodeword[i];
        if (codeword1 != null)
          return codeword1; 
      } 
    } 
    return null;
  }
  
  final Codeword[] getCodewords() {
    return this.codewords;
  }
  
  final int imageRowToCodewordIndex(int paramInt) {
    return paramInt - this.boundingBox.getMinY();
  }
  
  final void setCodeword(int paramInt, Codeword paramCodeword) {
    this.codewords[imageRowToCodewordIndex(paramInt)] = paramCodeword;
  }
  
  public String toString() {
    Formatter formatter = new Formatter();
    try {
      Codeword[] arrayOfCodeword = this.codewords;
      int i = arrayOfCodeword.length;
      byte b2 = 0;
      byte b1 = 0;
      while (b2 < i) {
        Codeword codeword = arrayOfCodeword[b2];
        if (codeword == null) {
          formatter.format("%3d:    |   %n", new Object[] { Integer.valueOf(b1) });
          b1++;
        } else {
          formatter.format("%3d: %3d|%3d%n", new Object[] { Integer.valueOf(b1), Integer.valueOf(codeword.getRowNumber()), Integer.valueOf(codeword.getValue()) });
          b1++;
        } 
        b2++;
      } 
      return formatter.toString();
    } finally {
      Exception exception = null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\DetectionResultColumn.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */