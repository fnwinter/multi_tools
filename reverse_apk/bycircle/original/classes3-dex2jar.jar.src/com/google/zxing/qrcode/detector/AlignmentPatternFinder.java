package com.google.zxing.qrcode.detector;

import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPointCallback;
import com.google.zxing.common.BitMatrix;
import java.util.ArrayList;
import java.util.List;

final class AlignmentPatternFinder {
  private final int[] crossCheckStateCount;
  
  private final int height;
  
  private final BitMatrix image;
  
  private final float moduleSize;
  
  private final List<AlignmentPattern> possibleCenters;
  
  private final ResultPointCallback resultPointCallback;
  
  private final int startX;
  
  private final int startY;
  
  private final int width;
  
  AlignmentPatternFinder(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, int paramInt3, int paramInt4, float paramFloat, ResultPointCallback paramResultPointCallback) {
    this.image = paramBitMatrix;
    this.possibleCenters = new ArrayList<>(5);
    this.startX = paramInt1;
    this.startY = paramInt2;
    this.width = paramInt3;
    this.height = paramInt4;
    this.moduleSize = paramFloat;
    this.crossCheckStateCount = new int[3];
    this.resultPointCallback = paramResultPointCallback;
  }
  
  private static float centerFromEnd(int[] paramArrayOfint, int paramInt) {
    return (paramInt - paramArrayOfint[2]) - paramArrayOfint[1] / 2.0F;
  }
  
  private float crossCheckVertical(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    BitMatrix bitMatrix = this.image;
    int j = bitMatrix.getHeight();
    int[] arrayOfInt = this.crossCheckStateCount;
    arrayOfInt[0] = 0;
    arrayOfInt[1] = 0;
    arrayOfInt[2] = 0;
    int i = paramInt1;
    while (i >= 0 && bitMatrix.get(paramInt2, i)) {
      int k = arrayOfInt[1];
      if (k <= paramInt3) {
        arrayOfInt[1] = k + 1;
        i--;
      } 
    } 
    float f2 = Float.NaN;
    float f1 = f2;
    if (i >= 0)
      if (arrayOfInt[1] > paramInt3) {
        f1 = f2;
      } else {
        while (i >= 0 && !bitMatrix.get(paramInt2, i)) {
          int k = arrayOfInt[0];
          if (k <= paramInt3) {
            arrayOfInt[0] = k + 1;
            i--;
          } 
        } 
        if (arrayOfInt[0] > paramInt3)
          return Float.NaN; 
        while (++paramInt1 < j && bitMatrix.get(paramInt2, paramInt1)) {
          i = arrayOfInt[1];
          if (i <= paramInt3) {
            arrayOfInt[1] = i + 1;
            paramInt1++;
          } 
        } 
        f1 = f2;
        if (paramInt1 != j)
          if (arrayOfInt[1] > paramInt3) {
            f1 = f2;
          } else {
            while (paramInt1 < j && !bitMatrix.get(paramInt2, paramInt1)) {
              i = arrayOfInt[2];
              if (i <= paramInt3) {
                arrayOfInt[2] = i + 1;
                paramInt1++;
              } 
            } 
            paramInt2 = arrayOfInt[2];
            if (paramInt2 > paramInt3)
              return Float.NaN; 
            if (Math.abs(arrayOfInt[0] + arrayOfInt[1] + paramInt2 - paramInt4) * 5 >= paramInt4 * 2)
              return Float.NaN; 
            f1 = f2;
            if (foundPatternCross(arrayOfInt))
              f1 = centerFromEnd(arrayOfInt, paramInt1); 
          }  
      }  
    return f1;
  }
  
  private boolean foundPatternCross(int[] paramArrayOfint) {
    float f2 = this.moduleSize;
    float f1 = f2 / 2.0F;
    for (byte b = 0; b < 3; b++) {
      if (Math.abs(f2 - paramArrayOfint[b]) >= f1)
        return false; 
    } 
    return true;
  }
  
  private AlignmentPattern handlePossibleCenter(int[] paramArrayOfint, int paramInt1, int paramInt2) {
    int j = paramArrayOfint[0];
    int i = paramArrayOfint[1];
    int k = paramArrayOfint[2];
    float f2 = centerFromEnd(paramArrayOfint, paramInt2);
    float f1 = crossCheckVertical(paramInt1, (int)f2, paramArrayOfint[1] * 2, j + i + k);
    if (!Float.isNaN(f1)) {
      float f = (paramArrayOfint[0] + paramArrayOfint[1] + paramArrayOfint[2]) / 3.0F;
      for (AlignmentPattern alignmentPattern1 : this.possibleCenters) {
        if (alignmentPattern1.aboutEquals(f, f1, f2))
          return alignmentPattern1.combineEstimate(f1, f2, f); 
      } 
      AlignmentPattern alignmentPattern = new AlignmentPattern(f2, f1, f);
      this.possibleCenters.add(alignmentPattern);
      ResultPointCallback resultPointCallback = this.resultPointCallback;
      if (resultPointCallback != null)
        resultPointCallback.foundPossibleResultPoint(alignmentPattern); 
    } 
    return null;
  }
  
  AlignmentPattern find() throws NotFoundException {
    int i = this.startX;
    int j = this.height;
    int k = this.width + i;
    int m = this.startY;
    int n = j / 2;
    int[] arrayOfInt = new int[3];
    for (byte b = 0; b < j; b++) {
      if ((b & 0x1) == 0) {
        i1 = (b + 1) / 2;
      } else {
        i1 = -((b + 1) / 2);
      } 
      int i4 = i1 + m + n;
      arrayOfInt[0] = 0;
      arrayOfInt[1] = 0;
      arrayOfInt[2] = 0;
      int i2;
      for (i2 = i; i2 < k && !this.image.get(i2, i4); i2++);
      int i1 = 0;
      for (int i3 = i2; i3 < k; i3++) {
        if (this.image.get(i3, i4)) {
          if (i1 == 1) {
            arrayOfInt[1] = arrayOfInt[1] + 1;
          } else if (i1 == 2) {
            if (foundPatternCross(arrayOfInt)) {
              AlignmentPattern alignmentPattern = handlePossibleCenter(arrayOfInt, i4, i3);
              if (alignmentPattern != null)
                return alignmentPattern; 
            } 
            arrayOfInt[0] = arrayOfInt[2];
            arrayOfInt[1] = 1;
            arrayOfInt[2] = 0;
            i1 = 1;
          } else {
            arrayOfInt[++i1] = arrayOfInt[i1] + 1;
          } 
        } else {
          i2 = i1;
          if (i1 == 1)
            i2 = i1 + 1; 
          arrayOfInt[i2] = arrayOfInt[i2] + 1;
          i1 = i2;
        } 
      } 
      if (foundPatternCross(arrayOfInt)) {
        AlignmentPattern alignmentPattern = handlePossibleCenter(arrayOfInt, i4, k);
        if (alignmentPattern != null)
          return alignmentPattern; 
      } 
    } 
    if (!this.possibleCenters.isEmpty())
      return this.possibleCenters.get(0); 
    throw NotFoundException.getNotFoundInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\detector\AlignmentPatternFinder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */