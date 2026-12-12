package com.google.zxing.aztec.detector;

import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.aztec.AztecDetectorResult;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.GridSampler;
import com.google.zxing.common.detector.MathUtils;
import com.google.zxing.common.detector.WhiteRectangleDetector;
import com.google.zxing.common.reedsolomon.GenericGF;
import com.google.zxing.common.reedsolomon.ReedSolomonDecoder;
import com.google.zxing.common.reedsolomon.ReedSolomonException;

public final class Detector {
  private static final int[] EXPECTED_CORNER_BITS = new int[] { 3808, 476, 2107, 1799 };
  
  private boolean compact;
  
  private final BitMatrix image;
  
  private int nbCenterLayers;
  
  private int nbDataBlocks;
  
  private int nbLayers;
  
  private int shift;
  
  public Detector(BitMatrix paramBitMatrix) {
    this.image = paramBitMatrix;
  }
  
  private static float distance(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2) {
    return MathUtils.distance(paramResultPoint1.getX(), paramResultPoint1.getY(), paramResultPoint2.getX(), paramResultPoint2.getY());
  }
  
  private static float distance(Point paramPoint1, Point paramPoint2) {
    return MathUtils.distance(paramPoint1.getX(), paramPoint1.getY(), paramPoint2.getX(), paramPoint2.getY());
  }
  
  private static ResultPoint[] expandSquare(ResultPoint[] paramArrayOfResultPoint, int paramInt1, int paramInt2) {
    float f1 = paramInt2 / paramInt1 * 2.0F;
    float f6 = paramArrayOfResultPoint[0].getX();
    float f7 = paramArrayOfResultPoint[2].getX();
    float f5 = paramArrayOfResultPoint[0].getY();
    float f4 = paramArrayOfResultPoint[2].getY();
    float f3 = (paramArrayOfResultPoint[0].getX() + paramArrayOfResultPoint[2].getX()) / 2.0F;
    float f2 = (paramArrayOfResultPoint[0].getY() + paramArrayOfResultPoint[2].getY()) / 2.0F;
    f6 = (f6 - f7) * f1;
    f4 = (f5 - f4) * f1;
    ResultPoint resultPoint2 = new ResultPoint(f3 + f6, f2 + f4);
    ResultPoint resultPoint1 = new ResultPoint(f3 - f6, f2 - f4);
    f7 = paramArrayOfResultPoint[1].getX();
    f6 = paramArrayOfResultPoint[3].getX();
    f4 = paramArrayOfResultPoint[1].getY();
    f5 = paramArrayOfResultPoint[3].getY();
    f2 = (paramArrayOfResultPoint[1].getX() + paramArrayOfResultPoint[3].getX()) / 2.0F;
    f3 = (paramArrayOfResultPoint[1].getY() + paramArrayOfResultPoint[3].getY()) / 2.0F;
    f6 = (f7 - f6) * f1;
    f1 *= f4 - f5;
    return new ResultPoint[] { resultPoint2, new ResultPoint(f2 + f6, f3 + f1), resultPoint1, new ResultPoint(f2 - f6, f3 - f1) };
  }
  
  private int extractParameters(ResultPoint[] paramArrayOfResultPoint) throws NotFoundException {
    int i = 0;
    if (isValid(paramArrayOfResultPoint[0]) && isValid(paramArrayOfResultPoint[1]) && isValid(paramArrayOfResultPoint[2]) && isValid(paramArrayOfResultPoint[3])) {
      int n = this.nbCenterLayers * 2;
      int j = sampleLine(paramArrayOfResultPoint[0], paramArrayOfResultPoint[1], n);
      int i1 = sampleLine(paramArrayOfResultPoint[1], paramArrayOfResultPoint[2], n);
      int k = sampleLine(paramArrayOfResultPoint[2], paramArrayOfResultPoint[3], n);
      int m = sampleLine(paramArrayOfResultPoint[3], paramArrayOfResultPoint[0], n);
      int[] arrayOfInt = new int[4];
      arrayOfInt[0] = j;
      arrayOfInt[1] = i1;
      arrayOfInt[2] = k;
      arrayOfInt[3] = m;
      this.shift = getRotation(arrayOfInt, n);
      long l = 0L;
      while (i < 4) {
        long l1;
        j = arrayOfInt[(this.shift + i) % 4];
        if (this.compact) {
          l <<= 7L;
          l1 = (j >> 1 & 0x7F);
        } else {
          l <<= 10L;
          l1 = ((j >> 2 & 0x3E0) + (j >> 1 & 0x1F));
        } 
        l += l1;
        i++;
      } 
      CorrectedParameter correctedParameter = getCorrectedParameterData(l, this.compact);
      i = correctedParameter.getData();
      if (this.compact) {
        this.nbLayers = (i >> 6) + 1;
        this.nbDataBlocks = (i & 0x3F) + 1;
      } else {
        this.nbLayers = (i >> 11) + 1;
        this.nbDataBlocks = (i & 0x7FF) + 1;
      } 
      return correctedParameter.getErrorsCorrected();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private ResultPoint[] getBullsEyeCorners(Point paramPoint) throws NotFoundException {
    this.nbCenterLayers = 1;
    Point point1 = paramPoint;
    Point point2 = point1;
    Point point4 = point2;
    int j = 1;
    Point point3 = paramPoint;
    paramPoint = point4;
    while (this.nbCenterLayers < 9) {
      Point point6 = getFirstDifferent(point3, j, 1, -1);
      Point point5 = getFirstDifferent(point1, j, 1, 1);
      point4 = getFirstDifferent(point2, j, -1, 1);
      Point point7 = getFirstDifferent(paramPoint, j, -1, -1);
      if (this.nbCenterLayers > 2) {
        double d = (distance(point7, point6) * this.nbCenterLayers / distance(paramPoint, point3) * (this.nbCenterLayers + 2));
        if (d < 0.75D || d > 1.25D || !isWhiteOrBlackRectangle(point6, point5, point4, point7))
          break; 
      } 
      j ^= 0x1;
      this.nbCenterLayers++;
      paramPoint = point7;
      point3 = point6;
      point1 = point5;
      point2 = point4;
    } 
    int i = this.nbCenterLayers;
    if (i == 5 || i == 7) {
      if (i == 5) {
        j = 1;
      } else {
        j = 0;
      } 
      this.compact = j;
      ResultPoint resultPoint4 = new ResultPoint(point3.getX() + 0.5F, point3.getY() - 0.5F);
      ResultPoint resultPoint2 = new ResultPoint(point1.getX() + 0.5F, point1.getY() + 0.5F);
      ResultPoint resultPoint3 = new ResultPoint(point2.getX() - 0.5F, point2.getY() + 0.5F);
      ResultPoint resultPoint1 = new ResultPoint(paramPoint.getX() - 0.5F, paramPoint.getY() - 0.5F);
      i = this.nbCenterLayers;
      return expandSquare(new ResultPoint[] { resultPoint4, resultPoint2, resultPoint3, resultPoint1 }, i * 2 - 3, i * 2);
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private int getColor(Point paramPoint1, Point paramPoint2) {
    float f4 = distance(paramPoint1, paramPoint2);
    boolean bool1 = false;
    if (f4 == 0.0F)
      return 0; 
    float f3 = (paramPoint2.getX() - paramPoint1.getX()) / f4;
    float f5 = (paramPoint2.getY() - paramPoint1.getY()) / f4;
    float f2 = paramPoint1.getX();
    float f1 = paramPoint1.getY();
    boolean bool2 = this.image.get(paramPoint1.getX(), paramPoint1.getY());
    int j = (int)Math.floor(f4);
    byte b = 0;
    int i;
    for (i = 0; b < j; i = k) {
      int k = i;
      if (this.image.get(MathUtils.round(f2), MathUtils.round(f1)) != bool2)
        k = i + 1; 
      f2 += f3;
      f1 += f5;
      b++;
    } 
    f1 = i / f4;
    if (f1 > 0.1F && f1 < 0.9F)
      return 0; 
    i = 1;
    if (f1 <= 0.1F)
      bool1 = true; 
    if (bool1 != bool2)
      i = -1; 
    return i;
  }
  
  private static CorrectedParameter getCorrectedParameterData(long paramLong, boolean paramBoolean) throws NotFoundException {
    byte b;
    int i;
    if (paramBoolean) {
      i = 7;
      b = 2;
    } else {
      i = 10;
      b = 4;
    } 
    int[] arrayOfInt = new int[i];
    int j;
    for (j = i - 1; j >= 0; j--) {
      arrayOfInt[j] = (int)paramLong & 0xF;
      paramLong >>= 4L;
    } 
    try {
      ReedSolomonDecoder reedSolomonDecoder = new ReedSolomonDecoder();
      this(GenericGF.AZTEC_PARAM);
      int k = reedSolomonDecoder.decodeWithECCount(arrayOfInt, i - b);
      j = 0;
      i = 0;
      while (j < b) {
        i = (i << 4) + arrayOfInt[j];
        j++;
      } 
      return new CorrectedParameter(i, k);
    } catch (ReedSolomonException reedSolomonException) {
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  private int getDimension() {
    if (this.compact)
      return this.nbLayers * 4 + 11; 
    int i = this.nbLayers;
    return i * 4 + (i * 2 + 6) / 15 * 2 + 15;
  }
  
  private Point getFirstDifferent(Point paramPoint, boolean paramBoolean, int paramInt1, int paramInt2) {
    int i = paramPoint.getX() + paramInt1;
    int j = paramPoint.getY();
    while (true) {
      j += paramInt2;
      if (isValid(i, j) && this.image.get(i, j) == paramBoolean) {
        i += paramInt1;
        continue;
      } 
      break;
    } 
    i -= paramInt1;
    j -= paramInt2;
    while (isValid(i, j) && this.image.get(i, j) == paramBoolean)
      i += paramInt1; 
    i -= paramInt1;
    for (paramInt1 = j; isValid(i, paramInt1) && this.image.get(i, paramInt1) == paramBoolean; paramInt1 += paramInt2);
    return new Point(i, paramInt1 - paramInt2);
  }
  
  private Point getMatrixCenter() {
    ResultPoint resultPoint1;
    ResultPoint resultPoint2;
    ResultPoint resultPoint3;
    ResultPoint resultPoint4;
    try {
      WhiteRectangleDetector whiteRectangleDetector = new WhiteRectangleDetector();
      this(this.image);
      ResultPoint[] arrayOfResultPoint = whiteRectangleDetector.detect();
      resultPoint3 = arrayOfResultPoint[0];
      resultPoint1 = arrayOfResultPoint[1];
      resultPoint2 = arrayOfResultPoint[2];
      resultPoint4 = arrayOfResultPoint[3];
    } catch (NotFoundException notFoundException) {
      int m = this.image.getWidth() / 2;
      int n = this.image.getHeight() / 2;
      int i1 = m + 7;
      int k = n - 7;
      resultPoint3 = getFirstDifferent(new Point(i1, k), false, 1, -1).toResultPoint();
      n += 7;
      resultPoint1 = getFirstDifferent(new Point(i1, n), false, 1, 1).toResultPoint();
      m -= 7;
      resultPoint2 = getFirstDifferent(new Point(m, n), false, -1, 1).toResultPoint();
      resultPoint4 = getFirstDifferent(new Point(m, k), false, -1, -1).toResultPoint();
    } 
    int i = MathUtils.round((resultPoint3.getX() + resultPoint4.getX() + resultPoint1.getX() + resultPoint2.getX()) / 4.0F);
    int j = MathUtils.round((resultPoint3.getY() + resultPoint4.getY() + resultPoint1.getY() + resultPoint2.getY()) / 4.0F);
    try {
      WhiteRectangleDetector whiteRectangleDetector = new WhiteRectangleDetector();
      this(this.image, 15, i, j);
      ResultPoint[] arrayOfResultPoint = whiteRectangleDetector.detect();
      ResultPoint resultPoint5 = arrayOfResultPoint[0];
      resultPoint2 = arrayOfResultPoint[1];
      resultPoint3 = arrayOfResultPoint[2];
      ResultPoint resultPoint6 = arrayOfResultPoint[3];
    } catch (NotFoundException notFoundException) {
      int m = i + 7;
      int k = j - 7;
      resultPoint1 = getFirstDifferent(new Point(m, k), false, 1, -1).toResultPoint();
      j += 7;
      resultPoint2 = getFirstDifferent(new Point(m, j), false, 1, 1).toResultPoint();
      i -= 7;
      resultPoint3 = getFirstDifferent(new Point(i, j), false, -1, 1).toResultPoint();
      resultPoint4 = getFirstDifferent(new Point(i, k), false, -1, -1).toResultPoint();
    } 
    return new Point(MathUtils.round((resultPoint1.getX() + resultPoint4.getX() + resultPoint2.getX() + resultPoint3.getX()) / 4.0F), MathUtils.round((resultPoint1.getY() + resultPoint4.getY() + resultPoint2.getY() + resultPoint3.getY()) / 4.0F));
  }
  
  private ResultPoint[] getMatrixCornerPoints(ResultPoint[] paramArrayOfResultPoint) {
    return expandSquare(paramArrayOfResultPoint, this.nbCenterLayers * 2, getDimension());
  }
  
  private static int getRotation(int[] paramArrayOfint, int paramInt) throws NotFoundException {
    int j = paramArrayOfint.length;
    boolean bool = false;
    byte b = 0;
    int i = 0;
    while (b < j) {
      int k = paramArrayOfint[b];
      i = (i << 3) + (k >> paramInt - 2 << 1) + (k & 0x1);
      b++;
    } 
    for (paramInt = bool; paramInt < 4; paramInt++) {
      if (Integer.bitCount(EXPECTED_CORNER_BITS[paramInt] ^ ((i & 0x1) << 11) + (i >> 1)) <= 2)
        return paramInt; 
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private boolean isValid(int paramInt1, int paramInt2) {
    boolean bool;
    if (paramInt1 >= 0 && paramInt1 < this.image.getWidth() && paramInt2 >= 0 && paramInt2 < this.image.getHeight()) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private boolean isValid(ResultPoint paramResultPoint) {
    return isValid(MathUtils.round(paramResultPoint.getX()), MathUtils.round(paramResultPoint.getY()));
  }
  
  private boolean isWhiteOrBlackRectangle(Point paramPoint1, Point paramPoint2, Point paramPoint3, Point paramPoint4) {
    int i = paramPoint1.getX();
    boolean bool = false;
    paramPoint1 = new Point(Math.max(0, i - 3), Math.min(this.image.getHeight() - 1, paramPoint1.getY() + 3));
    paramPoint2 = new Point(Math.max(0, paramPoint2.getX() - 3), Math.max(0, paramPoint2.getY() - 3));
    paramPoint3 = new Point(Math.min(this.image.getWidth() - 1, paramPoint3.getX() + 3), Math.max(0, Math.min(this.image.getHeight() - 1, paramPoint3.getY() - 3)));
    paramPoint4 = new Point(Math.min(this.image.getWidth() - 1, paramPoint4.getX() + 3), Math.min(this.image.getHeight() - 1, paramPoint4.getY() + 3));
    i = getColor(paramPoint4, paramPoint1);
    if (i == 0)
      return false; 
    if (getColor(paramPoint1, paramPoint2) != i)
      return false; 
    if (getColor(paramPoint2, paramPoint3) != i)
      return false; 
    if (getColor(paramPoint3, paramPoint4) == i)
      bool = true; 
    return bool;
  }
  
  private BitMatrix sampleGrid(BitMatrix paramBitMatrix, ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3, ResultPoint paramResultPoint4) throws NotFoundException {
    GridSampler gridSampler = GridSampler.getInstance();
    int j = getDimension();
    float f2 = j / 2.0F;
    int i = this.nbCenterLayers;
    float f1 = f2 - i;
    f2 += i;
    return gridSampler.sampleGrid(paramBitMatrix, j, j, f1, f1, f2, f1, f2, f2, f1, f2, paramResultPoint1.getX(), paramResultPoint1.getY(), paramResultPoint2.getX(), paramResultPoint2.getY(), paramResultPoint3.getX(), paramResultPoint3.getY(), paramResultPoint4.getX(), paramResultPoint4.getY());
  }
  
  private int sampleLine(ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, int paramInt) {
    float f4 = distance(paramResultPoint1, paramResultPoint2);
    float f5 = f4 / paramInt;
    float f2 = paramResultPoint1.getX();
    float f1 = paramResultPoint1.getY();
    float f3 = (paramResultPoint2.getX() - paramResultPoint1.getX()) * f5 / f4;
    f5 = f5 * (paramResultPoint2.getY() - paramResultPoint1.getY()) / f4;
    byte b = 0;
    int i;
    for (i = 0; b < paramInt; i = j) {
      BitMatrix bitMatrix = this.image;
      f4 = b;
      int j = i;
      if (bitMatrix.get(MathUtils.round(f4 * f3 + f2), MathUtils.round(f4 * f5 + f1)))
        j = i | 1 << paramInt - b - 1; 
      b++;
    } 
    return i;
  }
  
  public AztecDetectorResult detect() throws NotFoundException {
    return detect(false);
  }
  
  public AztecDetectorResult detect(boolean paramBoolean) throws NotFoundException {
    ResultPoint[] arrayOfResultPoint = getBullsEyeCorners(getMatrixCenter());
    if (paramBoolean) {
      ResultPoint resultPoint = arrayOfResultPoint[0];
      arrayOfResultPoint[0] = arrayOfResultPoint[2];
      arrayOfResultPoint[2] = resultPoint;
    } 
    int i = extractParameters(arrayOfResultPoint);
    BitMatrix bitMatrix = this.image;
    int j = this.shift;
    return new AztecDetectorResult(sampleGrid(bitMatrix, arrayOfResultPoint[j % 4], arrayOfResultPoint[(j + 1) % 4], arrayOfResultPoint[(j + 2) % 4], arrayOfResultPoint[(j + 3) % 4]), getMatrixCornerPoints(arrayOfResultPoint), this.compact, this.nbDataBlocks, this.nbLayers, i);
  }
  
  static final class CorrectedParameter {
    private final int data;
    
    private final int errorsCorrected;
    
    CorrectedParameter(int param1Int1, int param1Int2) {
      this.data = param1Int1;
      this.errorsCorrected = param1Int2;
    }
    
    int getData() {
      return this.data;
    }
    
    int getErrorsCorrected() {
      return this.errorsCorrected;
    }
  }
  
  static final class Point {
    private final int x;
    
    private final int y;
    
    Point(int param1Int1, int param1Int2) {
      this.x = param1Int1;
      this.y = param1Int2;
    }
    
    int getX() {
      return this.x;
    }
    
    int getY() {
      return this.y;
    }
    
    ResultPoint toResultPoint() {
      return new ResultPoint(this.x, this.y);
    }
    
    public String toString() {
      return "<" + this.x + ' ' + this.y + '>';
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\detector\Detector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */