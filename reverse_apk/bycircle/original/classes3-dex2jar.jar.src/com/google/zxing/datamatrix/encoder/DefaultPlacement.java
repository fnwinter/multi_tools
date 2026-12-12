package com.google.zxing.datamatrix.encoder;

import java.util.Arrays;

public class DefaultPlacement {
  private final byte[] bits;
  
  private final CharSequence codewords;
  
  private final int numcols;
  
  private final int numrows;
  
  public DefaultPlacement(CharSequence paramCharSequence, int paramInt1, int paramInt2) {
    this.codewords = paramCharSequence;
    this.numcols = paramInt1;
    this.numrows = paramInt2;
    byte[] arrayOfByte = new byte[paramInt1 * paramInt2];
    this.bits = arrayOfByte;
    Arrays.fill(arrayOfByte, (byte)-1);
  }
  
  private void corner1(int paramInt) {
    module(this.numrows - 1, 0, paramInt, 1);
    module(this.numrows - 1, 1, paramInt, 2);
    module(this.numrows - 1, 2, paramInt, 3);
    module(0, this.numcols - 2, paramInt, 4);
    module(0, this.numcols - 1, paramInt, 5);
    module(1, this.numcols - 1, paramInt, 6);
    module(2, this.numcols - 1, paramInt, 7);
    module(3, this.numcols - 1, paramInt, 8);
  }
  
  private void corner2(int paramInt) {
    module(this.numrows - 3, 0, paramInt, 1);
    module(this.numrows - 2, 0, paramInt, 2);
    module(this.numrows - 1, 0, paramInt, 3);
    module(0, this.numcols - 4, paramInt, 4);
    module(0, this.numcols - 3, paramInt, 5);
    module(0, this.numcols - 2, paramInt, 6);
    module(0, this.numcols - 1, paramInt, 7);
    module(1, this.numcols - 1, paramInt, 8);
  }
  
  private void corner3(int paramInt) {
    module(this.numrows - 3, 0, paramInt, 1);
    module(this.numrows - 2, 0, paramInt, 2);
    module(this.numrows - 1, 0, paramInt, 3);
    module(0, this.numcols - 2, paramInt, 4);
    module(0, this.numcols - 1, paramInt, 5);
    module(1, this.numcols - 1, paramInt, 6);
    module(2, this.numcols - 1, paramInt, 7);
    module(3, this.numcols - 1, paramInt, 8);
  }
  
  private void corner4(int paramInt) {
    module(this.numrows - 1, 0, paramInt, 1);
    module(this.numrows - 1, this.numcols - 1, paramInt, 2);
    module(0, this.numcols - 3, paramInt, 3);
    module(0, this.numcols - 2, paramInt, 4);
    module(0, this.numcols - 1, paramInt, 5);
    module(1, this.numcols - 3, paramInt, 6);
    module(1, this.numcols - 2, paramInt, 7);
    module(1, this.numcols - 1, paramInt, 8);
  }
  
  private void module(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    int j = paramInt1;
    int i = paramInt2;
    if (paramInt1 < 0) {
      i = this.numrows;
      j = paramInt1 + i;
      i = paramInt2 + 4 - (i + 4) % 8;
    } 
    paramInt2 = j;
    paramInt1 = i;
    if (i < 0) {
      paramInt2 = this.numcols;
      paramInt1 = i + paramInt2;
      paramInt2 = j + 4 - (paramInt2 + 4) % 8;
    } 
    paramInt3 = this.codewords.charAt(paramInt3);
    boolean bool = true;
    if ((paramInt3 & 1 << 8 - paramInt4) == 0)
      bool = false; 
    setBit(paramInt1, paramInt2, bool);
  }
  
  private boolean noBit(int paramInt1, int paramInt2) {
    boolean bool;
    if (this.bits[paramInt2 * this.numcols + paramInt1] < 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private void setBit(int paramInt1, int paramInt2, boolean paramBoolean) {
    this.bits[paramInt2 * this.numcols + paramInt1] = (byte)paramBoolean;
  }
  
  private void utah(int paramInt1, int paramInt2, int paramInt3) {
    int k = paramInt1 - 2;
    int i = paramInt2 - 2;
    module(k, i, paramInt3, 1);
    int j = paramInt2 - 1;
    module(k, j, paramInt3, 2);
    k = paramInt1 - 1;
    module(k, i, paramInt3, 3);
    module(k, j, paramInt3, 4);
    module(k, paramInt2, paramInt3, 5);
    module(paramInt1, i, paramInt3, 6);
    module(paramInt1, j, paramInt3, 7);
    module(paramInt1, paramInt2, paramInt3, 8);
  }
  
  public final boolean getBit(int paramInt1, int paramInt2) {
    paramInt1 = this.bits[paramInt2 * this.numcols + paramInt1];
    boolean bool = true;
    if (paramInt1 != 1)
      bool = false; 
    return bool;
  }
  
  final byte[] getBits() {
    return this.bits;
  }
  
  final int getNumcols() {
    return this.numcols;
  }
  
  final int getNumrows() {
    return this.numrows;
  }
  
  public final void place() {
    int j = 0;
    int k = 0;
    int i = 4;
    while (true) {
      int i2;
      int n = k;
      if (i == this.numrows) {
        n = k;
        if (!j) {
          corner1(k);
          n = k + 1;
        } 
      } 
      int m = n;
      if (i == this.numrows - 2) {
        m = n;
        if (!j) {
          m = n;
          if (this.numcols % 4 != 0) {
            corner2(n);
            m = n + 1;
          } 
        } 
      } 
      k = m;
      if (i == this.numrows - 2) {
        k = m;
        if (!j) {
          k = m;
          if (this.numcols % 8 == 4) {
            corner3(m);
            k = m + 1;
          } 
        } 
      } 
      n = j;
      m = k;
      int i1 = i;
      if (i == this.numrows + 4) {
        n = j;
        m = k;
        i1 = i;
        if (j == 2) {
          n = j;
          m = k;
          i1 = i;
          if (this.numcols % 8 == 0) {
            corner4(k);
            m = k + 1;
            i1 = i;
            n = j;
          } 
        } 
      } 
      while (true) {
        i = m;
        if (i1 < this.numrows) {
          i = m;
          if (n >= 0) {
            i = m;
            if (noBit(n, i1)) {
              utah(i1, n, m);
              i = m + 1;
            } 
          } 
        } 
        m = i1 - 2;
        j = n + 2;
        if (m < 0 || j >= this.numcols)
          break; 
        i1 = m;
        n = j;
        m = i;
      } 
      j = i1 - 1;
      m = n + 5;
      k = i;
      i = m;
      while (true) {
        m = k;
        if (j >= 0) {
          m = k;
          if (i < this.numcols) {
            m = k;
            if (noBit(i, j)) {
              utah(j, i, k);
              m = k + 1;
            } 
          } 
        } 
        n = j + 2;
        k = i - 2;
        i2 = this.numrows;
        if (n >= i2 || k < 0)
          break; 
        j = n;
        i = k;
        k = m;
      } 
      n = j + 5;
      i1 = i - 1;
      j = i1;
      k = m;
      i = n;
      if (n >= i2) {
        int i3 = this.numcols;
        j = i1;
        k = m;
        i = n;
        if (i1 >= i3) {
          if (noBit(i3 - 1, i2 - 1)) {
            setBit(this.numcols - 1, this.numrows - 1, true);
            setBit(this.numcols - 2, this.numrows - 2, true);
          } 
          return;
        } 
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\encoder\DefaultPlacement.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */