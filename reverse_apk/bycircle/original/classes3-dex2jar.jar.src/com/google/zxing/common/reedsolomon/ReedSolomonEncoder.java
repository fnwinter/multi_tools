package com.google.zxing.common.reedsolomon;

import java.util.ArrayList;
import java.util.List;

public final class ReedSolomonEncoder {
  private final List<GenericGFPoly> cachedGenerators;
  
  private final GenericGF field;
  
  public ReedSolomonEncoder(GenericGF paramGenericGF) {
    this.field = paramGenericGF;
    ArrayList<GenericGFPoly> arrayList = new ArrayList();
    this.cachedGenerators = arrayList;
    arrayList.add(new GenericGFPoly(paramGenericGF, new int[] { 1 }));
  }
  
  private GenericGFPoly buildGenerator(int paramInt) {
    if (paramInt >= this.cachedGenerators.size()) {
      List<GenericGFPoly> list = this.cachedGenerators;
      GenericGFPoly genericGFPoly = list.get(list.size() - 1);
      for (int i = this.cachedGenerators.size(); i <= paramInt; i++) {
        GenericGF genericGF = this.field;
        genericGFPoly = genericGFPoly.multiply(new GenericGFPoly(genericGF, new int[] { 1, genericGF.exp(i - 1 + genericGF.getGeneratorBase()) }));
        this.cachedGenerators.add(genericGFPoly);
      } 
    } 
    return this.cachedGenerators.get(paramInt);
  }
  
  public void encode(int[] paramArrayOfint, int paramInt) {
    if (paramInt != 0) {
      int i = paramArrayOfint.length - paramInt;
      if (i > 0) {
        GenericGFPoly genericGFPoly = buildGenerator(paramInt);
        int[] arrayOfInt = new int[i];
        System.arraycopy(paramArrayOfint, 0, arrayOfInt, 0, i);
        arrayOfInt = (new GenericGFPoly(this.field, arrayOfInt)).multiplyByMonomial(paramInt, 1).divide(genericGFPoly)[1].getCoefficients();
        int j = paramInt - arrayOfInt.length;
        for (paramInt = 0; paramInt < j; paramInt++)
          paramArrayOfint[i + paramInt] = 0; 
        System.arraycopy(arrayOfInt, 0, paramArrayOfint, i + j, arrayOfInt.length);
        return;
      } 
      throw new IllegalArgumentException("No data bytes provided");
    } 
    throw new IllegalArgumentException("No error correction bytes");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\reedsolomon\ReedSolomonEncoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */