package com.google.zxing.pdf417.decoder.ec;

import com.google.zxing.ChecksumException;

public final class ErrorCorrection {
  private final ModulusGF field = ModulusGF.PDF417_GF;
  
  private int[] findErrorLocations(ModulusPoly paramModulusPoly) throws ChecksumException {
    int j = paramModulusPoly.getDegree();
    int[] arrayOfInt = new int[j];
    int i = 0;
    byte b = 1;
    while (b < this.field.getSize() && i < j) {
      int k = i;
      if (paramModulusPoly.evaluateAt(b) == 0) {
        arrayOfInt[i] = this.field.inverse(b);
        k = i + 1;
      } 
      b++;
      i = k;
    } 
    if (i == j)
      return arrayOfInt; 
    throw ChecksumException.getChecksumInstance();
  }
  
  private int[] findErrorMagnitudes(ModulusPoly paramModulusPoly1, ModulusPoly paramModulusPoly2, int[] paramArrayOfint) {
    int i = paramModulusPoly2.getDegree();
    byte b = 1;
    if (i < 1)
      return new int[0]; 
    int[] arrayOfInt2 = new int[i];
    while (b <= i) {
      arrayOfInt2[i - b] = this.field.multiply(b, paramModulusPoly2.getCoefficient(b));
      b++;
    } 
    ModulusPoly modulusPoly = new ModulusPoly(this.field, arrayOfInt2);
    i = paramArrayOfint.length;
    int[] arrayOfInt1 = new int[i];
    for (b = 0; b < i; b++) {
      int k = this.field.inverse(paramArrayOfint[b]);
      int j = this.field.subtract(0, paramModulusPoly1.evaluateAt(k));
      k = this.field.inverse(modulusPoly.evaluateAt(k));
      arrayOfInt1[b] = this.field.multiply(j, k);
    } 
    return arrayOfInt1;
  }
  
  private ModulusPoly[] runEuclideanAlgorithm(ModulusPoly paramModulusPoly1, ModulusPoly paramModulusPoly2, int paramInt) throws ChecksumException {
    ModulusPoly modulusPoly2 = paramModulusPoly1;
    ModulusPoly modulusPoly1 = paramModulusPoly2;
    if (paramModulusPoly1.getDegree() < paramModulusPoly2.getDegree()) {
      modulusPoly1 = paramModulusPoly1;
      modulusPoly2 = paramModulusPoly2;
    } 
    ModulusPoly modulusPoly3 = this.field.getZero();
    paramModulusPoly2 = this.field.getOne();
    paramModulusPoly1 = modulusPoly1;
    modulusPoly1 = modulusPoly2;
    modulusPoly2 = modulusPoly3;
    while (true) {
      modulusPoly3 = modulusPoly2;
      modulusPoly2 = modulusPoly1;
      modulusPoly1 = paramModulusPoly1;
      if (modulusPoly1.getDegree() >= paramInt / 2) {
        if (!modulusPoly1.isZero()) {
          ModulusPoly modulusPoly = this.field.getZero();
          int i = modulusPoly1.getCoefficient(modulusPoly1.getDegree());
          i = this.field.inverse(i);
          paramModulusPoly1 = modulusPoly2;
          modulusPoly2 = modulusPoly;
          while (paramModulusPoly1.getDegree() >= modulusPoly1.getDegree() && !paramModulusPoly1.isZero()) {
            int j = paramModulusPoly1.getDegree() - modulusPoly1.getDegree();
            int k = this.field.multiply(paramModulusPoly1.getCoefficient(paramModulusPoly1.getDegree()), i);
            modulusPoly2 = modulusPoly2.add(this.field.buildMonomial(j, k));
            paramModulusPoly1 = paramModulusPoly1.subtract(modulusPoly1.multiplyByMonomial(j, k));
          } 
          modulusPoly3 = modulusPoly2.multiply(paramModulusPoly2).subtract(modulusPoly3).negative();
          modulusPoly2 = paramModulusPoly2;
          paramModulusPoly2 = modulusPoly3;
          continue;
        } 
        throw ChecksumException.getChecksumInstance();
      } 
      paramInt = paramModulusPoly2.getCoefficient(0);
      if (paramInt != 0) {
        paramInt = this.field.inverse(paramInt);
        return new ModulusPoly[] { paramModulusPoly2.multiply(paramInt), modulusPoly1.multiply(paramInt) };
      } 
      throw ChecksumException.getChecksumInstance();
    } 
  }
  
  public int decode(int[] paramArrayOfint1, int paramInt, int[] paramArrayOfint2) throws ChecksumException {
    ModulusPoly modulusPoly2 = new ModulusPoly(this.field, paramArrayOfint1);
    int[] arrayOfInt3 = new int[paramInt];
    boolean bool = false;
    int i = paramInt;
    int j = 0;
    while (i > 0) {
      int k = modulusPoly2.evaluateAt(this.field.exp(i));
      arrayOfInt3[paramInt - i] = k;
      if (k != 0)
        j = 1; 
      i--;
    } 
    if (!j)
      return 0; 
    modulusPoly2 = this.field.getOne();
    if (paramArrayOfint2 != null) {
      j = paramArrayOfint2.length;
      for (i = 0; i < j; i++) {
        int k = paramArrayOfint2[i];
        k = this.field.exp(paramArrayOfint1.length - 1 - k);
        ModulusGF modulusGF = this.field;
        modulusPoly2 = modulusPoly2.multiply(new ModulusPoly(modulusGF, new int[] { modulusGF.subtract(0, k), 1 }));
      } 
    } 
    ModulusPoly modulusPoly1 = new ModulusPoly(this.field, arrayOfInt3);
    ModulusPoly[] arrayOfModulusPoly = runEuclideanAlgorithm(this.field.buildMonomial(paramInt, 1), modulusPoly1, paramInt);
    modulusPoly1 = arrayOfModulusPoly[0];
    ModulusPoly modulusPoly3 = arrayOfModulusPoly[1];
    int[] arrayOfInt2 = findErrorLocations(modulusPoly1);
    int[] arrayOfInt1 = findErrorMagnitudes(modulusPoly3, modulusPoly1, arrayOfInt2);
    paramInt = bool;
    while (paramInt < arrayOfInt2.length) {
      i = paramArrayOfint1.length - 1 - this.field.log(arrayOfInt2[paramInt]);
      if (i >= 0) {
        paramArrayOfint1[i] = this.field.subtract(paramArrayOfint1[i], arrayOfInt1[paramInt]);
        paramInt++;
        continue;
      } 
      throw ChecksumException.getChecksumInstance();
    } 
    return arrayOfInt2.length;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\ec\ErrorCorrection.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */