package com.google.zxing.oned;

import com.google.zxing.BinaryBitmap;
import com.google.zxing.ChecksumException;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.Reader;
import com.google.zxing.ReaderException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitArray;
import java.util.Arrays;
import java.util.EnumMap;
import java.util.Map;

public abstract class OneDReader implements Reader {
  private Result doDecode(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException {
    byte b1;
    int m = paramBinaryBitmap.getWidth();
    int n = paramBinaryBitmap.getHeight();
    BitArray bitArray = new BitArray(m);
    byte b2 = 1;
    if (paramMap != null && paramMap.containsKey(DecodeHintType.TRY_HARDER)) {
      i = 1;
    } else {
      i = 0;
    } 
    if (i) {
      j = 8;
    } else {
      j = 5;
    } 
    int i1 = Math.max(1, n >> j);
    if (i) {
      b1 = n;
    } else {
      b1 = 15;
    } 
    int i2 = n / 2;
    int k = 0;
    int j = b2;
    int i = m;
    label72: while (true) {
      if (k < b1) {
        int i3 = k + 1;
        m = i3 / 2;
        if ((k & 0x1) == 0) {
          k = m;
        } else {
          k = -m;
        } 
        int i4 = k * i1 + i2;
        if (i4 >= 0 && i4 < n) {
          try {
            BitArray bitArray1 = paramBinaryBitmap.getBlackRow(i4, bitArray);
            b2 = 0;
            k = i;
            while (true) {
              Map<DecodeHintType, ?> map1;
              ResultPoint resultPoint;
              Map<DecodeHintType, ?> map2 = paramMap;
              i = k;
              bitArray = bitArray1;
              m = j;
              if (b2 < 2) {
                map1 = paramMap;
                if (b2 == j) {
                  bitArray1.reverse();
                  map1 = paramMap;
                  if (paramMap != null) {
                    map1 = paramMap;
                    if (paramMap.containsKey(DecodeHintType.NEED_RESULT_POINT_CALLBACK)) {
                      map1 = new EnumMap<>(DecodeHintType.class);
                      map1.putAll(paramMap);
                      map1.remove(DecodeHintType.NEED_RESULT_POINT_CALLBACK);
                    } 
                  } 
                } 
                try {
                  Result result = decodeRow(i4, bitArray1, map1);
                  if (b2 == j) {
                    ResultMetadataType resultMetadataType = ResultMetadataType.ORIENTATION;
                    try {
                      result.putMetadata(resultMetadataType, Integer.valueOf(180));
                      ResultPoint[] arrayOfResultPoint = result.getResultPoints();
                      if (arrayOfResultPoint != null) {
                        resultPoint = new ResultPoint();
                        float f = k;
                        try {
                          float f1 = arrayOfResultPoint[0].getX();
                          try {
                            this(f - f1 - 1.0F, arrayOfResultPoint[0].getY());
                            arrayOfResultPoint[0] = resultPoint;
                            i = 1;
                            try {
                              arrayOfResultPoint[1] = new ResultPoint(f - arrayOfResultPoint[1].getX() - 1.0F, arrayOfResultPoint[1].getY());
                              return result;
                            } catch (ReaderException null) {}
                            b2++;
                            Map<DecodeHintType, ?> map = map1;
                            j = i;
                            continue;
                          } catch (ReaderException null) {}
                        } catch (ReaderException null) {}
                      } else {
                        return (Result)readerException;
                      } 
                    } catch (ReaderException readerException) {}
                    i = 1;
                  } else {
                    return (Result)readerException;
                  } 
                } catch (ReaderException readerException) {
                  i = j;
                } 
              } else {
                k = i3;
                j = m;
                ResultPoint resultPoint1 = resultPoint;
                continue label72;
              } 
              b2++;
              paramMap = map1;
              j = i;
            } 
          } catch (NotFoundException notFoundException) {
            Map<DecodeHintType, ?> map = paramMap;
            m = j;
            continue;
          } 
          break;
        } 
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  protected static float patternMatchVariance(int[] paramArrayOfint1, int[] paramArrayOfint2, float paramFloat) {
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
    float f2 = j;
    float f3 = f2 / i;
    float f1 = 0.0F;
    for (i = bool; i < k; i++) {
      j = paramArrayOfint1[i];
      float f5 = paramArrayOfint2[i] * f3;
      float f4 = j;
      if (f4 > f5) {
        f4 -= f5;
      } else {
        f4 = f5 - f4;
      } 
      if (f4 > paramFloat * f3)
        return Float.POSITIVE_INFINITY; 
      f1 += f4;
    } 
    return f1 / f2;
  }
  
  protected static void recordPattern(BitArray paramBitArray, int paramInt, int[] paramArrayOfint) throws NotFoundException {
    int j = paramArrayOfint.length;
    int i = 0;
    Arrays.fill(paramArrayOfint, 0, j, 0);
    int k = paramBitArray.getSize();
    if (paramInt < k) {
      int n = paramBitArray.get(paramInt) ^ true;
      int m = paramInt;
      paramInt = i;
      while (true) {
        i = paramInt;
        if (m < k) {
          if (paramBitArray.get(m) != n) {
            paramArrayOfint[paramInt] = paramArrayOfint[paramInt] + 1;
          } else {
            if (++paramInt == j) {
              i = paramInt;
              break;
            } 
            paramArrayOfint[paramInt] = 1;
            n ^= 0x1;
          } 
          m++;
          continue;
        } 
        break;
      } 
      if (i == j || (i == j - 1 && m == k))
        return; 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  protected static void recordPatternInReverse(BitArray paramBitArray, int paramInt, int[] paramArrayOfint) throws NotFoundException {
    int i = paramArrayOfint.length;
    boolean bool = paramBitArray.get(paramInt);
    while (paramInt > 0 && i >= 0) {
      int j = paramInt - 1;
      paramInt = j;
      if (paramBitArray.get(j) != bool) {
        i--;
        int k = bool ^ true;
        paramInt = j;
      } 
    } 
    if (i < 0) {
      recordPattern(paramBitArray, paramInt + 1, paramArrayOfint);
      return;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  public Result decode(BinaryBitmap paramBinaryBitmap) throws NotFoundException, FormatException {
    return decode(paramBinaryBitmap, null);
  }
  
  public Result decode(BinaryBitmap paramBinaryBitmap, Map<DecodeHintType, ?> paramMap) throws NotFoundException, FormatException {
    try {
      return doDecode(paramBinaryBitmap, paramMap);
    } catch (NotFoundException notFoundException) {
      ResultPoint[] arrayOfResultPoint;
      if (paramMap != null && paramMap.containsKey(DecodeHintType.TRY_HARDER) && paramBinaryBitmap.isRotateSupported()) {
        paramBinaryBitmap = paramBinaryBitmap.rotateCounterClockwise();
        Result result = doDecode(paramBinaryBitmap, paramMap);
        Map map = result.getResultMetadata();
        int j = 270;
        int i = j;
        if (map != null) {
          i = j;
          if (map.containsKey(ResultMetadataType.ORIENTATION))
            i = (((Integer)map.get(ResultMetadataType.ORIENTATION)).intValue() + 270) % 360; 
        } 
        result.putMetadata(ResultMetadataType.ORIENTATION, Integer.valueOf(i));
        arrayOfResultPoint = result.getResultPoints();
        if (arrayOfResultPoint != null) {
          j = paramBinaryBitmap.getHeight();
          for (i = 0; i < arrayOfResultPoint.length; i++)
            arrayOfResultPoint[i] = new ResultPoint(j - arrayOfResultPoint[i].getY() - 1.0F, arrayOfResultPoint[i].getX()); 
        } 
        return result;
      } 
      throw arrayOfResultPoint;
    } 
  }
  
  public abstract Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException, ChecksumException, FormatException;
  
  public void reset() {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\OneDReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */