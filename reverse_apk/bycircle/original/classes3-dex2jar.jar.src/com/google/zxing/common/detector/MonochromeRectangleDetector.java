package com.google.zxing.common.detector;

import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;

@Deprecated
public final class MonochromeRectangleDetector {
  private static final int MAX_MODULES = 32;
  
  private final BitMatrix image;
  
  public MonochromeRectangleDetector(BitMatrix paramBitMatrix) {
    this.image = paramBitMatrix;
  }
  
  private int[] blackWhiteRange(int paramInt1, int paramInt2, int paramInt3, int paramInt4, boolean paramBoolean) {
    int[] arrayOfInt;
    int j = (paramInt3 + paramInt4) / 2;
    int i;
    for (i = j; i >= paramInt3; i = m) {
      int m;
      arrayOfInt = (int[])this.image;
      if (paramBoolean ? arrayOfInt.get(i, paramInt1) : arrayOfInt.get(paramInt1, i)) {
        i--;
        continue;
      } 
      int n = i;
      while (true) {
        m = n - 1;
        if (m >= paramInt3) {
          arrayOfInt = (int[])this.image;
          if (paramBoolean) {
            n = m;
            if (arrayOfInt.get(m, paramInt1))
              break; 
            continue;
          } 
          n = m;
          if (arrayOfInt.get(paramInt1, m))
            break; 
          continue;
        } 
        break;
      } 
      if (m < paramInt3 || i - m > paramInt2)
        break; 
    } 
    int k = i + 1;
    for (paramInt3 = j; paramInt3 < paramInt4; paramInt3 = j) {
      arrayOfInt = (int[])this.image;
      if (paramBoolean ? arrayOfInt.get(paramInt3, paramInt1) : arrayOfInt.get(paramInt1, paramInt3)) {
        paramInt3++;
        continue;
      } 
      i = paramInt3;
      while (true) {
        j = i + 1;
        if (j < paramInt4) {
          arrayOfInt = (int[])this.image;
          if (paramBoolean) {
            i = j;
            if (arrayOfInt.get(j, paramInt1))
              break; 
            continue;
          } 
          i = j;
          if (arrayOfInt.get(paramInt1, j))
            break; 
          continue;
        } 
        break;
      } 
      if (j >= paramInt4 || j - paramInt3 > paramInt2)
        break; 
    } 
    paramInt1 = paramInt3 - 1;
    if (paramInt1 > k) {
      arrayOfInt = new int[2];
      arrayOfInt[0] = k;
      arrayOfInt[1] = paramInt1;
    } else {
      arrayOfInt = null;
    } 
    return arrayOfInt;
  }
  
  private ResultPoint findCornerFromCenter(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6, int paramInt7, int paramInt8, int paramInt9) throws NotFoundException {
    int[] arrayOfInt = null;
    int i = paramInt1;
    int j = paramInt5;
    while (j < paramInt8 && j >= paramInt7 && i < paramInt4 && i >= paramInt3) {
      int[] arrayOfInt1;
      if (paramInt2 == 0) {
        arrayOfInt1 = blackWhiteRange(j, paramInt9, paramInt3, paramInt4, true);
      } else {
        arrayOfInt1 = blackWhiteRange(i, paramInt9, paramInt7, paramInt8, false);
      } 
      if (arrayOfInt1 == null) {
        if (arrayOfInt != null) {
          paramInt3 = 1;
          paramInt4 = 1;
          if (paramInt2 == 0) {
            paramInt2 = j - paramInt6;
            if (arrayOfInt[0] < paramInt1) {
              if (arrayOfInt[1] > paramInt1) {
                paramInt1 = paramInt4;
                if (paramInt6 > 0)
                  paramInt1 = 0; 
                return new ResultPoint(arrayOfInt[paramInt1], paramInt2);
              } 
              return new ResultPoint(arrayOfInt[0], paramInt2);
            } 
            return new ResultPoint(arrayOfInt[1], paramInt2);
          } 
          paramInt1 = i - paramInt2;
          if (arrayOfInt[0] < paramInt5) {
            if (arrayOfInt[1] > paramInt5) {
              float f = paramInt1;
              paramInt1 = paramInt3;
              if (paramInt2 < 0)
                paramInt1 = 0; 
              return new ResultPoint(f, arrayOfInt[paramInt1]);
            } 
            return new ResultPoint(paramInt1, arrayOfInt[0]);
          } 
          return new ResultPoint(paramInt1, arrayOfInt[1]);
        } 
        throw NotFoundException.getNotFoundInstance();
      } 
      j += paramInt6;
      i += paramInt2;
      arrayOfInt = arrayOfInt1;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  public ResultPoint[] detect() throws NotFoundException {
    int j = this.image.getHeight();
    int i3 = this.image.getWidth();
    int i1 = j / 2;
    int i = i3 / 2;
    int k = Math.max(1, j / 256);
    int i4 = Math.max(1, i3 / 256);
    int i2 = -k;
    int m = i / 2;
    int n = (int)findCornerFromCenter(i, 0, 0, i3, i1, i2, 0, j, m).getY() - 1;
    int i5 = -i4;
    int i6 = i1 / 2;
    ResultPoint resultPoint3 = findCornerFromCenter(i, i5, 0, i3, i1, 0, n, j, i6);
    i5 = (int)resultPoint3.getX() - 1;
    ResultPoint resultPoint1 = findCornerFromCenter(i, i4, i5, i3, i1, 0, n, j, i6);
    i3 = (int)resultPoint1.getX() + 1;
    ResultPoint resultPoint2 = findCornerFromCenter(i, 0, i5, i3, i1, k, n, j, m);
    return new ResultPoint[] { findCornerFromCenter(i, 0, i5, i3, i1, i2, n, (int)resultPoint2.getY() + 1, i / 4), resultPoint3, resultPoint1, resultPoint2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\detector\MonochromeRectangleDetector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */