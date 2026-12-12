package com.google.zxing.common;

import java.util.Arrays;

public final class BitArray implements Cloneable {
  private static final int[] EMPTY_BITS = new int[0];
  
  private static final float LOAD_FACTOR = 0.75F;
  
  private int[] bits;
  
  private int size;
  
  public BitArray() {
    this.size = 0;
    this.bits = EMPTY_BITS;
  }
  
  public BitArray(int paramInt) {
    this.size = paramInt;
    this.bits = makeArray(paramInt);
  }
  
  BitArray(int[] paramArrayOfint, int paramInt) {
    this.bits = paramArrayOfint;
    this.size = paramInt;
  }
  
  private void ensureCapacity(int paramInt) {
    if (paramInt > this.bits.length * 32) {
      int[] arrayOfInt2 = makeArray((int)Math.ceil((paramInt / 0.75F)));
      int[] arrayOfInt1 = this.bits;
      System.arraycopy(arrayOfInt1, 0, arrayOfInt2, 0, arrayOfInt1.length);
      this.bits = arrayOfInt2;
    } 
  }
  
  private static int[] makeArray(int paramInt) {
    return new int[(paramInt + 31) / 32];
  }
  
  public void appendBit(boolean paramBoolean) {
    ensureCapacity(this.size + 1);
    if (paramBoolean) {
      int[] arrayOfInt = this.bits;
      int j = this.size;
      int i = j / 32;
      arrayOfInt[i] = 1 << (j & 0x1F) | arrayOfInt[i];
    } 
    this.size++;
  }
  
  public void appendBitArray(BitArray paramBitArray) {
    int i = paramBitArray.size;
    ensureCapacity(this.size + i);
    for (byte b = 0; b < i; b++)
      appendBit(paramBitArray.get(b)); 
  }
  
  public void appendBits(int paramInt1, int paramInt2) {
    if (paramInt2 >= 0 && paramInt2 <= 32) {
      int i = this.size;
      ensureCapacity(i + paramInt2);
      while (--paramInt2 >= 0) {
        if ((1 << paramInt2 & paramInt1) != 0) {
          int[] arrayOfInt = this.bits;
          int j = i / 32;
          arrayOfInt[j] = arrayOfInt[j] | 1 << (i & 0x1F);
        } 
        i++;
        paramInt2--;
      } 
      this.size = i;
      return;
    } 
    throw new IllegalArgumentException("Num bits must be between 0 and 32");
  }
  
  public void clear() {
    int i = this.bits.length;
    for (byte b = 0; b < i; b++)
      this.bits[b] = 0; 
  }
  
  public BitArray clone() {
    return new BitArray((int[])this.bits.clone(), this.size);
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = paramObject instanceof BitArray;
    boolean bool1 = false;
    if (!bool)
      return false; 
    paramObject = paramObject;
    bool = bool1;
    if (this.size == ((BitArray)paramObject).size) {
      bool = bool1;
      if (Arrays.equals(this.bits, ((BitArray)paramObject).bits))
        bool = true; 
    } 
    return bool;
  }
  
  public void flip(int paramInt) {
    int[] arrayOfInt = this.bits;
    int i = paramInt / 32;
    arrayOfInt[i] = 1 << (paramInt & 0x1F) ^ arrayOfInt[i];
  }
  
  public boolean get(int paramInt) {
    int i = this.bits[paramInt / 32];
    boolean bool = true;
    if ((1 << (paramInt & 0x1F) & i) == 0)
      bool = false; 
    return bool;
  }
  
  public int[] getBitArray() {
    return this.bits;
  }
  
  public int getNextSet(int paramInt) {
    int i = this.size;
    if (paramInt >= i)
      return i; 
    i = paramInt / 32;
    int j = this.bits[i];
    for (paramInt = -(1 << (paramInt & 0x1F)) & j; paramInt == 0; paramInt = arrayOfInt[i]) {
      i++;
      int[] arrayOfInt = this.bits;
      if (i == arrayOfInt.length)
        return this.size; 
    } 
    return Math.min(i * 32 + Integer.numberOfTrailingZeros(paramInt), this.size);
  }
  
  public int getNextUnset(int paramInt) {
    int i = this.size;
    if (paramInt >= i)
      return i; 
    i = paramInt / 32;
    int j = this.bits[i];
    for (paramInt = -(1 << (paramInt & 0x1F)) & (j ^ 0xFFFFFFFF); paramInt == 0; paramInt = arrayOfInt[i] ^ 0xFFFFFFFF) {
      i++;
      int[] arrayOfInt = this.bits;
      if (i == arrayOfInt.length)
        return this.size; 
    } 
    return Math.min(i * 32 + Integer.numberOfTrailingZeros(paramInt), this.size);
  }
  
  public int getSize() {
    return this.size;
  }
  
  public int getSizeInBytes() {
    return (this.size + 7) / 8;
  }
  
  public int hashCode() {
    return this.size * 31 + Arrays.hashCode(this.bits);
  }
  
  public boolean isRange(int paramInt1, int paramInt2, boolean paramBoolean) {
    if (paramInt2 >= paramInt1 && paramInt1 >= 0 && paramInt2 <= this.size) {
      if (paramInt2 == paramInt1)
        return true; 
      int k = paramInt2 - 1;
      int j = paramInt1 / 32;
      int m = k / 32;
      for (int i = j; i <= m; i++) {
        int n = 31;
        if (i > j) {
          paramInt2 = 0;
        } else {
          paramInt2 = paramInt1 & 0x1F;
        } 
        if (i >= m)
          n = 0x1F & k; 
        n = (2 << n) - (1 << paramInt2);
        int i1 = this.bits[i];
        if (paramBoolean) {
          paramInt2 = n;
        } else {
          paramInt2 = 0;
        } 
        if ((i1 & n) != paramInt2)
          return false; 
      } 
      return true;
    } 
    throw new IllegalArgumentException();
  }
  
  public void reverse() {
    int[] arrayOfInt = new int[this.bits.length];
    int i = this.size;
    int k = 1;
    int m = (i - 1) / 32;
    int n = m + 1;
    for (i = 0; i < n; i++)
      arrayOfInt[m - i] = Integer.reverse(this.bits[i]); 
    int j = this.size;
    i = n * 32;
    if (j != i) {
      int i1 = i - j;
      j = arrayOfInt[0] >>> i1;
      for (i = k; i < n; i++) {
        k = arrayOfInt[i];
        arrayOfInt[i - 1] = j | k << 32 - i1;
        j = k >>> i1;
      } 
      arrayOfInt[m] = j;
    } 
    this.bits = arrayOfInt;
  }
  
  public void set(int paramInt) {
    int[] arrayOfInt = this.bits;
    int i = paramInt / 32;
    arrayOfInt[i] = 1 << (paramInt & 0x1F) | arrayOfInt[i];
  }
  
  public void setBulk(int paramInt1, int paramInt2) {
    this.bits[paramInt1 / 32] = paramInt2;
  }
  
  public void setRange(int paramInt1, int paramInt2) {
    if (paramInt2 >= paramInt1 && paramInt1 >= 0 && paramInt2 <= this.size) {
      if (paramInt2 == paramInt1)
        return; 
      int j = paramInt2 - 1;
      int i = paramInt1 / 32;
      int k = j / 32;
      for (paramInt2 = i; paramInt2 <= k; paramInt2++) {
        int m;
        int n = 31;
        if (paramInt2 > i) {
          m = 0;
        } else {
          m = paramInt1 & 0x1F;
        } 
        if (paramInt2 >= k)
          n = 0x1F & j; 
        int[] arrayOfInt = this.bits;
        arrayOfInt[paramInt2] = (2 << n) - (1 << m) | arrayOfInt[paramInt2];
      } 
      return;
    } 
    throw new IllegalArgumentException();
  }
  
  public void toBytes(int paramInt1, byte[] paramArrayOfbyte, int paramInt2, int paramInt3) {
    int j = 0;
    int i = paramInt1;
    for (paramInt1 = j; paramInt1 < paramInt3; paramInt1++) {
      byte b = 0;
      int k;
      for (k = 0; b < 8; k = j) {
        j = k;
        if (get(i))
          j = k | 1 << 7 - b; 
        i++;
        b++;
      } 
      paramArrayOfbyte[paramInt2 + paramInt1] = (byte)k;
    } 
  }
  
  public String toString() {
    int i = this.size;
    StringBuilder stringBuilder = new StringBuilder(i + i / 8 + 1);
    for (i = 0; i < this.size; i++) {
      byte b;
      if ((i & 0x7) == 0)
        stringBuilder.append(' '); 
      if (get(i)) {
        b = 88;
      } else {
        b = 46;
      } 
      stringBuilder.append(b);
    } 
    return stringBuilder.toString();
  }
  
  public void xor(BitArray paramBitArray) {
    if (this.size == paramBitArray.size) {
      byte b = 0;
      while (true) {
        int[] arrayOfInt = this.bits;
        if (b < arrayOfInt.length) {
          arrayOfInt[b] = arrayOfInt[b] ^ paramBitArray.bits[b];
          b++;
          continue;
        } 
        break;
      } 
      return;
    } 
    throw new IllegalArgumentException("Sizes don't match");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\BitArray.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */