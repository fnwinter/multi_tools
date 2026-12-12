package com.google.zxing.datamatrix.detector;

import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.DetectorResult;
import com.google.zxing.common.GridSampler;
import com.google.zxing.common.detector.WhiteRectangleDetector;

public final class Detector {
  private final BitMatrix image;
  
  private final WhiteRectangleDetector rectangleDetector;
  
  public Detector(BitMatrix paramBitMatrix) throws NotFoundException {
    this.image = paramBitMatrix;
    this.rectangleDetector = new WhiteRectangleDetector(paramBitMatrix);
  }
  
  private ResultPoint correctTopRight(ResultPoint[] paramArrayOfResultPoint) {
    ResultPoint resultPoint2 = paramArrayOfResultPoint[0];
    ResultPoint resultPoint4 = paramArrayOfResultPoint[1];
    ResultPoint resultPoint5 = paramArrayOfResultPoint[2];
    ResultPoint resultPoint6 = paramArrayOfResultPoint[3];
    int i = transitionsBetween(resultPoint2, resultPoint6);
    ResultPoint resultPoint3 = shiftPoint(resultPoint2, resultPoint4, (transitionsBetween(resultPoint4, resultPoint6) + 1) * 4);
    ResultPoint resultPoint1 = shiftPoint(resultPoint5, resultPoint4, (i + 1) * 4);
    i = transitionsBetween(resultPoint3, resultPoint6);
    int j = transitionsBetween(resultPoint1, resultPoint6);
    float f4 = resultPoint6.getX();
    float f1 = resultPoint5.getX();
    float f2 = resultPoint4.getX();
    float f3 = (i + 1);
    resultPoint5 = new ResultPoint(f4 + (f1 - f2) / f3, resultPoint6.getY() + (resultPoint5.getY() - resultPoint4.getY()) / f3);
    f3 = resultPoint6.getX();
    f1 = resultPoint2.getX();
    f4 = resultPoint4.getX();
    f2 = (j + 1);
    resultPoint2 = new ResultPoint(f3 + (f1 - f4) / f2, resultPoint6.getY() + (resultPoint2.getY() - resultPoint4.getY()) / f2);
    return !isValid(resultPoint5) ? (isValid(resultPoint2) ? resultPoint2 : null) : (!isValid(resultPoint2) ? resultPoint5 : ((transitionsBetween(resultPoint3, resultPoint5) + transitionsBetween(resultPoint1, resultPoint5) > transitionsBetween(resultPoint3, resultPoint2) + transitionsBetween(resultPoint1, resultPoint2)) ? resultPoint5 : resultPoint2));
  }
  
  private ResultPoint[] detectSolid1(ResultPoint[] paramArrayOfResultPoint) {
    ResultPoint resultPoint3 = paramArrayOfResultPoint[0];
    ResultPoint resultPoint2 = paramArrayOfResultPoint[1];
    ResultPoint resultPoint1 = paramArrayOfResultPoint[3];
    ResultPoint resultPoint4 = paramArrayOfResultPoint[2];
    int k = transitionsBetween(resultPoint3, resultPoint2);
    int m = transitionsBetween(resultPoint2, resultPoint1);
    int j = transitionsBetween(resultPoint1, resultPoint4);
    int n = transitionsBetween(resultPoint4, resultPoint3);
    paramArrayOfResultPoint = new ResultPoint[4];
    paramArrayOfResultPoint[0] = resultPoint4;
    paramArrayOfResultPoint[1] = resultPoint3;
    paramArrayOfResultPoint[2] = resultPoint2;
    paramArrayOfResultPoint[3] = resultPoint1;
    int i = k;
    if (k > m) {
      paramArrayOfResultPoint[0] = resultPoint3;
      paramArrayOfResultPoint[1] = resultPoint2;
      paramArrayOfResultPoint[2] = resultPoint1;
      paramArrayOfResultPoint[3] = resultPoint4;
      i = m;
    } 
    if (i > j) {
      paramArrayOfResultPoint[0] = resultPoint2;
      paramArrayOfResultPoint[1] = resultPoint1;
      paramArrayOfResultPoint[2] = resultPoint4;
      paramArrayOfResultPoint[3] = resultPoint3;
      i = j;
    } 
    if (i > n) {
      paramArrayOfResultPoint[0] = resultPoint1;
      paramArrayOfResultPoint[1] = resultPoint4;
      paramArrayOfResultPoint[2] = resultPoint3;
      paramArrayOfResultPoint[3] = resultPoint2;
    } 
    return paramArrayOfResultPoint;
  }
  
  private ResultPoint[] detectSolid2(ResultPoint[] paramArrayOfResultPoint) {
    ResultPoint resultPoint6 = paramArrayOfResultPoint[0];
    ResultPoint resultPoint5 = paramArrayOfResultPoint[1];
    ResultPoint resultPoint1 = paramArrayOfResultPoint[2];
    ResultPoint resultPoint4 = paramArrayOfResultPoint[3];
    int i = (transitionsBetween(resultPoint6, resultPoint4) + 1) * 4;
    ResultPoint resultPoint2 = shiftPoint(resultPoint5, resultPoint1, i);
    ResultPoint resultPoint3 = shiftPoint(resultPoint1, resultPoint5, i);
    if (transitionsBetween(resultPoint2, resultPoint6) < transitionsBetween(resultPoint3, resultPoint4)) {
      paramArrayOfResultPoint[0] = resultPoint6;
      paramArrayOfResultPoint[1] = resultPoint5;
      paramArrayOfResultPoint[2] = resultPoint1;
      paramArrayOfResultPoint[3] = resultPoint4;
    } else {
      paramArrayOfResultPoint[0] = resultPoint5;
      paramArrayOfResultPoint[1] = resultPoint1;
      paramArrayOfResultPoint[2] = resultPoint4;
      paramArrayOfResultPoint[3] = resultPoint6;
    } 
    return paramArrayOfResultPoint;
  }
  
  private boolean isValid(ResultPoint paramResultPoint) {
    if (paramResultPoint.getX() >= 0.0F) {
      float f = paramResultPoint.getX();
      int i = this.image.getWidth();
      boolean bool = true;
      if (f <= (i - 1) && paramResultPoint.getY() > 0.0F && paramResultPoint.getY() <= (this.image.getHeight() - 1))
        return bool; 
    } 
    return false;
  }
  
  private static ResultPoint moveAway(ResultPoint paramResultPoint, float paramFloat1, float paramFloat2) {
    float f2 = paramResultPoint.getX();
    float f1 = paramResultPoint.getY();
    if (f2 < paramFloat1) {
      paramFloat1 = f2 - 1.0F;
    } else {
      paramFloat1 = f2 + 1.0F;
    } 
    if (f1 < paramFloat2) {
      paramFloat2 = f1 - 1.0F;
    } else {
      paramFloat2 = f1 + 1.0F;
    } 
    return new ResultPoint(paramFloat1, paramFloat2);
  }
  
  private static BitMatrix sampleGrid(BitMatrix paramBitMatrix, ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3, ResultPoint paramResultPoint4, int paramInt1, int paramInt2) throws NotFoundException {
    GridSampler gridSampler = GridSampler.getInstance();
    float f1 = paramInt1 - 0.5F;
    float f2 = paramInt2 - 0.5F;
    return gridSampler.sampleGrid(paramBitMatrix, paramInt1, paramInt2, 0.5F, 0.5F, f1, 0.5F, f1, f2, 0.5F, f2, paramResultPoint1.getX(), paramResultPoint1.getY(), paramResultPoint4.getX(), paramResultPoint4.getY(), paramResultPoint3.getX(), paramResultPoint3.getY(), paramResultPoint2.getX(), paramResultPoint2.getY());
  }
  
  private static ResultPoint shiftPoint(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, int paramInt) {
    float f2 = paramResultPoint2.getX();
    float f3 = paramResultPoint1.getX();
    float f1 = (paramInt + 1);
    f2 = (f2 - f3) / f1;
    f1 = (paramResultPoint2.getY() - paramResultPoint1.getY()) / f1;
    return new ResultPoint(paramResultPoint1.getX() + f2, paramResultPoint1.getY() + f1);
  }
  
  private ResultPoint[] shiftToModuleCenter(ResultPoint[] paramArrayOfResultPoint) {
    ResultPoint resultPoint4 = paramArrayOfResultPoint[0];
    ResultPoint resultPoint3 = paramArrayOfResultPoint[1];
    ResultPoint resultPoint2 = paramArrayOfResultPoint[2];
    ResultPoint resultPoint1 = paramArrayOfResultPoint[3];
    int i = transitionsBetween(resultPoint4, resultPoint1);
    ResultPoint resultPoint6 = shiftPoint(resultPoint4, resultPoint3, (transitionsBetween(resultPoint2, resultPoint1) + 1) * 4);
    ResultPoint resultPoint5 = shiftPoint(resultPoint2, resultPoint3, (i + 1) * 4);
    int n = transitionsBetween(resultPoint6, resultPoint1);
    int j = n + 1;
    int m = transitionsBetween(resultPoint5, resultPoint1);
    int k = m + 1;
    i = j;
    if ((j & 0x1) == 1)
      i = n + 2; 
    j = k;
    if ((k & 0x1) == 1)
      j = m + 2; 
    float f1 = (resultPoint4.getX() + resultPoint3.getX() + resultPoint2.getX() + resultPoint1.getX()) / 4.0F;
    float f2 = (resultPoint4.getY() + resultPoint3.getY() + resultPoint2.getY() + resultPoint1.getY()) / 4.0F;
    resultPoint4 = moveAway(resultPoint4, f1, f2);
    resultPoint3 = moveAway(resultPoint3, f1, f2);
    resultPoint2 = moveAway(resultPoint2, f1, f2);
    resultPoint5 = moveAway(resultPoint1, f1, f2);
    j *= 4;
    resultPoint1 = shiftPoint(resultPoint4, resultPoint3, j);
    i *= 4;
    return new ResultPoint[] { shiftPoint(resultPoint1, resultPoint5, i), shiftPoint(shiftPoint(resultPoint3, resultPoint4, j), resultPoint2, i), shiftPoint(shiftPoint(resultPoint2, resultPoint5, j), resultPoint3, i), shiftPoint(shiftPoint(resultPoint5, resultPoint2, j), resultPoint4, i) };
  }
  
  private int transitionsBetween(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2) {
    boolean bool;
    int i3 = (int)paramResultPoint1.getX();
    int n = (int)paramResultPoint1.getY();
    int m = (int)paramResultPoint2.getX();
    int i = this.image.getHeight();
    byte b = 1;
    int k = Math.min(i - 1, (int)paramResultPoint2.getY());
    i = Math.abs(k - n);
    int j = Math.abs(m - i3);
    int i4 = 0;
    if (i > j) {
      bool = true;
    } else {
      bool = false;
    } 
    j = i3;
    i = n;
    int i2 = m;
    int i1 = k;
    if (bool) {
      i = i3;
      j = n;
      i1 = m;
      i2 = k;
    } 
    int i6 = Math.abs(i2 - j);
    int i5 = Math.abs(i1 - i);
    n = -i6 / 2;
    if (i < i1) {
      i3 = 1;
    } else {
      i3 = -1;
    } 
    if (j >= i2)
      b = -1; 
    BitMatrix bitMatrix = this.image;
    if (bool) {
      k = i;
    } else {
      k = j;
    } 
    if (bool) {
      m = j;
    } else {
      m = i;
    } 
    boolean bool1 = bitMatrix.get(k, m);
    k = i4;
    while (true) {
      m = k;
      if (j != i2) {
        bitMatrix = this.image;
        if (bool) {
          m = i;
        } else {
          m = j;
        } 
        if (bool) {
          i4 = j;
        } else {
          i4 = i;
        } 
        boolean bool3 = bitMatrix.get(m, i4);
        m = k;
        boolean bool2 = bool1;
        if (bool3 != bool1) {
          m = k + 1;
          bool2 = bool3;
        } 
        i4 = n + i5;
        k = i;
        n = i4;
        if (i4 > 0) {
          if (i == i1)
            break; 
          k = i + i3;
          n = i4 - i6;
        } 
        j += b;
        i = k;
        k = m;
        bool1 = bool2;
        continue;
      } 
      break;
    } 
    return m;
  }
  
  public DetectorResult detect() throws NotFoundException {
    ResultPoint[] arrayOfResultPoint = detectSolid2(detectSolid1(this.rectangleDetector.detect()));
    ResultPoint resultPoint = correctTopRight(arrayOfResultPoint);
    arrayOfResultPoint[3] = resultPoint;
    if (resultPoint != null) {
      ResultPoint[] arrayOfResultPoint1 = shiftToModuleCenter(arrayOfResultPoint);
      ResultPoint resultPoint2 = arrayOfResultPoint1[0];
      resultPoint = arrayOfResultPoint1[1];
      ResultPoint resultPoint1 = arrayOfResultPoint1[2];
      ResultPoint resultPoint3 = arrayOfResultPoint1[3];
      int n = transitionsBetween(resultPoint2, resultPoint3);
      int j = n + 1;
      int m = transitionsBetween(resultPoint1, resultPoint3);
      int k = m + 1;
      int i = j;
      if ((j & 0x1) == 1)
        i = n + 2; 
      j = k;
      if ((k & 0x1) == 1)
        j = m + 2; 
      if (i * 4 < j * 6 && j * 4 < i * 6) {
        k = Math.max(i, j);
        i = k;
        j = i;
      } else {
        k = i;
      } 
      return new DetectorResult(sampleGrid(this.image, resultPoint2, resultPoint, resultPoint1, resultPoint3, k, j), new ResultPoint[] { resultPoint2, resultPoint, resultPoint1, resultPoint3 });
    } 
    throw NotFoundException.getNotFoundInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\detector\Detector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */