package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitArray;
import java.util.Map;

public final class ITFReader extends OneDReader {
  private static final int[] DEFAULT_ALLOWED_LENGTHS = new int[] { 6, 8, 10, 12, 14 };
  
  private static final int[][] END_PATTERN_REVERSED;
  
  private static final float MAX_AVG_VARIANCE = 0.38F;
  
  private static final float MAX_INDIVIDUAL_VARIANCE = 0.5F;
  
  private static final int N = 1;
  
  private static final int[][] PATTERNS;
  
  private static final int[] START_PATTERN = new int[] { 1, 1, 1, 1 };
  
  private static final int W = 3;
  
  private static final int w = 2;
  
  private int narrowLineWidth = -1;
  
  static {
    int[] arrayOfInt1 = { 1, 1, 3 };
    END_PATTERN_REVERSED = new int[][] { { 1, 1, 2 }, arrayOfInt1 };
    int[] arrayOfInt15 = { 1, 1, 2, 2, 1 };
    int[] arrayOfInt18 = { 2, 1, 1, 1, 2 };
    int[] arrayOfInt11 = { 1, 2, 1, 1, 2 };
    int[] arrayOfInt8 = { 2, 2, 1, 1, 1 };
    int[] arrayOfInt2 = { 1, 1, 2, 1, 2 };
    int[] arrayOfInt3 = { 2, 1, 2, 1, 1 };
    int[] arrayOfInt10 = { 1, 2, 2, 1, 1 };
    int[] arrayOfInt9 = { 1, 1, 1, 2, 2 };
    int[] arrayOfInt6 = { 2, 1, 1, 2, 1 };
    int[] arrayOfInt4 = { 1, 2, 1, 2, 1 };
    int[] arrayOfInt16 = { 1, 1, 3, 3, 1 };
    int[] arrayOfInt12 = { 3, 1, 1, 1, 3 };
    int[] arrayOfInt13 = { 1, 3, 1, 1, 3 };
    arrayOfInt1 = new int[] { 3, 3, 1, 1, 1 };
    int[] arrayOfInt5 = { 1, 1, 3, 1, 3 };
    int[] arrayOfInt14 = { 1, 3, 3, 1, 1 };
    int[] arrayOfInt7 = { 1, 1, 1, 3, 3 };
    int[] arrayOfInt17 = { 1, 3, 1, 3, 1 };
    PATTERNS = new int[][] { 
        arrayOfInt15, arrayOfInt18, arrayOfInt11, arrayOfInt8, arrayOfInt2, arrayOfInt3, arrayOfInt10, arrayOfInt9, arrayOfInt6, arrayOfInt4, 
        arrayOfInt16, arrayOfInt12, arrayOfInt13, arrayOfInt1, arrayOfInt5, { 3, 1, 3, 1, 1 }, arrayOfInt14, arrayOfInt7, { 3, 1, 1, 3, 1 }, arrayOfInt17 };
  }
  
  private static int decodeDigit(int[] paramArrayOfint) throws NotFoundException {
    int i = PATTERNS.length;
    float f = 0.38F;
    byte b = 0;
    byte b1 = -1;
    while (b < i) {
      float f1;
      float f2 = patternMatchVariance(paramArrayOfint, PATTERNS[b], 0.5F);
      if (f2 < f) {
        b1 = b;
        f1 = f2;
      } else {
        f1 = f;
        if (f2 == f) {
          b1 = -1;
          f1 = f;
        } 
      } 
      b++;
      f = f1;
    } 
    if (b1 >= 0)
      return b1 % 10; 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private int[] decodeEnd(BitArray paramBitArray) throws NotFoundException {
    paramBitArray.reverse();
    try {
      int[] arrayOfInt;
      int i = skipWhiteSpace(paramBitArray);
      try {
        arrayOfInt = findGuardPattern(paramBitArray, i, END_PATTERN_REVERSED[0]);
      } catch (NotFoundException notFoundException) {
        arrayOfInt = findGuardPattern(paramBitArray, i, END_PATTERN_REVERSED[1]);
      } 
      validateQuietZone(paramBitArray, arrayOfInt[0]);
      i = arrayOfInt[0];
      arrayOfInt[0] = paramBitArray.getSize() - arrayOfInt[1];
      arrayOfInt[1] = paramBitArray.getSize() - i;
      return arrayOfInt;
    } finally {
      paramBitArray.reverse();
    } 
  }
  
  private static void decodeMiddle(BitArray paramBitArray, int paramInt1, int paramInt2, StringBuilder paramStringBuilder) throws NotFoundException {
    int[] arrayOfInt2 = new int[10];
    int[] arrayOfInt3 = new int[5];
    int[] arrayOfInt1 = new int[5];
    label16: while (paramInt1 < paramInt2) {
      recordPattern(paramBitArray, paramInt1, arrayOfInt2);
      byte b = 0;
      int i;
      for (i = 0; i < 5; i++) {
        int j = i * 2;
        arrayOfInt3[i] = arrayOfInt2[j];
        arrayOfInt1[i] = arrayOfInt2[j + 1];
      } 
      paramStringBuilder.append((char)(decodeDigit(arrayOfInt3) + 48));
      paramStringBuilder.append((char)(decodeDigit(arrayOfInt1) + 48));
      i = paramInt1;
      while (true) {
        paramInt1 = i;
        if (b < 10) {
          i += arrayOfInt2[b];
          b++;
          continue;
        } 
        continue label16;
      } 
    } 
  }
  
  private int[] decodeStart(BitArray paramBitArray) throws NotFoundException {
    int[] arrayOfInt = findGuardPattern(paramBitArray, skipWhiteSpace(paramBitArray), START_PATTERN);
    int j = arrayOfInt[1];
    int i = arrayOfInt[0];
    this.narrowLineWidth = (j - i) / 4;
    validateQuietZone(paramBitArray, i);
    return arrayOfInt;
  }
  
  private static int[] findGuardPattern(BitArray paramBitArray, int paramInt, int[] paramArrayOfint) throws NotFoundException {
    int k = paramArrayOfint.length;
    int[] arrayOfInt = new int[k];
    int m = paramBitArray.getSize();
    int j = paramInt;
    boolean bool = false;
    byte b = 0;
    int i = paramInt;
    paramInt = j;
    while (i < m) {
      if (paramBitArray.get(i) != bool) {
        arrayOfInt[b] = arrayOfInt[b] + 1;
      } else {
        if (b == k - 1) {
          if (patternMatchVariance(arrayOfInt, paramArrayOfint, 0.5F) < 0.38F)
            return new int[] { paramInt, i }; 
          paramInt += arrayOfInt[0] + arrayOfInt[1];
          j = b - 1;
          System.arraycopy(arrayOfInt, 2, arrayOfInt, 0, j);
          arrayOfInt[j] = 0;
          arrayOfInt[b] = 0;
          b--;
        } else {
          b++;
        } 
        arrayOfInt[b] = 1;
        int n = bool ^ true;
      } 
      i++;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static int skipWhiteSpace(BitArray paramBitArray) throws NotFoundException {
    int j = paramBitArray.getSize();
    int i = paramBitArray.getNextSet(0);
    if (i != j)
      return i; 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private void validateQuietZone(BitArray paramBitArray, int paramInt) throws NotFoundException {
    int i = Math.min(this.narrowLineWidth * 10, paramInt);
    while (i > 0 && --paramInt >= 0 && !paramBitArray.get(paramInt)) {
      i--;
      paramInt--;
    } 
    if (i == 0)
      return; 
    throw NotFoundException.getNotFoundInstance();
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws FormatException, NotFoundException {
    int[] arrayOfInt1;
    boolean bool;
    int[] arrayOfInt3 = decodeStart(paramBitArray);
    int[] arrayOfInt2 = decodeEnd(paramBitArray);
    StringBuilder stringBuilder = new StringBuilder(20);
    decodeMiddle(paramBitArray, arrayOfInt3[1], arrayOfInt2[0], stringBuilder);
    String str = stringBuilder.toString();
    if (paramMap != null) {
      int[] arrayOfInt = (int[])paramMap.get(DecodeHintType.ALLOWED_LENGTHS);
    } else {
      paramBitArray = null;
    } 
    BitArray bitArray = paramBitArray;
    if (paramBitArray == null)
      arrayOfInt1 = DEFAULT_ALLOWED_LENGTHS; 
    int j = str.length();
    int k = arrayOfInt1.length;
    byte b = 0;
    int i = 0;
    while (true) {
      if (b < k) {
        int n = arrayOfInt1[b];
        if (j == n) {
          boolean bool1 = true;
          break;
        } 
        int m = i;
        if (n > i)
          m = n; 
        b++;
        i = m;
        continue;
      } 
      bool = false;
      break;
    } 
    b = bool;
    if (!bool) {
      b = bool;
      if (j > i)
        b = 1; 
    } 
    if (b != 0) {
      float f2 = arrayOfInt3[1];
      float f1 = paramInt;
      ResultPoint resultPoint1 = new ResultPoint(f2, f1);
      ResultPoint resultPoint2 = new ResultPoint(arrayOfInt2[0], f1);
      BarcodeFormat barcodeFormat = BarcodeFormat.ITF;
      Result result = new Result(str, null, new ResultPoint[] { resultPoint1, resultPoint2 }, barcodeFormat);
      result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]I0");
      return result;
    } 
    throw FormatException.getFormatInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\ITFReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */