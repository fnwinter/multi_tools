package com.google.zxing.pdf417.decoder.ec;

final class ModulusPoly {
  private final int[] coefficients;
  
  private final ModulusGF field;
  
  ModulusPoly(ModulusGF paramModulusGF, int[] paramArrayOfint) {
    if (paramArrayOfint.length != 0) {
      this.field = paramModulusGF;
      int i = paramArrayOfint.length;
      byte b = 1;
      if (i > 1 && paramArrayOfint[0] == 0) {
        while (b < i && paramArrayOfint[b] == 0)
          b++; 
        if (b == i) {
          this.coefficients = new int[] { 0 };
        } else {
          int[] arrayOfInt = new int[i - b];
          this.coefficients = arrayOfInt;
          System.arraycopy(paramArrayOfint, b, arrayOfInt, 0, arrayOfInt.length);
        } 
      } else {
        this.coefficients = paramArrayOfint;
      } 
      return;
    } 
    throw new IllegalArgumentException();
  }
  
  ModulusPoly add(ModulusPoly paramModulusPoly) {
    if (this.field.equals(paramModulusPoly.field)) {
      int[] arrayOfInt2;
      if (isZero())
        return paramModulusPoly; 
      if (paramModulusPoly.isZero())
        return this; 
      int[] arrayOfInt3 = this.coefficients;
      int[] arrayOfInt1 = paramModulusPoly.coefficients;
      if (arrayOfInt3.length > arrayOfInt1.length) {
        arrayOfInt2 = arrayOfInt3;
      } else {
        arrayOfInt2 = arrayOfInt1;
        arrayOfInt1 = arrayOfInt3;
      } 
      arrayOfInt3 = new int[arrayOfInt2.length];
      int j = arrayOfInt2.length - arrayOfInt1.length;
      System.arraycopy(arrayOfInt2, 0, arrayOfInt3, 0, j);
      for (int i = j; i < arrayOfInt2.length; i++)
        arrayOfInt3[i] = this.field.add(arrayOfInt1[i - j], arrayOfInt2[i]); 
      return new ModulusPoly(this.field, arrayOfInt3);
    } 
    throw new IllegalArgumentException("ModulusPolys do not have same ModulusGF field");
  }
  
  int evaluateAt(int paramInt) {
    int i = 0;
    if (paramInt == 0)
      return getCoefficient(0); 
    int j = 1;
    if (paramInt == 1) {
      int[] arrayOfInt1 = this.coefficients;
      j = arrayOfInt1.length;
      paramInt = 0;
      while (i < j) {
        int n = arrayOfInt1[i];
        paramInt = this.field.add(paramInt, n);
        i++;
      } 
      return paramInt;
    } 
    int[] arrayOfInt = this.coefficients;
    int k = arrayOfInt[0];
    int m = arrayOfInt.length;
    i = j;
    j = k;
    while (i < m) {
      ModulusGF modulusGF = this.field;
      j = modulusGF.add(modulusGF.multiply(paramInt, j), this.coefficients[i]);
      i++;
    } 
    return j;
  }
  
  int getCoefficient(int paramInt) {
    int[] arrayOfInt = this.coefficients;
    return arrayOfInt[arrayOfInt.length - 1 - paramInt];
  }
  
  int[] getCoefficients() {
    return this.coefficients;
  }
  
  int getDegree() {
    return this.coefficients.length - 1;
  }
  
  boolean isZero() {
    int[] arrayOfInt = this.coefficients;
    boolean bool = false;
    if (arrayOfInt[0] == 0)
      bool = true; 
    return bool;
  }
  
  ModulusPoly multiply(int paramInt) {
    if (paramInt == 0)
      return this.field.getZero(); 
    if (paramInt == 1)
      return this; 
    int i = this.coefficients.length;
    int[] arrayOfInt = new int[i];
    for (byte b = 0; b < i; b++)
      arrayOfInt[b] = this.field.multiply(this.coefficients[b], paramInt); 
    return new ModulusPoly(this.field, arrayOfInt);
  }
  
  ModulusPoly multiply(ModulusPoly paramModulusPoly) {
    if (this.field.equals(paramModulusPoly.field)) {
      if (isZero() || paramModulusPoly.isZero())
        return this.field.getZero(); 
      int[] arrayOfInt2 = this.coefficients;
      int j = arrayOfInt2.length;
      int[] arrayOfInt1 = paramModulusPoly.coefficients;
      int i = arrayOfInt1.length;
      int[] arrayOfInt3 = new int[j + i - 1];
      for (byte b = 0; b < j; b++) {
        int k = arrayOfInt2[b];
        for (byte b1 = 0; b1 < i; b1++) {
          int m = b + b1;
          ModulusGF modulusGF = this.field;
          arrayOfInt3[m] = modulusGF.add(arrayOfInt3[m], modulusGF.multiply(k, arrayOfInt1[b1]));
        } 
      } 
      return new ModulusPoly(this.field, arrayOfInt3);
    } 
    throw new IllegalArgumentException("ModulusPolys do not have same ModulusGF field");
  }
  
  ModulusPoly multiplyByMonomial(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0) {
      if (paramInt2 == 0)
        return this.field.getZero(); 
      int i = this.coefficients.length;
      int[] arrayOfInt = new int[paramInt1 + i];
      for (paramInt1 = 0; paramInt1 < i; paramInt1++)
        arrayOfInt[paramInt1] = this.field.multiply(this.coefficients[paramInt1], paramInt2); 
      return new ModulusPoly(this.field, arrayOfInt);
    } 
    throw new IllegalArgumentException();
  }
  
  ModulusPoly negative() {
    int i = this.coefficients.length;
    int[] arrayOfInt = new int[i];
    for (byte b = 0; b < i; b++)
      arrayOfInt[b] = this.field.subtract(0, this.coefficients[b]); 
    return new ModulusPoly(this.field, arrayOfInt);
  }
  
  ModulusPoly subtract(ModulusPoly paramModulusPoly) {
    if (this.field.equals(paramModulusPoly.field))
      return paramModulusPoly.isZero() ? this : add(paramModulusPoly.negative()); 
    throw new IllegalArgumentException("ModulusPolys do not have same ModulusGF field");
  }
  
  public String toString() {
    StringBuilder stringBuilder = new StringBuilder(getDegree() * 8);
    for (int i = getDegree(); i >= 0; i--) {
      int j = getCoefficient(i);
      if (j != 0) {
        int k;
        if (j < 0) {
          stringBuilder.append(" - ");
          k = -j;
        } else {
          k = j;
          if (stringBuilder.length() > 0) {
            stringBuilder.append(" + ");
            k = j;
          } 
        } 
        if (i == 0 || k != 1)
          stringBuilder.append(k); 
        if (i != 0)
          if (i == 1) {
            stringBuilder.append('x');
          } else {
            stringBuilder.append("x^");
            stringBuilder.append(i);
          }  
      } 
    } 
    return stringBuilder.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\ec\ModulusPoly.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */