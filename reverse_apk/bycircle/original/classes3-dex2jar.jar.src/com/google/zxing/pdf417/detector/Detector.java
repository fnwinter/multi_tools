package com.google.zxing.pdf417.detector;

import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

public final class Detector {
  private static final int BARCODE_MIN_HEIGHT = 10;
  
  private static final int[] INDEXES_START_PATTERN = new int[] { 0, 4, 1, 5 };
  
  private static final int[] INDEXES_STOP_PATTERN = new int[] { 6, 2, 7, 3 };
  
  private static final float MAX_AVG_VARIANCE = 0.42F;
  
  private static final float MAX_INDIVIDUAL_VARIANCE = 0.8F;
  
  private static final int MAX_PATTERN_DRIFT = 5;
  
  private static final int MAX_PIXEL_DRIFT = 3;
  
  private static final float MAX_STOP_PATTERN_HEIGHT_VARIANCE = 0.5F;
  
  private static final int[] ROTATIONS;
  
  private static final int ROW_STEP = 5;
  
  private static final int SKIPPED_ROW_COUNT_MAX = 25;
  
  private static final int[] START_PATTERN = new int[] { 8, 1, 1, 1, 1, 1, 1, 3 };
  
  private static final int[] STOP_PATTERN = new int[] { 7, 1, 1, 3, 1, 1, 1, 2, 1 };
  
  static {
    ROTATIONS = new int[] { 0, 180, 270, 90 };
  }
  
  private static BitMatrix applyRotation(BitMatrix paramBitMatrix, int paramInt) {
    if (paramInt % 360 == 0)
      return paramBitMatrix; 
    paramBitMatrix = paramBitMatrix.clone();
    paramBitMatrix.rotate(paramInt);
    return paramBitMatrix;
  }
  
  private static void copyToResult(ResultPoint[] paramArrayOfResultPoint1, ResultPoint[] paramArrayOfResultPoint2, int[] paramArrayOfint) {
    for (byte b = 0; b < paramArrayOfint.length; b++)
      paramArrayOfResultPoint1[paramArrayOfint[b]] = paramArrayOfResultPoint2[b]; 
  }
  
  public static PDF417DetectorResult detect(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap, boolean paramBoolean) throws NotFoundException {
    BitMatrix bitMatrix = paramBinaryBitmap.getBlackMatrix();
    for (int i : ROTATIONS) {
      BitMatrix bitMatrix1 = applyRotation(bitMatrix, i);
      List<ResultPoint[]> list = detect(paramBoolean, bitMatrix1);
      if (!list.isEmpty())
        return new PDF417DetectorResult(bitMatrix1, list, i); 
    } 
    return new PDF417DetectorResult(bitMatrix, (List)new ArrayList<>(), 0);
  }
  
  private static List<ResultPoint[]> detect(boolean paramBoolean, BitMatrix paramBitMatrix) {
    ArrayList<ResultPoint[]> arrayList = new ArrayList();
    int i = 0;
    label34: while (true) {
      int j = 0;
      boolean bool = false;
      while (i < paramBitMatrix.getHeight()) {
        float f;
        ResultPoint[] arrayOfResultPoint = findVertices(paramBitMatrix, i, j);
        if (arrayOfResultPoint[0] == null && arrayOfResultPoint[3] == null) {
          if (!bool)
            break; 
          for (ResultPoint[] arrayOfResultPoint1 : arrayList) {
            ResultPoint resultPoint2 = arrayOfResultPoint1[1];
            j = i;
            if (resultPoint2 != null)
              j = (int)Math.max(i, resultPoint2.getY()); 
            ResultPoint resultPoint1 = arrayOfResultPoint1[3];
            i = j;
            if (resultPoint1 != null)
              i = Math.max(j, (int)resultPoint1.getY()); 
          } 
          i += 5;
          continue label34;
        } 
        arrayList.add(arrayOfResultPoint);
        if (!paramBoolean)
          break; 
        ResultPoint resultPoint = arrayOfResultPoint[2];
        if (resultPoint != null) {
          i = (int)resultPoint.getX();
          f = arrayOfResultPoint[2].getY();
        } else {
          i = (int)arrayOfResultPoint[4].getX();
          f = arrayOfResultPoint[4].getY();
        } 
        int k = (int)f;
        j = i;
        bool = true;
        i = k;
      } 
      break;
    } 
    return (List<ResultPoint[]>)arrayList;
  }
  
  private static int[] findGuardPattern(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, int paramInt3, int[] paramArrayOfint1, int[] paramArrayOfint2) {
    Arrays.fill(paramArrayOfint2, 0, paramArrayOfint2.length, 0);
    byte b;
    for (b = 0; paramBitMatrix.get(paramInt1, paramInt2) && paramInt1 > 0 && b < 3; b++)
      paramInt1--; 
    int k = paramArrayOfint1.length;
    int j = paramInt1;
    b = 0;
    boolean bool = false;
    int i = paramInt1;
    paramInt1 = j;
    while (i < paramInt3) {
      if (paramBitMatrix.get(i, paramInt2) != bool) {
        paramArrayOfint2[b] = paramArrayOfint2[b] + 1;
      } else {
        if (b == k - 1) {
          if (patternMatchVariance(paramArrayOfint2, paramArrayOfint1) < 0.42F)
            return new int[] { paramInt1, i }; 
          paramInt1 += paramArrayOfint2[0] + paramArrayOfint2[1];
          j = b - 1;
          System.arraycopy(paramArrayOfint2, 2, paramArrayOfint2, 0, j);
          paramArrayOfint2[j] = 0;
          paramArrayOfint2[b] = 0;
          b--;
        } else {
          b++;
        } 
        paramArrayOfint2[b] = 1;
        int m = bool ^ true;
      } 
      i++;
    } 
    return (b == k - 1 && patternMatchVariance(paramArrayOfint2, paramArrayOfint1) < 0.42F) ? new int[] { paramInt1, i - 1 } : null;
  }
  
  private static ResultPoint[] findRowsWithPattern(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int[] paramArrayOfint) {
    ResultPoint[] arrayOfResultPoint = new ResultPoint[4];
    int[] arrayOfInt = new int[paramArrayOfint.length];
    while (true) {
      if (paramInt3 < paramInt1) {
        int[] arrayOfInt1 = findGuardPattern(paramBitMatrix, paramInt4, paramInt3, paramInt2, paramArrayOfint, arrayOfInt);
        if (arrayOfInt1 != null) {
          while (paramInt3 > 0) {
            int k = paramInt3 - 1;
            int[] arrayOfInt2 = findGuardPattern(paramBitMatrix, paramInt4, k, paramInt2, paramArrayOfint, arrayOfInt);
            if (arrayOfInt2 != null) {
              arrayOfInt1 = arrayOfInt2;
              paramInt3 = k;
            } 
          } 
          float f1 = arrayOfInt1[0];
          float f2 = paramInt3;
          arrayOfResultPoint[0] = new ResultPoint(f1, f2);
          arrayOfResultPoint[1] = new ResultPoint(arrayOfInt1[1], f2);
          boolean bool1 = true;
          paramInt4 = paramInt3;
          paramInt3 = bool1;
          break;
        } 
        paramInt3 += 5;
        continue;
      } 
      boolean bool = false;
      paramInt4 = paramInt3;
      paramInt3 = bool;
      break;
    } 
    int j = paramInt4 + 1;
    int i = j;
    if (paramInt3 != 0) {
      int[] arrayOfInt1 = { (int)arrayOfResultPoint[0].getX(), (int)arrayOfResultPoint[1].getX() };
      i = j;
      paramInt3 = 0;
      while (i < paramInt1) {
        j = arrayOfInt1[0];
        int[] arrayOfInt2 = findGuardPattern(paramBitMatrix, j, i, paramInt2, paramArrayOfint, arrayOfInt);
        if (arrayOfInt2 != null && Math.abs(arrayOfInt1[0] - arrayOfInt2[0]) < 5 && Math.abs(arrayOfInt1[1] - arrayOfInt2[1]) < 5) {
          arrayOfInt1 = arrayOfInt2;
          paramInt3 = 0;
        } else {
          if (paramInt3 > 25)
            break; 
          paramInt3++;
        } 
        i++;
      } 
      i -= paramInt3 + 1;
      float f2 = arrayOfInt1[0];
      float f1 = i;
      arrayOfResultPoint[2] = new ResultPoint(f2, f1);
      arrayOfResultPoint[3] = new ResultPoint(arrayOfInt1[1], f1);
    } 
    if (i - paramInt4 < paramInt5)
      Arrays.fill((Object[])arrayOfResultPoint, (Object)null); 
    return arrayOfResultPoint;
  }
  
  private static ResultPoint[] findVertices(BitMatrix paramBitMatrix, int paramInt1, int paramInt2) {
    int k = paramBitMatrix.getHeight();
    int j = paramBitMatrix.getWidth();
    ResultPoint[] arrayOfResultPoint = new ResultPoint[8];
    copyToResult(arrayOfResultPoint, findRowsWithPattern(paramBitMatrix, k, j, paramInt1, paramInt2, 10, START_PATTERN), INDEXES_START_PATTERN);
    ResultPoint resultPoint = arrayOfResultPoint[4];
    if (resultPoint != null) {
      int m = (int)resultPoint.getX();
      int n = (int)arrayOfResultPoint[4].getY();
      resultPoint = arrayOfResultPoint[5];
      paramInt1 = n;
      paramInt2 = m;
      if (resultPoint != null) {
        paramInt2 = (int)Math.max(((int)resultPoint.getY() - n) * 0.5F, 10.0F);
        paramInt1 = n;
        copyToResult(arrayOfResultPoint, findRowsWithPattern(paramBitMatrix, k, j, paramInt1, m, paramInt2, STOP_PATTERN), INDEXES_STOP_PATTERN);
        return arrayOfResultPoint;
      } 
    } 
    int i = paramInt2;
    paramInt2 = 10;
    copyToResult(arrayOfResultPoint, findRowsWithPattern(paramBitMatrix, k, j, paramInt1, i, paramInt2, STOP_PATTERN), INDEXES_STOP_PATTERN);
    return arrayOfResultPoint;
  }
  
  private static float patternMatchVariance(int[] paramArrayOfint1, int[] paramArrayOfint2) {
    int k = paramArrayOfint1.length;
    boolean bool = false;
    byte b = 0;
    int j = 0;
    int i = j;
    while (b < k) {
      j += paramArrayOfint1[b];
      i += paramArrayOfint2[b];
      b++;
    } 
    if (j < i)
      return Float.POSITIVE_INFINITY; 
    float f3 = j;
    float f2 = f3 / i;
    float f1 = 0.0F;
    for (i = bool; i < k; i++) {
      j = paramArrayOfint1[i];
      float f4 = paramArrayOfint2[i] * f2;
      float f5 = j;
      if (f5 > f4) {
        f4 = f5 - f4;
      } else {
        f4 -= f5;
      } 
      if (f4 > 0.8F * f2)
        return Float.POSITIVE_INFINITY; 
      f1 += f4;
    } 
    return f1 / f3;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\detector\Detector.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */