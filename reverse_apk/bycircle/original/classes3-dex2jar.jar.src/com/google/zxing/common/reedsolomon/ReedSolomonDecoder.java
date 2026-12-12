package com.google.zxing.common.reedsolomon;

public final class ReedSolomonDecoder {
  private final GenericGF field;
  
  public ReedSolomonDecoder(GenericGF paramGenericGF) {
    this.field = paramGenericGF;
  }
  
  private int[] findErrorLocations(GenericGFPoly paramGenericGFPoly) throws ReedSolomonException {
    int j = paramGenericGFPoly.getDegree();
    byte b = 1;
    if (j == 1)
      return new int[] { paramGenericGFPoly.getCoefficient(1) }; 
    int[] arrayOfInt = new int[j];
    int i;
    for (i = 0; b < this.field.getSize() && i < j; i = k) {
      int k = i;
      if (paramGenericGFPoly.evaluateAt(b) == 0) {
        arrayOfInt[i] = this.field.inverse(b);
        k = i + 1;
      } 
      b++;
    } 
    if (i == j)
      return arrayOfInt; 
    throw new ReedSolomonException("Error locator degree does not match number of roots");
  }
  
  private int[] findErrorMagnitudes(GenericGFPoly paramGenericGFPoly, int[] paramArrayOfint) {
    int i = paramArrayOfint.length;
    int[] arrayOfInt = new int[i];
    for (byte b = 0; b < i; b++) {
      int k = this.field.inverse(paramArrayOfint[b]);
      int j = 1;
      byte b1 = 0;
      while (b1 < i) {
        int m = j;
        if (b != b1) {
          m = this.field.multiply(paramArrayOfint[b1], k);
          if ((m & 0x1) == 0) {
            m |= 0x1;
          } else {
            m &= 0xFFFFFFFE;
          } 
          m = this.field.multiply(j, m);
        } 
        b1++;
        j = m;
      } 
      arrayOfInt[b] = this.field.multiply(paramGenericGFPoly.evaluateAt(k), this.field.inverse(j));
      if (this.field.getGeneratorBase() != 0)
        arrayOfInt[b] = this.field.multiply(arrayOfInt[b], k); 
    } 
    return arrayOfInt;
  }
  
  private GenericGFPoly[] runEuclideanAlgorithm(GenericGFPoly paramGenericGFPoly1, GenericGFPoly paramGenericGFPoly2, int paramInt) throws ReedSolomonException {
    GenericGFPoly genericGFPoly2 = paramGenericGFPoly1;
    GenericGFPoly genericGFPoly1 = paramGenericGFPoly2;
    if (paramGenericGFPoly1.getDegree() < paramGenericGFPoly2.getDegree()) {
      genericGFPoly1 = paramGenericGFPoly1;
      genericGFPoly2 = paramGenericGFPoly2;
    } 
    GenericGFPoly genericGFPoly3 = this.field.getZero();
    paramGenericGFPoly2 = this.field.getOne();
    paramGenericGFPoly1 = genericGFPoly1;
    genericGFPoly1 = genericGFPoly2;
    genericGFPoly2 = genericGFPoly3;
    while (true) {
      genericGFPoly3 = genericGFPoly2;
      genericGFPoly2 = genericGFPoly1;
      genericGFPoly1 = paramGenericGFPoly1;
      if (genericGFPoly1.getDegree() * 2 >= paramInt) {
        if (!genericGFPoly1.isZero()) {
          GenericGFPoly genericGFPoly = this.field.getZero();
          int i = genericGFPoly1.getCoefficient(genericGFPoly1.getDegree());
          i = this.field.inverse(i);
          paramGenericGFPoly1 = genericGFPoly2;
          genericGFPoly2 = genericGFPoly;
          while (paramGenericGFPoly1.getDegree() >= genericGFPoly1.getDegree() && !paramGenericGFPoly1.isZero()) {
            int j = paramGenericGFPoly1.getDegree() - genericGFPoly1.getDegree();
            int k = this.field.multiply(paramGenericGFPoly1.getCoefficient(paramGenericGFPoly1.getDegree()), i);
            genericGFPoly2 = genericGFPoly2.addOrSubtract(this.field.buildMonomial(j, k));
            paramGenericGFPoly1 = paramGenericGFPoly1.addOrSubtract(genericGFPoly1.multiplyByMonomial(j, k));
          } 
          genericGFPoly3 = genericGFPoly2.multiply(paramGenericGFPoly2).addOrSubtract(genericGFPoly3);
          if (paramGenericGFPoly1.getDegree() < genericGFPoly1.getDegree()) {
            genericGFPoly2 = paramGenericGFPoly2;
            paramGenericGFPoly2 = genericGFPoly3;
            continue;
          } 
          throw new IllegalStateException("Division algorithm failed to reduce polynomial? r: " + paramGenericGFPoly1 + ", rLast: " + genericGFPoly1);
        } 
        throw new ReedSolomonException("r_{i-1} was zero");
      } 
      paramInt = paramGenericGFPoly2.getCoefficient(0);
      if (paramInt != 0) {
        paramInt = this.field.inverse(paramInt);
        return new GenericGFPoly[] { paramGenericGFPoly2.multiply(paramInt), genericGFPoly1.multiply(paramInt) };
      } 
      throw new ReedSolomonException("sigmaTilde(0) was zero");
    } 
  }
  
  public void decode(int[] paramArrayOfint, int paramInt) throws ReedSolomonException {
    decodeWithECCount(paramArrayOfint, paramInt);
  }
  
  public int decodeWithECCount(int[] paramArrayOfint, int paramInt) throws ReedSolomonException {
    GenericGFPoly genericGFPoly3 = new GenericGFPoly(this.field, paramArrayOfint);
    int[] arrayOfInt3 = new int[paramInt];
    boolean bool2 = false;
    boolean bool1 = true;
    int i;
    for (i = 0; i < paramInt; i++) {
      GenericGF genericGF = this.field;
      int j = genericGFPoly3.evaluateAt(genericGF.exp(genericGF.getGeneratorBase() + i));
      arrayOfInt3[paramInt - 1 - i] = j;
      if (j != 0)
        bool1 = false; 
    } 
    if (bool1)
      return 0; 
    GenericGFPoly genericGFPoly1 = new GenericGFPoly(this.field, arrayOfInt3);
    GenericGFPoly[] arrayOfGenericGFPoly = runEuclideanAlgorithm(this.field.buildMonomial(paramInt, 1), genericGFPoly1, paramInt);
    genericGFPoly1 = arrayOfGenericGFPoly[0];
    GenericGFPoly genericGFPoly2 = arrayOfGenericGFPoly[1];
    int[] arrayOfInt1 = findErrorLocations(genericGFPoly1);
    int[] arrayOfInt2 = findErrorMagnitudes(genericGFPoly2, arrayOfInt1);
    paramInt = bool2;
    while (paramInt < arrayOfInt1.length) {
      i = paramArrayOfint.length - 1 - this.field.log(arrayOfInt1[paramInt]);
      if (i >= 0) {
        paramArrayOfint[i] = GenericGF.addOrSubtract(paramArrayOfint[i], arrayOfInt2[paramInt]);
        paramInt++;
        continue;
      } 
      throw new ReedSolomonException("Bad error location");
    } 
    return arrayOfInt1.length;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\reedsolomon\ReedSolomonDecoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */