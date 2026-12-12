package com.google.zxing.oned.rss;

import com.google.zxing.NotFoundException;
import com.google.zxing.common.detector.MathUtils;
import com.google.zxing.oned.OneDReader;

public abstract class AbstractRSSReader extends OneDReader {
  private static final float MAX_AVG_VARIANCE = 0.2F;
  
  private static final float MAX_FINDER_PATTERN_RATIO = 0.89285713F;
  
  private static final float MAX_INDIVIDUAL_VARIANCE = 0.45F;
  
  private static final float MIN_FINDER_PATTERN_RATIO = 0.7916667F;
  
  private final int[] dataCharacterCounters;
  
  private final int[] decodeFinderCounters = new int[4];
  
  private final int[] evenCounts;
  
  private final float[] evenRoundingErrors;
  
  private final int[] oddCounts;
  
  private final float[] oddRoundingErrors;
  
  protected AbstractRSSReader() {
    int[] arrayOfInt = new int[8];
    this.dataCharacterCounters = arrayOfInt;
    this.oddRoundingErrors = new float[4];
    this.evenRoundingErrors = new float[4];
    this.oddCounts = new int[arrayOfInt.length / 2];
    this.evenCounts = new int[arrayOfInt.length / 2];
  }
  
  @Deprecated
  protected static int count(int[] paramArrayOfint) {
    return MathUtils.sum(paramArrayOfint);
  }
  
  protected static void decrement(int[] paramArrayOfint, float[] paramArrayOffloat) {
    byte b2 = 0;
    float f = paramArrayOffloat[0];
    byte b1 = 1;
    while (b1 < paramArrayOfint.length) {
      float f2 = paramArrayOffloat[b1];
      float f1 = f;
      if (f2 < f) {
        b2 = b1;
        f1 = f2;
      } 
      b1++;
      f = f1;
    } 
    paramArrayOfint[b2] = paramArrayOfint[b2] - 1;
  }
  
  protected static void increment(int[] paramArrayOfint, float[] paramArrayOffloat) {
    byte b2 = 0;
    float f = paramArrayOffloat[0];
    byte b1 = 1;
    while (b1 < paramArrayOfint.length) {
      float f2 = paramArrayOffloat[b1];
      float f1 = f;
      if (f2 > f) {
        b2 = b1;
        f1 = f2;
      } 
      b1++;
      f = f1;
    } 
    paramArrayOfint[b2] = paramArrayOfint[b2] + 1;
  }
  
  protected static boolean isFinderPattern(int[] paramArrayOfint) {
    boolean bool2 = false;
    int k = paramArrayOfint[0] + paramArrayOfint[1];
    int j = paramArrayOfint[2];
    int i = paramArrayOfint[3];
    float f = k / (j + k + i);
    boolean bool1 = bool2;
    if (f >= 0.7916667F) {
      bool1 = bool2;
      if (f <= 0.89285713F) {
        int n = paramArrayOfint.length;
        k = Integer.MAX_VALUE;
        int m = Integer.MIN_VALUE;
        i = 0;
        while (i < n) {
          int i1 = paramArrayOfint[i];
          j = m;
          if (i1 > m)
            j = i1; 
          m = k;
          if (i1 < k)
            m = i1; 
          i++;
          k = m;
          m = j;
        } 
        bool1 = bool2;
        if (m < k * 10)
          bool1 = true; 
      } 
    } 
    return bool1;
  }
  
  protected static int parseFinderValue(int[] paramArrayOfint, int[][] paramArrayOfint1) throws NotFoundException {
    for (byte b = 0; b < paramArrayOfint1.length; b++) {
      if (patternMatchVariance(paramArrayOfint, paramArrayOfint1[b], 0.45F) < 0.2F)
        return b; 
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  protected final int[] getDataCharacterCounters() {
    return this.dataCharacterCounters;
  }
  
  protected final int[] getDecodeFinderCounters() {
    return this.decodeFinderCounters;
  }
  
  protected final int[] getEvenCounts() {
    return this.evenCounts;
  }
  
  protected final float[] getEvenRoundingErrors() {
    return this.evenRoundingErrors;
  }
  
  protected final int[] getOddCounts() {
    return this.oddCounts;
  }
  
  protected final float[] getOddRoundingErrors() {
    return this.oddRoundingErrors;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\AbstractRSSReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */