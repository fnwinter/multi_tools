package com.google.zxing.common.detector;

import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;

public final class WhiteRectangleDetector {
  private static final int CORR = 1;
  
  private static final int INIT_SIZE = 10;
  
  private final int downInit;
  
  private final int height;
  
  private final BitMatrix image;
  
  private final int leftInit;
  
  private final int rightInit;
  
  private final int upInit;
  
  private final int width;
  
  public WhiteRectangleDetector(BitMatrix paramBitMatrix) throws NotFoundException {
    this(paramBitMatrix, 10, paramBitMatrix.getWidth() / 2, paramBitMatrix.getHeight() / 2);
  }
  
  public WhiteRectangleDetector(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, int paramInt3) throws NotFoundException {
    this.image = paramBitMatrix;
    int j = paramBitMatrix.getHeight();
    this.height = j;
    int i = paramBitMatrix.getWidth();
    this.width = i;
    int k = paramInt1 / 2;
    paramInt1 = paramInt2 - k;
    this.leftInit = paramInt1;
    paramInt2 += k;
    this.rightInit = paramInt2;
    int m = paramInt3 - k;
    this.upInit = m;
    paramInt3 += k;
    this.downInit = paramInt3;
    if (m >= 0 && paramInt1 >= 0 && paramInt3 < j && paramInt2 < i)
      return; 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private ResultPoint[] centerEdges(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3, ResultPoint paramResultPoint4) {
    float f6 = paramResultPoint1.getX();
    float f1 = paramResultPoint1.getY();
    float f8 = paramResultPoint2.getX();
    float f7 = paramResultPoint2.getY();
    float f3 = paramResultPoint3.getX();
    float f2 = paramResultPoint3.getY();
    float f5 = paramResultPoint4.getX();
    float f4 = paramResultPoint4.getY();
    return (f6 < this.width / 2.0F) ? new ResultPoint[] { new ResultPoint(f5 - 1.0F, f4 + 1.0F), new ResultPoint(f8 + 1.0F, f7 + 1.0F), new ResultPoint(f3 - 1.0F, f2 - 1.0F), new ResultPoint(f6 + 1.0F, f1 - 1.0F) } : new ResultPoint[] { new ResultPoint(f5 + 1.0F, f4 + 1.0F), new ResultPoint(f8 + 1.0F, f7 - 1.0F), new ResultPoint(f3 - 1.0F, f2 + 1.0F), new ResultPoint(f6 - 1.0F, f1 - 1.0F) };
  }
  
  private boolean containsBlackPoint(int paramInt1, int paramInt2, int paramInt3, boolean paramBoolean) {
    int i = paramInt1;
    if (paramBoolean) {
      while (paramInt1 <= paramInt2) {
        if (this.image.get(paramInt1, paramInt3))
          return true; 
        paramInt1++;
      } 
    } else {
      while (i <= paramInt2) {
        if (this.image.get(paramInt3, i))
          return true; 
        i++;
      } 
    } 
    return false;
  }
  
  private ResultPoint getBlackPointOnSegment(float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    int i = MathUtils.round(MathUtils.distance(paramFloat1, paramFloat2, paramFloat3, paramFloat4));
    float f = i;
    paramFloat3 = (paramFloat3 - paramFloat1) / f;
    paramFloat4 = (paramFloat4 - paramFloat2) / f;
    for (byte b = 0; b < i; b++) {
      f = b;
      int j = MathUtils.round(f * paramFloat3 + paramFloat1);
      int k = MathUtils.round(f * paramFloat4 + paramFloat2);
      if (this.image.get(j, k))
        return new ResultPoint(j, k); 
    } 
    return null;
  }
  
  public ResultPoint[] detect() throws NotFoundException {
    int m;
    int i1;
    int i2;
    int i7;
    int k = this.leftInit;
    int i3 = this.rightInit;
    int j = this.upInit;
    int n = this.downInit;
    byte b2 = 0;
    boolean bool2 = true;
    boolean bool1 = false;
    byte b1 = 0;
    int i = b1;
    int i4 = i;
    int i6 = 1;
    int i5 = i;
    i = j;
    while (true) {
      i2 = k;
      j = i3;
      i1 = i;
      m = n;
      i7 = b2;
      if (i6) {
        i1 = 0;
        boolean bool = true;
        j = i3;
        while ((bool || !bool1) && j < this.width) {
          boolean bool3 = containsBlackPoint(i, n, j, false);
          if (bool3) {
            j++;
            bool1 = true;
            i1 = 1;
            bool = bool3;
            continue;
          } 
          bool = bool3;
          if (!bool1) {
            j++;
            bool = bool3;
          } 
        } 
        if (j >= this.width) {
          m = n;
        } else {
          bool = true;
          m = n;
          while ((bool || b1 == 0) && m < this.height) {
            boolean bool3 = containsBlackPoint(k, j, m, true);
            if (bool3) {
              m++;
              b1 = 1;
              i1 = 1;
              bool = bool3;
              continue;
            } 
            bool = bool3;
            if (b1 == 0) {
              m++;
              bool = bool3;
            } 
          } 
          if (m < this.height) {
            bool = true;
            n = i1;
            i1 = k;
            while ((bool || i5 == 0) && i1 >= 0) {
              boolean bool3 = containsBlackPoint(i, m, i1, false);
              if (bool3) {
                i1--;
                i5 = 1;
                n = 1;
                bool = bool3;
                continue;
              } 
              bool = bool3;
              if (i5 == 0) {
                i1--;
                bool = bool3;
              } 
            } 
            if (i1 < 0) {
              k = i1;
            } else {
              bool = true;
              i7 = i4;
              i4 = n;
              i2 = i;
              while ((bool || i7 == 0) && i2 >= 0) {
                boolean bool3 = containsBlackPoint(i1, j, i2, true);
                if (bool3) {
                  i2--;
                  i4 = 1;
                  i7 = 1;
                  bool = bool3;
                  continue;
                } 
                bool = bool3;
                if (i7 == 0) {
                  i2--;
                  bool = bool3;
                } 
              } 
              k = i1;
              i3 = j;
              i = i2;
              n = m;
              i6 = i4;
              i4 = i7;
              if (i2 < 0) {
                k = i1;
                i = i2;
              } else {
                continue;
              } 
            } 
          } 
        } 
        i7 = 1;
        i2 = k;
        i1 = i;
      } 
      break;
    } 
    if (i7 == 0) {
      k = j - i2;
      ResultPoint resultPoint2 = null;
      i = 1;
      ResultPoint resultPoint1 = null;
      while (resultPoint1 == null && i < k) {
        resultPoint1 = getBlackPointOnSegment(i2, (m - i), (i2 + i), m);
        i++;
      } 
      if (resultPoint1 != null) {
        i = 1;
        ResultPoint resultPoint = null;
        while (resultPoint == null && i < k) {
          resultPoint = getBlackPointOnSegment(i2, (i1 + i), (i2 + i), i1);
          i++;
        } 
        if (resultPoint != null) {
          i = 1;
          ResultPoint resultPoint3 = null;
          while (resultPoint3 == null && i < k) {
            resultPoint3 = getBlackPointOnSegment(j, (i1 + i), (j - i), i1);
            i++;
          } 
          if (resultPoint3 != null) {
            for (i = bool2; resultPoint2 == null && i < k; i++)
              resultPoint2 = getBlackPointOnSegment(j, (m - i), (j - i), m); 
            if (resultPoint2 != null)
              return centerEdges(resultPoint2, resultPoint1, resultPoint3, resultPoint); 
            throw NotFoundException.getNotFoundInstance();
          } 
          throw NotFoundException.getNotFoundInstance();
        } 
        throw NotFoundException.getNotFoundInstance();
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\detector\WhiteRectangleDetector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */