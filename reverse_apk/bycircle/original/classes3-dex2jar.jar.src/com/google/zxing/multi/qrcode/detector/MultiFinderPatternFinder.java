package com.google.zxing.multi.qrcode.detector;

import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.ResultPointCallback;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.detector.FinderPattern;
import com.google.zxing.qrcode.detector.FinderPatternFinder;
import com.google.zxing.qrcode.detector.FinderPatternInfo;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Map;

public final class MultiFinderPatternFinder extends FinderPatternFinder {
  private static final float DIFF_MODSIZE_CUTOFF = 0.5F;
  
  private static final float DIFF_MODSIZE_CUTOFF_PERCENT = 0.05F;
  
  private static final FinderPattern[][] EMPTY_FP_2D_ARRAY;
  
  private static final FinderPattern[] EMPTY_FP_ARRAY;
  
  private static final FinderPatternInfo[] EMPTY_RESULT_ARRAY = new FinderPatternInfo[0];
  
  private static final float MAX_MODULE_COUNT_PER_EDGE = 180.0F;
  
  private static final float MIN_MODULE_COUNT_PER_EDGE = 9.0F;
  
  static {
    EMPTY_FP_ARRAY = new FinderPattern[0];
    EMPTY_FP_2D_ARRAY = new FinderPattern[0][];
  }
  
  public MultiFinderPatternFinder(BitMatrix paramBitMatrix, ResultPointCallback paramResultPointCallback) {
    super(paramBitMatrix, paramResultPointCallback);
  }
  
  private FinderPattern[][] selectMultipleBestPatterns() throws NotFoundException {
    ArrayList<FinderPattern> arrayList = new ArrayList();
    Iterator<FinderPattern> iterator = getPossibleCenters().iterator();
    while (true) {
      boolean bool = iterator.hasNext();
      byte b = 2;
      if (bool) {
        FinderPattern finderPattern = iterator.next();
        if (finderPattern.getCount() >= 2)
          arrayList.add(finderPattern); 
        continue;
      } 
      int i = arrayList.size();
      if (i >= 3) {
        if (i == 3)
          return new FinderPattern[][] { arrayList.<FinderPattern>toArray(EMPTY_FP_ARRAY) }; 
        Collections.sort(arrayList, new ModuleSizeComparator());
        ArrayList<FinderPattern[]> arrayList1 = new ArrayList();
        byte b1 = 0;
        while (b1 < i - 2) {
          byte b2;
          int j;
          FinderPattern[] arrayOfFinderPattern2;
          FinderPattern finderPattern = arrayList.get(b1);
          if (finderPattern == null) {
            b2 = b;
            j = i;
            ArrayList<FinderPattern> arrayList2 = arrayList;
          } else {
            int k = b1 + 1;
            while (true) {
              ArrayList<FinderPattern> arrayList2 = arrayList;
              j = i;
              b2 = b;
              if (k < i - 1) {
                FinderPattern finderPattern1 = arrayList.get(k);
                if (finderPattern1 == null) {
                  b2 = b;
                  j = i;
                  arrayList2 = arrayList;
                  continue;
                } 
                float f = (finderPattern.getEstimatedModuleSize() - finderPattern1.getEstimatedModuleSize()) / Math.min(finderPattern.getEstimatedModuleSize(), finderPattern1.getEstimatedModuleSize());
                if (Math.abs(finderPattern.getEstimatedModuleSize() - finderPattern1.getEstimatedModuleSize()) > 0.5F && f >= 0.05F) {
                  arrayList2 = arrayList;
                  j = i;
                  b2 = b;
                  break;
                } 
                int m = k + 1;
                while (true) {
                  arrayList2 = arrayList;
                  j = i;
                  b2 = b;
                  if (m < i) {
                    FinderPattern finderPattern2 = arrayList.get(m);
                    if (finderPattern2 != null) {
                      f = (finderPattern1.getEstimatedModuleSize() - finderPattern2.getEstimatedModuleSize()) / Math.min(finderPattern1.getEstimatedModuleSize(), finderPattern2.getEstimatedModuleSize());
                      if (Math.abs(finderPattern1.getEstimatedModuleSize() - finderPattern2.getEstimatedModuleSize()) > 0.5F && f >= 0.05F) {
                        b = 2;
                        break;
                      } 
                      arrayOfFinderPattern2 = new FinderPattern[3];
                      arrayOfFinderPattern2[0] = finderPattern;
                      arrayOfFinderPattern2[1] = finderPattern1;
                      b = 2;
                      arrayOfFinderPattern2[2] = finderPattern2;
                      ResultPoint.orderBestPatterns((ResultPoint[])arrayOfFinderPattern2);
                      FinderPatternInfo finderPatternInfo = new FinderPatternInfo(arrayOfFinderPattern2);
                      float f2 = ResultPoint.distance((ResultPoint)finderPatternInfo.getTopLeft(), (ResultPoint)finderPatternInfo.getBottomLeft());
                      f = ResultPoint.distance((ResultPoint)finderPatternInfo.getTopRight(), (ResultPoint)finderPatternInfo.getBottomLeft());
                      float f1 = ResultPoint.distance((ResultPoint)finderPatternInfo.getTopLeft(), (ResultPoint)finderPatternInfo.getTopRight());
                      float f3 = (f2 + f1) / finderPattern.getEstimatedModuleSize() * 2.0F;
                      if (f3 <= 180.0F && f3 >= 9.0F && Math.abs((f2 - f1) / Math.min(f2, f1)) < 0.1F) {
                        double d2 = f2;
                        double d1 = f1;
                        f1 = (float)Math.sqrt(d2 * d2 + d1 * d1);
                        if (Math.abs((f - f1) / Math.min(f, f1)) < 0.1F)
                          arrayList1.add(arrayOfFinderPattern2); 
                      } 
                    } 
                    m++;
                    continue;
                  } 
                  FinderPattern[] arrayOfFinderPattern = arrayOfFinderPattern2;
                  i = j;
                  b = b2;
                  break;
                } 
                k++;
                continue;
              } 
              break;
            } 
          } 
          b1++;
          i = j;
          b = b2;
          FinderPattern[] arrayOfFinderPattern1 = arrayOfFinderPattern2;
        } 
        if (!arrayList1.isEmpty())
          return arrayList1.<FinderPattern[]>toArray(EMPTY_FP_2D_ARRAY); 
        throw NotFoundException.getNotFoundInstance();
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  public FinderPatternInfo[] findMulti(Map<DecodeHintType, ?> paramMap) throws NotFoundException {
    boolean bool = false;
    if (paramMap != null && paramMap.containsKey(DecodeHintType.TRY_HARDER)) {
      i = 1;
    } else {
      i = 0;
    } 
    BitMatrix bitMatrix = getImage();
    int n = bitMatrix.getHeight();
    int i1 = bitMatrix.getWidth();
    int k = n * 3 / 388;
    if (k < 3 || i)
      k = 3; 
    int[] arrayOfInt = new int[5];
    int m;
    for (m = k - 1; m < n; m += k) {
      doClearCounts(arrayOfInt);
      byte b = 0;
      i = 0;
      while (b < i1) {
        if (bitMatrix.get(b, m)) {
          int i2 = i;
          if ((i & 0x1) == 1)
            i2 = i + 1; 
          arrayOfInt[i2] = arrayOfInt[i2] + 1;
          i = i2;
        } else if ((i & 0x1) == 0) {
          if (i == 4) {
            if (foundPatternCross(arrayOfInt) && handlePossibleCenter(arrayOfInt, m, b)) {
              doClearCounts(arrayOfInt);
              i = 0;
            } else {
              doShiftCounts2(arrayOfInt);
              i = 3;
            } 
          } else {
            arrayOfInt[++i] = arrayOfInt[i] + 1;
          } 
        } else {
          arrayOfInt[i] = arrayOfInt[i] + 1;
        } 
        b++;
      } 
      if (foundPatternCross(arrayOfInt))
        handlePossibleCenter(arrayOfInt, m, i1); 
    } 
    FinderPattern[][] arrayOfFinderPattern = selectMultipleBestPatterns();
    ArrayList<FinderPatternInfo> arrayList = new ArrayList();
    int j = arrayOfFinderPattern.length;
    for (int i = bool; i < j; i++) {
      FinderPattern[] arrayOfFinderPattern1 = arrayOfFinderPattern[i];
      ResultPoint.orderBestPatterns((ResultPoint[])arrayOfFinderPattern1);
      arrayList.add(new FinderPatternInfo(arrayOfFinderPattern1));
    } 
    return arrayList.isEmpty() ? EMPTY_RESULT_ARRAY : arrayList.<FinderPatternInfo>toArray(EMPTY_RESULT_ARRAY);
  }
  
  private static final class ModuleSizeComparator implements Comparator<FinderPattern>, Serializable {
    private ModuleSizeComparator() {}
    
    public int compare(FinderPattern param1FinderPattern1, FinderPattern param1FinderPattern2) {
      boolean bool;
      double d = (param1FinderPattern2.getEstimatedModuleSize() - param1FinderPattern1.getEstimatedModuleSize());
      if (d < 0.0D) {
        bool = true;
      } else if (d > 0.0D) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\multi\qrcode\detector\MultiFinderPatternFinder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */