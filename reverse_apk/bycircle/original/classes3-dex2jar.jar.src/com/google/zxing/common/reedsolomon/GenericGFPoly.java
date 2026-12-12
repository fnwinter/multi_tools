package com.google.zxing.common.reedsolomon;

final class GenericGFPoly {
  private final int[] coefficients;
  
  private final GenericGF field;
  
  GenericGFPoly(GenericGF paramGenericGF, int[] paramArrayOfint) {
    if (paramArrayOfint.length != 0) {
      this.field = paramGenericGF;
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
  
  GenericGFPoly addOrSubtract(GenericGFPoly paramGenericGFPoly) {
    if (this.field.equals(paramGenericGFPoly.field)) {
      int[] arrayOfInt3;
      if (isZero())
        return paramGenericGFPoly; 
      if (paramGenericGFPoly.isZero())
        return this; 
      int[] arrayOfInt2 = this.coefficients;
      int[] arrayOfInt1 = paramGenericGFPoly.coefficients;
      if (arrayOfInt2.length > arrayOfInt1.length) {
        arrayOfInt3 = arrayOfInt1;
      } else {
        arrayOfInt3 = arrayOfInt2;
        arrayOfInt2 = arrayOfInt1;
      } 
      arrayOfInt1 = new int[arrayOfInt2.length];
      int j = arrayOfInt2.length - arrayOfInt3.length;
      System.arraycopy(arrayOfInt2, 0, arrayOfInt1, 0, j);
      for (int i = j; i < arrayOfInt2.length; i++)
        arrayOfInt1[i] = GenericGF.addOrSubtract(arrayOfInt3[i - j], arrayOfInt2[i]); 
      return new GenericGFPoly(this.field, arrayOfInt1);
    } 
    throw new IllegalArgumentException("GenericGFPolys do not have same GenericGF field");
  }
  
  GenericGFPoly[] divide(GenericGFPoly paramGenericGFPoly) {
    if (this.field.equals(paramGenericGFPoly.field)) {
      if (!paramGenericGFPoly.isZero()) {
        GenericGFPoly genericGFPoly2 = this.field.getZero();
        int i = paramGenericGFPoly.getCoefficient(paramGenericGFPoly.getDegree());
        int j = this.field.inverse(i);
        GenericGFPoly genericGFPoly1;
        for (genericGFPoly1 = this; genericGFPoly1.getDegree() >= paramGenericGFPoly.getDegree() && !genericGFPoly1.isZero(); genericGFPoly1 = genericGFPoly1.addOrSubtract(genericGFPoly)) {
          i = genericGFPoly1.getDegree() - paramGenericGFPoly.getDegree();
          int k = this.field.multiply(genericGFPoly1.getCoefficient(genericGFPoly1.getDegree()), j);
          GenericGFPoly genericGFPoly = paramGenericGFPoly.multiplyByMonomial(i, k);
          genericGFPoly2 = genericGFPoly2.addOrSubtract(this.field.buildMonomial(i, k));
        } 
        return new GenericGFPoly[] { genericGFPoly2, genericGFPoly1 };
      } 
      throw new IllegalArgumentException("Divide by 0");
    } 
    throw new IllegalArgumentException("GenericGFPolys do not have same GenericGF field");
  }
  
  int evaluateAt(int paramInt) {
    byte b = 0;
    if (paramInt == 0)
      return getCoefficient(0); 
    boolean bool = true;
    if (paramInt == 1) {
      int[] arrayOfInt1 = this.coefficients;
      int k = arrayOfInt1.length;
      paramInt = 0;
      while (b < k) {
        paramInt = GenericGF.addOrSubtract(paramInt, arrayOfInt1[b]);
        b++;
      } 
      return paramInt;
    } 
    int[] arrayOfInt = this.coefficients;
    int i = arrayOfInt[0];
    int j = arrayOfInt.length;
    for (b = bool; b < j; b++)
      i = GenericGF.addOrSubtract(this.field.multiply(paramInt, i), this.coefficients[b]); 
    return i;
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
  
  GenericGFPoly multiply(int paramInt) {
    if (paramInt == 0)
      return this.field.getZero(); 
    if (paramInt == 1)
      return this; 
    int i = this.coefficients.length;
    int[] arrayOfInt = new int[i];
    for (byte b = 0; b < i; b++)
      arrayOfInt[b] = this.field.multiply(this.coefficients[b], paramInt); 
    return new GenericGFPoly(this.field, arrayOfInt);
  }
  
  GenericGFPoly multiply(GenericGFPoly paramGenericGFPoly) {
    if (this.field.equals(paramGenericGFPoly.field)) {
      if (isZero() || paramGenericGFPoly.isZero())
        return this.field.getZero(); 
      int[] arrayOfInt2 = this.coefficients;
      int j = arrayOfInt2.length;
      int[] arrayOfInt3 = paramGenericGFPoly.coefficients;
      int i = arrayOfInt3.length;
      int[] arrayOfInt1 = new int[j + i - 1];
      for (byte b = 0; b < j; b++) {
        int k = arrayOfInt2[b];
        for (byte b1 = 0; b1 < i; b1++) {
          int m = b + b1;
          arrayOfInt1[m] = GenericGF.addOrSubtract(arrayOfInt1[m], this.field.multiply(k, arrayOfInt3[b1]));
        } 
      } 
      return new GenericGFPoly(this.field, arrayOfInt1);
    } 
    throw new IllegalArgumentException("GenericGFPolys do not have same GenericGF field");
  }
  
  GenericGFPoly multiplyByMonomial(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0) {
      if (paramInt2 == 0)
        return this.field.getZero(); 
      int i = this.coefficients.length;
      int[] arrayOfInt = new int[paramInt1 + i];
      for (paramInt1 = 0; paramInt1 < i; paramInt1++)
        arrayOfInt[paramInt1] = this.field.multiply(this.coefficients[paramInt1], paramInt2); 
      return new GenericGFPoly(this.field, arrayOfInt);
    } 
    throw new IllegalArgumentException();
  }
  
  public String toString() {
    if (isZero())
      return "0"; 
    StringBuilder stringBuilder = new StringBuilder(getDegree() * 8);
    for (int i = getDegree(); i >= 0; i--) {
      int j = getCoefficient(i);
      if (j != 0) {
        int k;
        if (j < 0) {
          if (i == getDegree()) {
            stringBuilder.append("-");
          } else {
            stringBuilder.append(" - ");
          } 
          k = -j;
        } else {
          k = j;
          if (stringBuilder.length() > 0) {
            stringBuilder.append(" + ");
            k = j;
          } 
        } 
        if (i == 0 || k != 1) {
          k = this.field.log(k);
          if (k == 0) {
            stringBuilder.append('1');
          } else if (k == 1) {
            stringBuilder.append('a');
          } else {
            stringBuilder.append("a^");
            stringBuilder.append(k);
          } 
        } 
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\reedsolomon\GenericGFPoly.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */