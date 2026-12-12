package com.google.zxing.qrcode.detector;

import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.ResultPointCallback;
import com.google.zxing.common.BitMatrix;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

public class FinderPatternFinder {
  private static final int CENTER_QUORUM = 2;
  
  protected static final int MAX_MODULES = 97;
  
  protected static final int MIN_SKIP = 3;
  
  private static final EstimatedModuleComparator moduleComparator = new EstimatedModuleComparator();
  
  private final int[] crossCheckStateCount;
  
  private boolean hasSkipped;
  
  private final BitMatrix image;
  
  private final List<FinderPattern> possibleCenters;
  
  private final ResultPointCallback resultPointCallback;
  
  public FinderPatternFinder(BitMatrix paramBitMatrix) {
    this(paramBitMatrix, null);
  }
  
  public FinderPatternFinder(BitMatrix paramBitMatrix, ResultPointCallback paramResultPointCallback) {
    this.image = paramBitMatrix;
    this.possibleCenters = new ArrayList<>();
    this.crossCheckStateCount = new int[5];
    this.resultPointCallback = paramResultPointCallback;
  }
  
  private static float centerFromEnd(int[] paramArrayOfint, int paramInt) {
    return (paramInt - paramArrayOfint[4] - paramArrayOfint[3]) - paramArrayOfint[2] / 2.0F;
  }
  
  private boolean crossCheckDiagonal(int paramInt1, int paramInt2) {
    int[] arrayOfInt = getCrossCheckStateCount();
    int i;
    for (i = 0; paramInt1 >= i && paramInt2 >= i && this.image.get(paramInt2 - i, paramInt1 - i); i++)
      arrayOfInt[2] = arrayOfInt[2] + 1; 
    if (arrayOfInt[2] == 0)
      return false; 
    while (paramInt1 >= i && paramInt2 >= i && !this.image.get(paramInt2 - i, paramInt1 - i)) {
      arrayOfInt[1] = arrayOfInt[1] + 1;
      i++;
    } 
    if (arrayOfInt[1] == 0)
      return false; 
    while (paramInt1 >= i && paramInt2 >= i && this.image.get(paramInt2 - i, paramInt1 - i)) {
      arrayOfInt[0] = arrayOfInt[0] + 1;
      i++;
    } 
    if (arrayOfInt[0] == 0)
      return false; 
    int k = this.image.getHeight();
    int m = this.image.getWidth();
    int j = 1;
    while (true) {
      int n = paramInt1 + j;
      i = j;
      if (n < k) {
        int i1 = paramInt2 + j;
        i = j;
        if (i1 < m) {
          i = j;
          if (this.image.get(i1, n)) {
            arrayOfInt[2] = arrayOfInt[2] + 1;
            j++;
            continue;
          } 
        } 
      } 
      break;
    } 
    while (true) {
      j = paramInt1 + i;
      if (j < k) {
        int n = paramInt2 + i;
        if (n < m && !this.image.get(n, j)) {
          arrayOfInt[3] = arrayOfInt[3] + 1;
          i++;
          continue;
        } 
      } 
      break;
    } 
    if (arrayOfInt[3] == 0)
      return false; 
    while (true) {
      int n = paramInt1 + i;
      if (n < k) {
        j = paramInt2 + i;
        if (j < m && this.image.get(j, n)) {
          arrayOfInt[4] = arrayOfInt[4] + 1;
          i++;
          continue;
        } 
      } 
      break;
    } 
    return (arrayOfInt[4] == 0) ? false : foundPatternDiagonal(arrayOfInt);
  }
  
  private float crossCheckHorizontal(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    BitMatrix bitMatrix = this.image;
    int k = bitMatrix.getWidth();
    int[] arrayOfInt = getCrossCheckStateCount();
    int j;
    for (j = paramInt1; j >= 0 && bitMatrix.get(j, paramInt2); j--)
      arrayOfInt[2] = arrayOfInt[2] + 1; 
    float f2 = Float.NaN;
    int i = j;
    if (j < 0)
      return Float.NaN; 
    while (i >= 0 && !bitMatrix.get(i, paramInt2)) {
      j = arrayOfInt[1];
      if (j <= paramInt3) {
        arrayOfInt[1] = j + 1;
        i--;
      } 
    } 
    float f1 = f2;
    if (i >= 0)
      if (arrayOfInt[1] > paramInt3) {
        f1 = f2;
      } else {
        while (i >= 0 && bitMatrix.get(i, paramInt2)) {
          j = arrayOfInt[0];
          if (j <= paramInt3) {
            arrayOfInt[0] = j + 1;
            i--;
          } 
        } 
        if (arrayOfInt[0] > paramInt3)
          return Float.NaN; 
        for (i = paramInt1 + 1; i < k && bitMatrix.get(i, paramInt2); i++)
          arrayOfInt[2] = arrayOfInt[2] + 1; 
        paramInt1 = i;
        if (i == k)
          return Float.NaN; 
        while (paramInt1 < k && !bitMatrix.get(paramInt1, paramInt2)) {
          i = arrayOfInt[3];
          if (i < paramInt3) {
            arrayOfInt[3] = i + 1;
            paramInt1++;
          } 
        } 
        f1 = f2;
        if (paramInt1 != k)
          if (arrayOfInt[3] >= paramInt3) {
            f1 = f2;
          } else {
            while (paramInt1 < k && bitMatrix.get(paramInt1, paramInt2)) {
              i = arrayOfInt[4];
              if (i < paramInt3) {
                arrayOfInt[4] = i + 1;
                paramInt1++;
              } 
            } 
            paramInt2 = arrayOfInt[4];
            if (paramInt2 >= paramInt3)
              return Float.NaN; 
            if (Math.abs(arrayOfInt[0] + arrayOfInt[1] + arrayOfInt[2] + arrayOfInt[3] + paramInt2 - paramInt4) * 5 >= paramInt4)
              return Float.NaN; 
            f1 = f2;
            if (foundPatternCross(arrayOfInt))
              f1 = centerFromEnd(arrayOfInt, paramInt1); 
          }  
      }  
    return f1;
  }
  
  private float crossCheckVertical(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    BitMatrix bitMatrix = this.image;
    int k = bitMatrix.getHeight();
    int[] arrayOfInt = getCrossCheckStateCount();
    int j;
    for (j = paramInt1; j >= 0 && bitMatrix.get(paramInt2, j); j--)
      arrayOfInt[2] = arrayOfInt[2] + 1; 
    float f2 = Float.NaN;
    int i = j;
    if (j < 0)
      return Float.NaN; 
    while (i >= 0 && !bitMatrix.get(paramInt2, i)) {
      j = arrayOfInt[1];
      if (j <= paramInt3) {
        arrayOfInt[1] = j + 1;
        i--;
      } 
    } 
    float f1 = f2;
    if (i >= 0)
      if (arrayOfInt[1] > paramInt3) {
        f1 = f2;
      } else {
        while (i >= 0 && bitMatrix.get(paramInt2, i)) {
          j = arrayOfInt[0];
          if (j <= paramInt3) {
            arrayOfInt[0] = j + 1;
            i--;
          } 
        } 
        if (arrayOfInt[0] > paramInt3)
          return Float.NaN; 
        for (i = paramInt1 + 1; i < k && bitMatrix.get(paramInt2, i); i++)
          arrayOfInt[2] = arrayOfInt[2] + 1; 
        paramInt1 = i;
        if (i == k)
          return Float.NaN; 
        while (paramInt1 < k && !bitMatrix.get(paramInt2, paramInt1)) {
          i = arrayOfInt[3];
          if (i < paramInt3) {
            arrayOfInt[3] = i + 1;
            paramInt1++;
          } 
        } 
        f1 = f2;
        if (paramInt1 != k)
          if (arrayOfInt[3] >= paramInt3) {
            f1 = f2;
          } else {
            while (paramInt1 < k && bitMatrix.get(paramInt2, paramInt1)) {
              i = arrayOfInt[4];
              if (i < paramInt3) {
                arrayOfInt[4] = i + 1;
                paramInt1++;
              } 
            } 
            paramInt2 = arrayOfInt[4];
            if (paramInt2 >= paramInt3)
              return Float.NaN; 
            if (Math.abs(arrayOfInt[0] + arrayOfInt[1] + arrayOfInt[2] + arrayOfInt[3] + paramInt2 - paramInt4) * 5 >= paramInt4 * 2)
              return Float.NaN; 
            f1 = f2;
            if (foundPatternCross(arrayOfInt))
              f1 = centerFromEnd(arrayOfInt, paramInt1); 
          }  
      }  
    return f1;
  }
  
  protected static void doClearCounts(int[] paramArrayOfint) {
    Arrays.fill(paramArrayOfint, 0);
  }
  
  protected static void doShiftCounts2(int[] paramArrayOfint) {
    paramArrayOfint[0] = paramArrayOfint[2];
    paramArrayOfint[1] = paramArrayOfint[3];
    paramArrayOfint[2] = paramArrayOfint[4];
    paramArrayOfint[3] = 1;
    paramArrayOfint[4] = 0;
  }
  
  private int findRowSkip() {
    if (this.possibleCenters.size() <= 1)
      return 0; 
    Iterator<FinderPattern> iterator = this.possibleCenters.iterator();
    FinderPattern finderPattern = null;
    while (iterator.hasNext()) {
      FinderPattern finderPattern1 = iterator.next();
      if (finderPattern1.getCount() >= 2) {
        if (finderPattern == null) {
          finderPattern = finderPattern1;
          continue;
        } 
        this.hasSkipped = true;
        return (int)(Math.abs(finderPattern.getX() - finderPattern1.getX()) - Math.abs(finderPattern.getY() - finderPattern1.getY())) / 2;
      } 
    } 
    return 0;
  }
  
  protected static boolean foundPatternCross(int[] paramArrayOfint) {
    boolean bool2 = false;
    byte b = 0;
    int i = 0;
    while (b < 5) {
      int j = paramArrayOfint[b];
      if (j == 0)
        return false; 
      i += j;
      b++;
    } 
    if (i < 7)
      return false; 
    float f2 = i / 7.0F;
    float f1 = f2 / 2.0F;
    boolean bool1 = bool2;
    if (Math.abs(f2 - paramArrayOfint[0]) < f1) {
      bool1 = bool2;
      if (Math.abs(f2 - paramArrayOfint[1]) < f1) {
        bool1 = bool2;
        if (Math.abs(f2 * 3.0F - paramArrayOfint[2]) < 3.0F * f1) {
          bool1 = bool2;
          if (Math.abs(f2 - paramArrayOfint[3]) < f1) {
            bool1 = bool2;
            if (Math.abs(f2 - paramArrayOfint[4]) < f1)
              bool1 = true; 
          } 
        } 
      } 
    } 
    return bool1;
  }
  
  protected static boolean foundPatternDiagonal(int[] paramArrayOfint) {
    boolean bool2 = false;
    byte b = 0;
    int i = 0;
    while (b < 5) {
      int j = paramArrayOfint[b];
      if (j == 0)
        return false; 
      i += j;
      b++;
    } 
    if (i < 7)
      return false; 
    float f2 = i / 7.0F;
    float f1 = f2 / 1.333F;
    boolean bool1 = bool2;
    if (Math.abs(f2 - paramArrayOfint[0]) < f1) {
      bool1 = bool2;
      if (Math.abs(f2 - paramArrayOfint[1]) < f1) {
        bool1 = bool2;
        if (Math.abs(f2 * 3.0F - paramArrayOfint[2]) < 3.0F * f1) {
          bool1 = bool2;
          if (Math.abs(f2 - paramArrayOfint[3]) < f1) {
            bool1 = bool2;
            if (Math.abs(f2 - paramArrayOfint[4]) < f1)
              bool1 = true; 
          } 
        } 
      } 
    } 
    return bool1;
  }
  
  private int[] getCrossCheckStateCount() {
    doClearCounts(this.crossCheckStateCount);
    return this.crossCheckStateCount;
  }
  
  private boolean haveMultiplyConfirmedCenters() {
    int i = this.possibleCenters.size();
    Iterator<FinderPattern> iterator = this.possibleCenters.iterator();
    boolean bool = false;
    float f2 = 0.0F;
    byte b = 0;
    float f1 = 0.0F;
    while (iterator.hasNext()) {
      FinderPattern finderPattern = iterator.next();
      if (finderPattern.getCount() >= 2) {
        b++;
        f1 += finderPattern.getEstimatedModuleSize();
      } 
    } 
    if (b < 3)
      return false; 
    float f3 = f1 / i;
    iterator = this.possibleCenters.iterator();
    while (iterator.hasNext())
      f2 += Math.abs(((FinderPattern)iterator.next()).getEstimatedModuleSize() - f3); 
    if (f2 <= f1 * 0.05F)
      bool = true; 
    return bool;
  }
  
  private FinderPattern[] selectBestPatterns() throws NotFoundException {
    if (this.possibleCenters.size() >= 3) {
      Iterator<FinderPattern> iterator = this.possibleCenters.iterator();
      while (iterator.hasNext()) {
        if (((FinderPattern)iterator.next()).getCount() < 2)
          iterator.remove(); 
      } 
      Collections.sort(this.possibleCenters, moduleComparator);
      FinderPattern[] arrayOfFinderPattern = new FinderPattern[3];
      int i = 0;
      double d = Double.MAX_VALUE;
      label52: while (i < this.possibleCenters.size() - 2) {
        FinderPattern finderPattern = this.possibleCenters.get(i);
        float f = finderPattern.getEstimatedModuleSize();
        int j = i + 1;
        int k = j;
        double d1 = d;
        label50: while (true) {
          i = j;
          d = d1;
          if (k < this.possibleCenters.size() - 1) {
            FinderPattern finderPattern1 = this.possibleCenters.get(k);
            double d2 = squaredDistance(finderPattern, finderPattern1);
            i = k + 1;
            int m = i;
            double d3;
            for (d3 = d1;; d3 = d1) {
              d1 = d3;
              k = i;
              if (m < this.possibleCenters.size()) {
                FinderPattern finderPattern2 = this.possibleCenters.get(m);
                if (finderPattern2.getEstimatedModuleSize() > 1.4F * f) {
                  d1 = d3;
                } else {
                  double d4;
                  d1 = squaredDistance(finderPattern1, finderPattern2);
                  d = squaredDistance(finderPattern, finderPattern2);
                  if (d2 < d1) {
                    if (d1 > d) {
                      if (d2 < d) {
                        d4 = d2;
                      } else {
                        d4 = d;
                        d = d2;
                      } 
                    } else {
                      d4 = d2;
                      double d5 = d;
                      d = d1;
                      d1 = d5;
                    } 
                  } else {
                    if (d1 < d) {
                      if (d2 < d) {
                        d4 = d1;
                        d1 = d;
                      } else {
                        d4 = d1;
                        d1 = d2;
                      } 
                    } else {
                      d4 = d;
                      d = d1;
                      d1 = d2;
                    } 
                    d = d2;
                  } 
                  d = Math.abs(d1 - d * 2.0D) + Math.abs(d1 - d4 * 2.0D);
                  d1 = d3;
                } 
              } else {
                continue label50;
              } 
              m++;
            } 
            break;
          } 
          continue label52;
        } 
      } 
      if (d != Double.MAX_VALUE)
        return arrayOfFinderPattern; 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static double squaredDistance(FinderPattern paramFinderPattern1, FinderPattern paramFinderPattern2) {
    double d1 = (paramFinderPattern1.getX() - paramFinderPattern2.getX());
    double d2 = (paramFinderPattern1.getY() - paramFinderPattern2.getY());
    return d1 * d1 + d2 * d2;
  }
  
  @Deprecated
  protected final void clearCounts(int[] paramArrayOfint) {
    doClearCounts(paramArrayOfint);
  }
  
  final FinderPatternInfo find(Map<DecodeHintType, ?> paramMap) throws NotFoundException {
    int i;
    if (paramMap != null && paramMap.containsKey(DecodeHintType.TRY_HARDER)) {
      i = 1;
    } else {
      i = 0;
    } 
    int m = this.image.getHeight();
    int n = this.image.getWidth();
    int k = m * 3 / 388;
    if (k < 3 || i)
      k = 3; 
    int[] arrayOfInt = new int[5];
    int j = k - 1;
    boolean bool;
    for (bool = false; j < m && !bool; bool = bool1) {
      doClearCounts(arrayOfInt);
      int i1 = 0;
      int i2;
      for (i2 = 0; i1 < n; i2 = i) {
        if (this.image.get(i1, j)) {
          i = i2;
          if ((i2 & 0x1) == 1)
            i = i2 + 1; 
          arrayOfInt[i] = arrayOfInt[i] + 1;
        } else if ((i2 & 0x1) == 0) {
          if (i2 == 4) {
            if (foundPatternCross(arrayOfInt)) {
              if (handlePossibleCenter(arrayOfInt, j, i1)) {
                boolean bool2;
                if (this.hasSkipped) {
                  bool2 = haveMultiplyConfirmedCenters();
                  i = j;
                } else {
                  i2 = findRowSkip();
                  k = arrayOfInt[2];
                  i = j;
                  bool2 = bool;
                  if (i2 > k) {
                    i = j + i2 - k - 2;
                    i1 = n - 1;
                    bool2 = bool;
                  } 
                } 
                doClearCounts(arrayOfInt);
                k = 2;
                i2 = 0;
                j = i;
                bool = bool2;
                i = i2;
              } else {
                doShiftCounts2(arrayOfInt);
                i = 3;
              } 
            } else {
              doShiftCounts2(arrayOfInt);
              i = 3;
            } 
          } else {
            i = i2 + 1;
            arrayOfInt[i] = arrayOfInt[i] + 1;
          } 
        } else {
          arrayOfInt[i2] = arrayOfInt[i2] + 1;
          i = i2;
        } 
        i1++;
      } 
      i = k;
      boolean bool1 = bool;
      if (foundPatternCross(arrayOfInt)) {
        i = k;
        bool1 = bool;
        if (handlePossibleCenter(arrayOfInt, j, n)) {
          i1 = arrayOfInt[0];
          i = i1;
          bool1 = bool;
          if (this.hasSkipped) {
            bool1 = haveMultiplyConfirmedCenters();
            i = i1;
          } 
        } 
      } 
      j += i;
      k = i;
    } 
    FinderPattern[] arrayOfFinderPattern = selectBestPatterns();
    ResultPoint.orderBestPatterns((ResultPoint[])arrayOfFinderPattern);
    return new FinderPatternInfo(arrayOfFinderPattern);
  }
  
  protected final BitMatrix getImage() {
    return this.image;
  }
  
  protected final List<FinderPattern> getPossibleCenters() {
    return this.possibleCenters;
  }
  
  protected final boolean handlePossibleCenter(int[] paramArrayOfint, int paramInt1, int paramInt2) {
    boolean bool = false;
    int i = paramArrayOfint[0] + paramArrayOfint[1] + paramArrayOfint[2] + paramArrayOfint[3] + paramArrayOfint[4];
    paramInt2 = (int)centerFromEnd(paramArrayOfint, paramInt2);
    float f = crossCheckVertical(paramInt1, paramInt2, paramArrayOfint[2], i);
    if (!Float.isNaN(f)) {
      paramInt1 = (int)f;
      float f1 = crossCheckHorizontal(paramInt2, paramInt1, paramArrayOfint[2], i);
      if (!Float.isNaN(f1) && crossCheckDiagonal(paramInt1, (int)f1)) {
        float f2 = i / 7.0F;
        for (paramInt1 = bool; paramInt1 < this.possibleCenters.size(); paramInt1++) {
          FinderPattern finderPattern1 = this.possibleCenters.get(paramInt1);
          if (finderPattern1.aboutEquals(f2, f, f1)) {
            this.possibleCenters.set(paramInt1, finderPattern1.combineEstimate(f, f1, f2));
            // Byte code: goto -> 213
          } 
        } 
        FinderPattern finderPattern = new FinderPattern(f1, f, f2);
        this.possibleCenters.add(finderPattern);
        ResultPointCallback resultPointCallback = this.resultPointCallback;
        if (resultPointCallback != null)
          resultPointCallback.foundPossibleResultPoint(finderPattern); 
        return true;
      } 
    } 
    return false;
  }
  
  @Deprecated
  protected final boolean handlePossibleCenter(int[] paramArrayOfint, int paramInt1, int paramInt2, boolean paramBoolean) {
    return handlePossibleCenter(paramArrayOfint, paramInt1, paramInt2);
  }
  
  @Deprecated
  protected final void shiftCounts2(int[] paramArrayOfint) {
    doShiftCounts2(paramArrayOfint);
  }
  
  private static final class EstimatedModuleComparator implements Comparator<FinderPattern>, Serializable {
    private EstimatedModuleComparator() {}
    
    public int compare(FinderPattern param1FinderPattern1, FinderPattern param1FinderPattern2) {
      return Float.compare(param1FinderPattern1.getEstimatedModuleSize(), param1FinderPattern2.getEstimatedModuleSize());
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\detector\FinderPatternFinder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */