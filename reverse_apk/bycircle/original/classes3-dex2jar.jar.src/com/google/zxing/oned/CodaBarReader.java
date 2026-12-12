package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitArray;
import java.util.Arrays;
import java.util.Map;

public final class CodaBarReader extends OneDReader {
  static final char[] ALPHABET = "0123456789-$:/.+ABCD".toCharArray();
  
  private static final String ALPHABET_STRING = "0123456789-$:/.+ABCD";
  
  static final int[] CHARACTER_ENCODINGS = new int[] { 
      3, 6, 9, 96, 18, 66, 33, 36, 48, 72, 
      12, 24, 69, 81, 84, 21, 26, 41, 11, 14 };
  
  private static final float MAX_ACCEPTABLE = 2.0F;
  
  private static final int MIN_CHARACTER_LENGTH = 3;
  
  private static final float PADDING = 1.5F;
  
  private static final char[] STARTEND_ENCODING = new char[] { 'A', 'B', 'C', 'D' };
  
  private int counterLength = 0;
  
  private int[] counters = new int[80];
  
  private final StringBuilder decodeRowResult = new StringBuilder(20);
  
  static boolean arrayContains(char[] paramArrayOfchar, char paramChar) {
    if (paramArrayOfchar != null) {
      int i = paramArrayOfchar.length;
      for (byte b = 0; b < i; b++) {
        if (paramArrayOfchar[b] == paramChar)
          return true; 
      } 
    } 
    return false;
  }
  
  private void counterAppend(int paramInt) {
    int[] arrayOfInt = this.counters;
    int i = this.counterLength;
    arrayOfInt[i] = paramInt;
    paramInt = i + 1;
    this.counterLength = paramInt;
    if (paramInt >= arrayOfInt.length) {
      int[] arrayOfInt1 = new int[paramInt * 2];
      System.arraycopy(arrayOfInt, 0, arrayOfInt1, 0, paramInt);
      this.counters = arrayOfInt1;
    } 
  }
  
  private int findStartPattern() throws NotFoundException {
    for (byte b = 1; b < this.counterLength; b += 2) {
      int i = toNarrowWidePattern(b);
      if (i != -1 && arrayContains(STARTEND_ENCODING, ALPHABET[i])) {
        int j = 0;
        for (i = b; i < b + 7; i++)
          j += this.counters[i]; 
        if (b == 1 || this.counters[b - 1] >= j / 2)
          return b; 
      } 
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private void setCounters(BitArray paramBitArray) throws NotFoundException {
    byte b = 0;
    this.counterLength = 0;
    int i = paramBitArray.getNextUnset(0);
    int j = paramBitArray.getSize();
    if (i < j) {
      boolean bool = true;
      while (i < j) {
        if (paramBitArray.get(i) != bool) {
          b++;
        } else {
          counterAppend(b);
          int k = bool ^ true;
          b = 1;
        } 
        i++;
      } 
      counterAppend(b);
      return;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private int toNarrowWidePattern(int paramInt) {
    int i3 = paramInt + 7;
    if (i3 >= this.counterLength)
      return -1; 
    int[] arrayOfInt = this.counters;
    int i2 = Integer.MAX_VALUE;
    boolean bool = false;
    int j = paramInt;
    int m = Integer.MAX_VALUE;
    int i;
    for (i = 0; j < i3; i = i6) {
      int i5 = arrayOfInt[j];
      int i4 = m;
      if (i5 < m)
        i4 = i5; 
      int i6 = i;
      if (i5 > i)
        i6 = i5; 
      j += 2;
      m = i4;
    } 
    int i1 = (m + i) / 2;
    j = paramInt + 1;
    i = 0;
    m = i2;
    while (j < i3) {
      int i6 = arrayOfInt[j];
      int i4 = m;
      if (i6 < m)
        i4 = i6; 
      int i5 = i;
      if (i6 > i)
        i5 = i6; 
      j += 2;
      m = i4;
      i = i5;
    } 
    int n = (m + i) / 2;
    int k = 128;
    j = 0;
    i = 0;
    while (true) {
      m = bool;
      if (j < 7) {
        int i4;
        if ((j & 0x1) == 0) {
          i4 = i1;
        } else {
          i4 = n;
        } 
        k >>= 1;
        m = i;
        if (arrayOfInt[paramInt + j] > i4)
          m = i | k; 
        j++;
        i = m;
        continue;
      } 
      break;
    } 
    while (true) {
      arrayOfInt = CHARACTER_ENCODINGS;
      if (m < arrayOfInt.length) {
        if (arrayOfInt[m] == i)
          return m; 
        m++;
        continue;
      } 
      return -1;
    } 
  }
  
  private void validatePattern(int paramInt) throws NotFoundException {
    int[] arrayOfInt2 = new int[4];
    boolean bool = false;
    arrayOfInt2[0] = 0;
    arrayOfInt2[1] = 0;
    arrayOfInt2[2] = 0;
    arrayOfInt2[3] = 0;
    int[] arrayOfInt1 = new int[4];
    arrayOfInt1[0] = 0;
    arrayOfInt1[1] = 0;
    arrayOfInt1[2] = 0;
    arrayOfInt1[3] = 0;
    int k = this.decodeRowResult.length() - 1;
    int j = paramInt;
    int i = 0;
    while (true) {
      int m = 6;
      if (i <= k) {
        int n = CHARACTER_ENCODINGS[this.decodeRowResult.charAt(i)];
        while (m >= 0) {
          int i1 = (m & 0x1) + (n & 0x1) * 2;
          arrayOfInt2[i1] = arrayOfInt2[i1] + this.counters[j + m];
          arrayOfInt1[i1] = arrayOfInt1[i1] + 1;
          n >>= 1;
          m--;
        } 
        j += 8;
        i++;
        continue;
      } 
      float[] arrayOfFloat1 = new float[4];
      float[] arrayOfFloat2 = new float[4];
      for (i = 0; i < 2; i++) {
        arrayOfFloat2[i] = 0.0F;
        int n = i + 2;
        float f2 = arrayOfInt2[i] / arrayOfInt1[i];
        m = arrayOfInt2[n];
        float f1 = m;
        j = arrayOfInt1[n];
        f1 = (f2 + f1 / j) / 2.0F;
        arrayOfFloat2[n] = f1;
        arrayOfFloat1[i] = f1;
        arrayOfFloat1[n] = (m * 2.0F + 1.5F) / j;
      } 
      i = paramInt;
      for (paramInt = bool; paramInt <= k; paramInt++) {
        m = CHARACTER_ENCODINGS[this.decodeRowResult.charAt(paramInt)];
        j = 6;
        while (j >= 0) {
          int n = (j & 0x1) + (m & 0x1) * 2;
          float f = this.counters[i + j];
          if (f >= arrayOfFloat2[n] && f <= arrayOfFloat1[n]) {
            m >>= 1;
            j--;
            continue;
          } 
          throw NotFoundException.getNotFoundInstance();
        } 
        i += 8;
      } 
      return;
    } 
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException {
    Arrays.fill(this.counters, 0);
    setCounters(paramBitArray);
    int j = findStartPattern();
    this.decodeRowResult.setLength(0);
    int i = j;
    while (true) {
      int k = toNarrowWidePattern(i);
      if (k != -1) {
        this.decodeRowResult.append((char)k);
        int m = i + 8;
        if ((this.decodeRowResult.length() > 1 && arrayContains(STARTEND_ENCODING, ALPHABET[k])) || m >= this.counterLength) {
          int[] arrayOfInt = this.counters;
          int n = i + 7;
          int i1 = arrayOfInt[n];
          k = -8;
          i = 0;
          while (k < -1) {
            i += this.counters[m + k];
            k++;
          } 
          if (m >= this.counterLength || i1 >= i / 2) {
            validatePattern(j);
            for (i = 0; i < this.decodeRowResult.length(); i++) {
              StringBuilder stringBuilder = this.decodeRowResult;
              stringBuilder.setCharAt(i, ALPHABET[stringBuilder.charAt(i)]);
            } 
            char c = this.decodeRowResult.charAt(0);
            char[] arrayOfChar = STARTEND_ENCODING;
            if (arrayContains(arrayOfChar, c)) {
              StringBuilder stringBuilder = this.decodeRowResult;
              if (arrayContains(arrayOfChar, stringBuilder.charAt(stringBuilder.length() - 1))) {
                if (this.decodeRowResult.length() > 3) {
                  if (paramMap == null || !paramMap.containsKey(DecodeHintType.RETURN_CODABAR_START_END)) {
                    stringBuilder = this.decodeRowResult;
                    stringBuilder.deleteCharAt(stringBuilder.length() - 1);
                    this.decodeRowResult.deleteCharAt(0);
                  } 
                  k = 0;
                  i = 0;
                  while (k < j) {
                    i += this.counters[k];
                    k++;
                  } 
                  float f1 = i;
                  while (j < n) {
                    i += this.counters[j];
                    j++;
                  } 
                  float f2 = i;
                  String str = this.decodeRowResult.toString();
                  float f3 = paramInt;
                  ResultPoint resultPoint2 = new ResultPoint(f1, f3);
                  ResultPoint resultPoint1 = new ResultPoint(f2, f3);
                  BarcodeFormat barcodeFormat = BarcodeFormat.CODABAR;
                  Result result = new Result(str, null, new ResultPoint[] { resultPoint2, resultPoint1 }, barcodeFormat);
                  result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]F0");
                  return result;
                } 
                throw NotFoundException.getNotFoundInstance();
              } 
              throw NotFoundException.getNotFoundInstance();
            } 
            throw NotFoundException.getNotFoundInstance();
          } 
          throw NotFoundException.getNotFoundInstance();
        } 
        i = m;
        continue;
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\CodaBarReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */