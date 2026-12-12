package com.google.zxing.common;

import java.util.Arrays;

public final class BitMatrix implements Cloneable {
  private int[] bits;
  
  private int height;
  
  private int rowSize;
  
  private int width;
  
  public BitMatrix(int paramInt) {
    this(paramInt, paramInt);
  }
  
  public BitMatrix(int paramInt1, int paramInt2) {
    if (paramInt1 >= 1 && paramInt2 >= 1) {
      this.width = paramInt1;
      this.height = paramInt2;
      paramInt1 = (paramInt1 + 31) / 32;
      this.rowSize = paramInt1;
      this.bits = new int[paramInt1 * paramInt2];
      return;
    } 
    throw new IllegalArgumentException("Both dimensions must be greater than 0");
  }
  
  private BitMatrix(int paramInt1, int paramInt2, int paramInt3, int[] paramArrayOfint) {
    this.width = paramInt1;
    this.height = paramInt2;
    this.rowSize = paramInt3;
    this.bits = paramArrayOfint;
  }
  
  private String buildToString(String paramString1, String paramString2, String paramString3) {
    StringBuilder stringBuilder = new StringBuilder(this.height * (this.width + 1));
    for (byte b = 0; b < this.height; b++) {
      for (byte b1 = 0; b1 < this.width; b1++) {
        String str;
        if (get(b1, b)) {
          str = paramString1;
        } else {
          str = paramString2;
        } 
        stringBuilder.append(str);
      } 
      stringBuilder.append(paramString3);
    } 
    return stringBuilder.toString();
  }
  
  public static BitMatrix parse(String paramString1, String paramString2, String paramString3) {
    if (paramString1 != null) {
      boolean[] arrayOfBoolean = new boolean[paramString1.length()];
      boolean bool = false;
      int i = -1;
      int i1 = 0;
      int m = 0;
      int j = m;
      int k = j;
      int n = j;
      j = m;
      m = i1;
      while (m < paramString1.length()) {
        if (paramString1.charAt(m) == '\n' || paramString1.charAt(m) == '\r') {
          i1 = n;
          int i2 = i;
          int i3 = k;
          if (j > n) {
            if (i == -1) {
              i = j - n;
            } else if (j - n != i) {
              throw new IllegalArgumentException("row lengths do not match");
            } 
            i3 = k + 1;
            i1 = j;
            i2 = i;
          } 
          m++;
          n = i1;
          i = i2;
          k = i3;
          continue;
        } 
        if (paramString1.startsWith(paramString2, m)) {
          m += paramString2.length();
          arrayOfBoolean[j] = true;
        } else if (paramString1.startsWith(paramString3, m)) {
          m += paramString3.length();
          arrayOfBoolean[j] = false;
        } else {
          throw new IllegalArgumentException("illegal character encountered: " + paramString1.substring(m));
        } 
        j++;
      } 
      m = i;
      i1 = k;
      if (j > n) {
        if (i == -1) {
          i = j - n;
        } else if (j - n != i) {
          throw new IllegalArgumentException("row lengths do not match");
        } 
        i1 = k + 1;
        m = i;
      } 
      BitMatrix bitMatrix = new BitMatrix(m, i1);
      for (i = bool; i < j; i++) {
        if (arrayOfBoolean[i])
          bitMatrix.set(i % m, i / m); 
      } 
      return bitMatrix;
    } 
    throw new IllegalArgumentException();
  }
  
  public static BitMatrix parse(boolean[][] paramArrayOfboolean) {
    int j = paramArrayOfboolean.length;
    int i = (paramArrayOfboolean[0]).length;
    BitMatrix bitMatrix = new BitMatrix(i, j);
    for (byte b = 0; b < j; b++) {
      boolean[] arrayOfBoolean = paramArrayOfboolean[b];
      for (byte b1 = 0; b1 < i; b1++) {
        if (arrayOfBoolean[b1])
          bitMatrix.set(b1, b); 
      } 
    } 
    return bitMatrix;
  }
  
  public void clear() {
    int i = this.bits.length;
    for (byte b = 0; b < i; b++)
      this.bits[b] = 0; 
  }
  
  public BitMatrix clone() {
    return new BitMatrix(this.width, this.height, this.rowSize, (int[])this.bits.clone());
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof BitMatrix;
    boolean bool1 = false;
    if (!bool)
      return false; 
    paramObject = paramObject;
    bool = bool1;
    if (this.width == ((BitMatrix)paramObject).width) {
      bool = bool1;
      if (this.height == ((BitMatrix)paramObject).height) {
        bool = bool1;
        if (this.rowSize == ((BitMatrix)paramObject).rowSize) {
          bool = bool1;
          if (Arrays.equals(this.bits, ((BitMatrix)paramObject).bits))
            bool = true; 
        } 
      } 
    } 
    return bool;
  }
  
  public void flip() {
    int i = this.bits.length;
    for (byte b = 0; b < i; b++) {
      int[] arrayOfInt = this.bits;
      arrayOfInt[b] = arrayOfInt[b] ^ 0xFFFFFFFF;
    } 
  }
  
  public void flip(int paramInt1, int paramInt2) {
    paramInt2 = paramInt2 * this.rowSize + paramInt1 / 32;
    int[] arrayOfInt = this.bits;
    arrayOfInt[paramInt2] = 1 << (paramInt1 & 0x1F) ^ arrayOfInt[paramInt2];
  }
  
  public boolean get(int paramInt1, int paramInt2) {
    int j = this.rowSize;
    int i = paramInt1 / 32;
    paramInt2 = this.bits[paramInt2 * j + i];
    boolean bool = true;
    if ((paramInt2 >>> (paramInt1 & 0x1F) & 0x1) == 0)
      bool = false; 
    return bool;
  }
  
  public int[] getBottomRightOnBit() {
    int i;
    for (i = this.bits.length - 1; i >= 0 && this.bits[i] == 0; i--);
    if (i < 0)
      return null; 
    int j = this.rowSize;
    int m = i / j;
    int k = this.bits[i];
    byte b;
    for (b = 31; k >>> b == 0; b--);
    return new int[] { i % j * 32 + b, m };
  }
  
  public int[] getEnclosingRectangle() {
    int i = this.width;
    int j = this.height;
    int m = -1;
    int k = -1;
    byte b = 0;
    while (b < this.height) {
      byte b1 = 0;
      while (true) {
        int n = this.rowSize;
        if (b1 < n) {
          int i5 = this.bits[n * b + b1];
          int i3 = i;
          int i4 = j;
          int i2 = m;
          int i1 = k;
          if (i5 != 0) {
            n = j;
            if (b < j)
              n = b; 
            j = k;
            if (b > k)
              j = b; 
            int i6 = b1 * 32;
            k = i;
            if (i6 < i) {
              for (k = 0; i5 << 31 - k == 0; k++);
              i1 = k + i6;
              k = i;
              if (i1 < i)
                k = i1; 
            } 
            i3 = k;
            i4 = n;
            i2 = m;
            i1 = j;
            if (i6 + 31 > m) {
              for (i = 31; i5 >>> i == 0; i--);
              i = i6 + i;
              i3 = k;
              i4 = n;
              i2 = m;
              i1 = j;
              if (i > m) {
                i2 = i;
                i1 = j;
                i4 = n;
                i3 = k;
              } 
            } 
          } 
          b1++;
          i = i3;
          j = i4;
          m = i2;
          k = i1;
          continue;
        } 
        b++;
      } 
    } 
    return (m < i || k < j) ? null : new int[] { i, j, m - i + 1, k - j + 1 };
  }
  
  public int getHeight() {
    return this.height;
  }
  
  public BitArray getRow(int paramInt, BitArray paramBitArray) {
    if (paramBitArray == null || paramBitArray.getSize() < this.width) {
      paramBitArray = new BitArray(this.width);
    } else {
      paramBitArray.clear();
    } 
    int i = this.rowSize;
    for (byte b = 0; b < this.rowSize; b++)
      paramBitArray.setBulk(b * 32, this.bits[paramInt * i + b]); 
    return paramBitArray;
  }
  
  public int getRowSize() {
    return this.rowSize;
  }
  
  public int[] getTopLeftOnBit() {
    int[] arrayOfInt;
    byte b2 = 0;
    byte b1 = 0;
    while (true) {
      arrayOfInt = this.bits;
      if (b1 < arrayOfInt.length && arrayOfInt[b1] == 0) {
        b1++;
        continue;
      } 
      break;
    } 
    if (b1 == arrayOfInt.length)
      return null; 
    int j = this.rowSize;
    int i = b1 / j;
    int k = arrayOfInt[b1];
    while (k << 31 - b2 == 0)
      b2++; 
    return new int[] { b1 % j * 32 + b2, i };
  }
  
  public int getWidth() {
    return this.width;
  }
  
  public int hashCode() {
    int i = this.width;
    return (((i * 31 + i) * 31 + this.height) * 31 + this.rowSize) * 31 + Arrays.hashCode(this.bits);
  }
  
  public void rotate(int paramInt) {
    paramInt %= 360;
    if (paramInt != 0) {
      if (paramInt != 90) {
        if (paramInt != 180) {
          if (paramInt == 270) {
            rotate90();
            rotate180();
            return;
          } 
          throw new IllegalArgumentException("degrees must be a multiple of 0, 90, 180, or 270");
        } 
        rotate180();
        return;
      } 
      rotate90();
    } 
  }
  
  public void rotate180() {
    BitArray bitArray2 = new BitArray(this.width);
    BitArray bitArray1 = new BitArray(this.width);
    int i = (this.height + 1) / 2;
    for (byte b = 0; b < i; b++) {
      bitArray2 = getRow(b, bitArray2);
      int j = this.height - 1 - b;
      bitArray1 = getRow(j, bitArray1);
      bitArray2.reverse();
      bitArray1.reverse();
      setRow(b, bitArray1);
      setRow(j, bitArray2);
    } 
  }
  
  public void rotate90() {
    int k = this.height;
    int i = this.width;
    int j = (k + 31) / 32;
    int[] arrayOfInt = new int[j * i];
    for (byte b = 0; b < this.height; b++) {
      for (byte b1 = 0; b1 < this.width; b1++) {
        int m = this.rowSize;
        int n = b1 / 32;
        if ((this.bits[m * b + n] >>> (b1 & 0x1F) & 0x1) != 0) {
          m = (i - 1 - b1) * j + b / 32;
          arrayOfInt[m] = 1 << (b & 0x1F) | arrayOfInt[m];
        } 
      } 
    } 
    this.width = k;
    this.height = i;
    this.rowSize = j;
    this.bits = arrayOfInt;
  }
  
  public void set(int paramInt1, int paramInt2) {
    paramInt2 = paramInt2 * this.rowSize + paramInt1 / 32;
    int[] arrayOfInt = this.bits;
    arrayOfInt[paramInt2] = 1 << (paramInt1 & 0x1F) | arrayOfInt[paramInt2];
  }
  
  public void setRegion(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    if (paramInt2 >= 0 && paramInt1 >= 0) {
      if (paramInt4 >= 1 && paramInt3 >= 1) {
        int i = paramInt3 + paramInt1;
        paramInt4 += paramInt2;
        if (paramInt4 <= this.height && i <= this.width) {
          while (paramInt2 < paramInt4) {
            int j = this.rowSize;
            for (paramInt3 = paramInt1; paramInt3 < i; paramInt3++) {
              int[] arrayOfInt = this.bits;
              int k = paramInt3 / 32 + j * paramInt2;
              arrayOfInt[k] = arrayOfInt[k] | 1 << (paramInt3 & 0x1F);
            } 
            paramInt2++;
          } 
          return;
        } 
        throw new IllegalArgumentException("The region must fit inside the matrix");
      } 
      throw new IllegalArgumentException("Height and width must be at least 1");
    } 
    throw new IllegalArgumentException("Left and top must be nonnegative");
  }
  
  public void setRow(int paramInt, BitArray paramBitArray) {
    int[] arrayOfInt1 = paramBitArray.getBitArray();
    int[] arrayOfInt2 = this.bits;
    int i = this.rowSize;
    System.arraycopy(arrayOfInt1, 0, arrayOfInt2, paramInt * i, i);
  }
  
  public String toString() {
    return toString("X ", "  ");
  }
  
  public String toString(String paramString1, String paramString2) {
    return buildToString(paramString1, paramString2, "\n");
  }
  
  @Deprecated
  public String toString(String paramString1, String paramString2, String paramString3) {
    return buildToString(paramString1, paramString2, paramString3);
  }
  
  public void unset(int paramInt1, int paramInt2) {
    paramInt2 = paramInt2 * this.rowSize + paramInt1 / 32;
    int[] arrayOfInt = this.bits;
    arrayOfInt[paramInt2] = (1 << (paramInt1 & 0x1F) ^ 0xFFFFFFFF) & arrayOfInt[paramInt2];
  }
  
  public void xor(BitMatrix paramBitMatrix) {
    if (this.width == paramBitMatrix.width && this.height == paramBitMatrix.height && this.rowSize == paramBitMatrix.rowSize) {
      BitArray bitArray = new BitArray(this.width);
      for (byte b = 0; b < this.height; b++) {
        int i = this.rowSize;
        int[] arrayOfInt = paramBitMatrix.getRow(b, bitArray).getBitArray();
        for (byte b1 = 0; b1 < this.rowSize; b1++) {
          int[] arrayOfInt1 = this.bits;
          int j = i * b + b1;
          arrayOfInt1[j] = arrayOfInt1[j] ^ arrayOfInt[b1];
        } 
      } 
      return;
    } 
    throw new IllegalArgumentException("input matrix dimensions do not match");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\BitMatrix.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */