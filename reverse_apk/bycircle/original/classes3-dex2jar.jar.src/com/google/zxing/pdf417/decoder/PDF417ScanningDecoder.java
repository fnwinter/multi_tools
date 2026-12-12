package com.google.zxing.pdf417.decoder;

import com.google.zxing.ChecksumException;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.detector.MathUtils;
import com.google.zxing.pdf417.PDF417Common;
import com.google.zxing.pdf417.decoder.ec.ErrorCorrection;
import java.util.ArrayList;
import java.util.Formatter;

public final class PDF417ScanningDecoder {
  private static final int CODEWORD_SKEW_SIZE = 2;
  
  private static final int MAX_EC_CODEWORDS = 512;
  
  private static final int MAX_ERRORS = 3;
  
  private static final ErrorCorrection errorCorrection = new ErrorCorrection();
  
  private static BoundingBox adjustBoundingBox(DetectionResultRowIndicatorColumn paramDetectionResultRowIndicatorColumn) throws NotFoundException {
    int j;
    if (paramDetectionResultRowIndicatorColumn == null)
      return null; 
    int[] arrayOfInt = paramDetectionResultRowIndicatorColumn.getRowHeights();
    if (arrayOfInt == null)
      return null; 
    int n = getMax(arrayOfInt);
    int m = arrayOfInt.length;
    boolean bool = false;
    int k = 0;
    int i = 0;
    while (true) {
      j = i;
      if (k < m) {
        j = arrayOfInt[k];
        i += n - j;
        if (j > 0) {
          j = i;
          break;
        } 
        k++;
        continue;
      } 
      break;
    } 
    Codeword[] arrayOfCodeword = paramDetectionResultRowIndicatorColumn.getCodewords();
    i = 0;
    k = j;
    while (k > 0 && arrayOfCodeword[i] == null) {
      k--;
      i++;
    } 
    m = arrayOfInt.length - 1;
    i = bool;
    while (true) {
      j = i;
      if (m >= 0) {
        j = arrayOfInt[m];
        i += n - j;
        if (j > 0) {
          j = i;
          break;
        } 
        m--;
        continue;
      } 
      break;
    } 
    for (i = arrayOfCodeword.length - 1; j > 0 && arrayOfCodeword[i] == null; i--)
      j--; 
    return paramDetectionResultRowIndicatorColumn.getBoundingBox().addMissingRows(k, j, paramDetectionResultRowIndicatorColumn.isLeft());
  }
  
  private static void adjustCodewordCount(DetectionResult paramDetectionResult, BarcodeValue[][] paramArrayOfBarcodeValue) throws NotFoundException {
    BarcodeValue barcodeValue = paramArrayOfBarcodeValue[0][1];
    int[] arrayOfInt = barcodeValue.getValue();
    int i = paramDetectionResult.getBarcodeColumnCount() * paramDetectionResult.getBarcodeRowCount() - getNumberOfECCodeWords(paramDetectionResult.getBarcodeECLevel());
    if (arrayOfInt.length == 0) {
      if (i >= 1 && i <= 928) {
        barcodeValue.setValue(i);
      } else {
        throw NotFoundException.getNotFoundInstance();
      } 
    } else if (arrayOfInt[0] != i && i >= 1 && i <= 928) {
      barcodeValue.setValue(i);
    } 
  }
  
  private static int adjustCodewordStartColumn(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, boolean paramBoolean, int paramInt3, int paramInt4) {
    byte b1;
    if (paramBoolean) {
      b1 = -1;
    } else {
      b1 = 1;
    } 
    byte b2 = 0;
    int i = paramInt3;
    while (b2 < 2) {
      while ((paramBoolean ? (i >= paramInt1) : (i < paramInt2)) && paramBoolean == paramBitMatrix.get(i, paramInt4)) {
        if (Math.abs(paramInt3 - i) > 2)
          return paramInt3; 
        i += b1;
      } 
      b1 = -b1;
      int j = paramBoolean ^ true;
      b2++;
    } 
    return i;
  }
  
  private static boolean checkCodewordSkew(int paramInt1, int paramInt2, int paramInt3) {
    boolean bool;
    if (paramInt2 - 2 <= paramInt1 && paramInt1 <= paramInt3 + 2) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static int correctErrors(int[] paramArrayOfint1, int[] paramArrayOfint2, int paramInt) throws ChecksumException {
    if ((paramArrayOfint2 == null || paramArrayOfint2.length <= paramInt / 2 + 3) && paramInt >= 0 && paramInt <= 512)
      return errorCorrection.decode(paramArrayOfint1, paramInt, paramArrayOfint2); 
    throw ChecksumException.getChecksumInstance();
  }
  
  private static BarcodeValue[][] createBarcodeMatrix(DetectionResult paramDetectionResult) {
    BarcodeValue[][] arrayOfBarcodeValue = new BarcodeValue[paramDetectionResult.getBarcodeRowCount()][paramDetectionResult.getBarcodeColumnCount() + 2];
    byte b1 = 0;
    while (b1 < arrayOfBarcodeValue.length) {
      byte b = 0;
      while (true) {
        BarcodeValue[] arrayOfBarcodeValue1 = arrayOfBarcodeValue[b1];
        if (b < arrayOfBarcodeValue1.length) {
          arrayOfBarcodeValue1[b] = new BarcodeValue();
          b++;
          continue;
        } 
        b1++;
      } 
    } 
    DetectionResultColumn[] arrayOfDetectionResultColumn = paramDetectionResult.getDetectionResultColumns();
    int i = arrayOfDetectionResultColumn.length;
    byte b2 = 0;
    b1 = 0;
    while (b2 < i) {
      DetectionResultColumn detectionResultColumn = arrayOfDetectionResultColumn[b2];
      if (detectionResultColumn != null)
        for (Codeword codeword : detectionResultColumn.getCodewords()) {
          if (codeword != null) {
            int j = codeword.getRowNumber();
            if (j >= 0 && j < arrayOfBarcodeValue.length)
              arrayOfBarcodeValue[j][b1].setValue(codeword.getValue()); 
          } 
        }  
      b1++;
      b2++;
    } 
    return arrayOfBarcodeValue;
  }
  
  private static DecoderResult createDecoderResult(DetectionResult paramDetectionResult) throws FormatException, ChecksumException, NotFoundException {
    BarcodeValue[][] arrayOfBarcodeValue = createBarcodeMatrix(paramDetectionResult);
    adjustCodewordCount(paramDetectionResult, arrayOfBarcodeValue);
    ArrayList<Integer> arrayList2 = new ArrayList();
    int[] arrayOfInt = new int[paramDetectionResult.getBarcodeRowCount() * paramDetectionResult.getBarcodeColumnCount()];
    ArrayList<int[]> arrayList = new ArrayList();
    ArrayList<Integer> arrayList1 = new ArrayList();
    boolean bool = false;
    byte b;
    for (b = 0; b < paramDetectionResult.getBarcodeRowCount(); b++) {
      for (int j = 0; j < paramDetectionResult.getBarcodeColumnCount(); j = k) {
        BarcodeValue[] arrayOfBarcodeValue1 = arrayOfBarcodeValue[b];
        int k = j + 1;
        int[] arrayOfInt2 = arrayOfBarcodeValue1[k].getValue();
        j = paramDetectionResult.getBarcodeColumnCount() * b + j;
        if (arrayOfInt2.length == 0) {
          arrayList2.add(Integer.valueOf(j));
        } else if (arrayOfInt2.length == 1) {
          arrayOfInt[j] = arrayOfInt2[0];
        } else {
          arrayList1.add(Integer.valueOf(j));
          arrayList.add(arrayOfInt2);
        } 
      } 
    } 
    int i = arrayList.size();
    int[][] arrayOfInt1 = new int[i][];
    for (b = bool; b < i; b++)
      arrayOfInt1[b] = arrayList.get(b); 
    return createDecoderResultFromAmbiguousValues(paramDetectionResult.getBarcodeECLevel(), arrayOfInt, PDF417Common.toIntArray(arrayList2), PDF417Common.toIntArray(arrayList1), arrayOfInt1);
  }
  
  private static DecoderResult createDecoderResultFromAmbiguousValues(int paramInt, int[] paramArrayOfint1, int[] paramArrayOfint2, int[] paramArrayOfint3, int[][] paramArrayOfint) throws FormatException, ChecksumException {
    int i = paramArrayOfint3.length;
    int[] arrayOfInt = new int[i];
    byte b = 100;
    while (b > 0) {
      byte b1;
      for (b1 = 0; b1 < i; b1++)
        paramArrayOfint1[paramArrayOfint3[b1]] = paramArrayOfint[b1][arrayOfInt[b1]]; 
      try {
        return decodeCodewords(paramArrayOfint1, paramInt, paramArrayOfint2);
      } catch (ChecksumException checksumException) {
        if (i != 0) {
          b1 = 0;
          while (b1 < i) {
            int j = arrayOfInt[b1];
            if (j < (paramArrayOfint[b1]).length - 1) {
              arrayOfInt[b1] = j + 1;
              break;
            } 
            arrayOfInt[b1] = 0;
            if (b1 != i - 1) {
              b1++;
              continue;
            } 
            throw ChecksumException.getChecksumInstance();
          } 
          b--;
          continue;
        } 
        throw ChecksumException.getChecksumInstance();
      } 
    } 
    throw ChecksumException.getChecksumInstance();
  }
  
  public static DecoderResult decode(BitMatrix paramBitMatrix, ResultPoint paramResultPoint1, ResultPoint paramResultPoint2, ResultPoint paramResultPoint3, ResultPoint paramResultPoint4, int paramInt1, int paramInt2) throws NotFoundException, FormatException, ChecksumException {
    BoundingBox boundingBox1 = new BoundingBox(paramBitMatrix, paramResultPoint1, paramResultPoint2, paramResultPoint3, paramResultPoint4);
    BoundingBox boundingBox2 = null;
    paramResultPoint4 = null;
    int i = 1;
    while (true) {
      DetectionResultRowIndicatorColumn detectionResultRowIndicatorColumn1;
      DetectionResultRowIndicatorColumn detectionResultRowIndicatorColumn2;
      BoundingBox boundingBox = boundingBox1;
      boundingBox1 = boundingBox2;
      if (paramResultPoint1 != null)
        detectionResultRowIndicatorColumn1 = getRowIndicatorColumn(paramBitMatrix, boundingBox, paramResultPoint1, true, paramInt1, paramInt2); 
      if (paramResultPoint3 != null)
        detectionResultRowIndicatorColumn2 = getRowIndicatorColumn(paramBitMatrix, boundingBox, paramResultPoint3, false, paramInt1, paramInt2); 
      DetectionResult detectionResult = merge(detectionResultRowIndicatorColumn1, detectionResultRowIndicatorColumn2);
      if (detectionResult != null) {
        BoundingBox boundingBox3 = detectionResult.getBoundingBox();
        if (i) {
          if (boundingBox3 != null) {
            BoundingBox boundingBox4;
            boolean bool;
            DetectionResultRowIndicatorColumn detectionResultRowIndicatorColumn;
            if (boundingBox3.getMinY() < boundingBox.getMinY() || boundingBox3.getMaxY() > boundingBox.getMaxY()) {
              i = 0;
              detectionResultRowIndicatorColumn = detectionResultRowIndicatorColumn1;
              boundingBox4 = boundingBox3;
              continue;
            } 
            detectionResultRowIndicatorColumn.setBoundingBox(boundingBox);
            int k = detectionResultRowIndicatorColumn.getBarcodeColumnCount() + 1;
            detectionResultRowIndicatorColumn.setDetectionResultColumn(0, (DetectionResultColumn)boundingBox4);
            detectionResultRowIndicatorColumn.setDetectionResultColumn(k, detectionResultRowIndicatorColumn2);
            if (boundingBox4 != null) {
              bool = true;
            } else {
              bool = false;
            } 
            i = paramInt2;
            paramInt2 = 1;
            int j = paramInt1;
            while (paramInt2 <= k) {
              int m;
              int n;
              int i1;
              if (bool) {
                n = paramInt2;
              } else {
                n = k - paramInt2;
              } 
              if (detectionResultRowIndicatorColumn.getDetectionResultColumn(n) != null) {
                i1 = j;
                m = i;
              } else {
                DetectionResultColumn detectionResultColumn;
                if (n == 0 || n == k) {
                  boolean bool1;
                  if (n == 0) {
                    bool1 = true;
                  } else {
                    bool1 = false;
                  } 
                  detectionResultColumn = new DetectionResultRowIndicatorColumn(boundingBox, bool1);
                } else {
                  detectionResultColumn = new DetectionResultColumn(boundingBox);
                } 
                detectionResultRowIndicatorColumn.setDetectionResultColumn(n, detectionResultColumn);
                int i2 = boundingBox.getMinY();
                byte b = -1;
                paramInt1 = -1;
                while (true) {
                  i1 = j;
                  m = i;
                  if (i2 <= boundingBox.getMaxY()) {
                    m = getStartColumn((DetectionResult)detectionResultRowIndicatorColumn, n, i2, bool);
                    if (m < 0 || m > boundingBox.getMaxX()) {
                      if (paramInt1 == b)
                        continue; 
                      m = paramInt1;
                    } 
                    Codeword codeword = detectCodeword(paramBitMatrix, boundingBox.getMinX(), boundingBox.getMaxX(), bool, m, i2, j, i);
                    if (codeword != null) {
                      detectionResultColumn.setCodeword(i2, codeword);
                      j = Math.min(j, codeword.getWidth());
                      i = Math.max(i, codeword.getWidth());
                      paramInt1 = m;
                    } 
                    continue;
                  } 
                  break;
                  i2++;
                } 
              } 
              paramInt2++;
              j = i1;
              i = m;
            } 
            return createDecoderResult((DetectionResult)detectionResultRowIndicatorColumn);
          } 
          continue;
        } 
        continue;
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  private static DecoderResult decodeCodewords(int[] paramArrayOfint1, int paramInt, int[] paramArrayOfint2) throws FormatException, ChecksumException {
    if (paramArrayOfint1.length != 0) {
      int i = 1 << paramInt + 1;
      int j = correctErrors(paramArrayOfint1, paramArrayOfint2, i);
      verifyCodewordCount(paramArrayOfint1, i);
      DecoderResult decoderResult = DecodedBitStreamParser.decode(paramArrayOfint1, String.valueOf(paramInt));
      decoderResult.setErrorsCorrected(Integer.valueOf(j));
      decoderResult.setErasures(Integer.valueOf(paramArrayOfint2.length));
      return decoderResult;
    } 
    throw FormatException.getFormatInstance();
  }
  
  private static Codeword detectCodeword(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, boolean paramBoolean, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    paramInt3 = adjustCodewordStartColumn(paramBitMatrix, paramInt1, paramInt2, paramBoolean, paramInt3, paramInt4);
    int[] arrayOfInt = getModuleBitCount(paramBitMatrix, paramInt1, paramInt2, paramBoolean, paramInt3, paramInt4);
    if (arrayOfInt == null)
      return null; 
    paramInt4 = MathUtils.sum(arrayOfInt);
    if (paramBoolean) {
      paramInt1 = paramInt3 + paramInt4;
    } else {
      for (paramInt1 = 0; paramInt1 < arrayOfInt.length / 2; paramInt1++) {
        paramInt2 = arrayOfInt[paramInt1];
        arrayOfInt[paramInt1] = arrayOfInt[arrayOfInt.length - 1 - paramInt1];
        arrayOfInt[arrayOfInt.length - 1 - paramInt1] = paramInt2;
      } 
      paramInt2 = paramInt3 - paramInt4;
      paramInt1 = paramInt3;
      paramInt3 = paramInt2;
    } 
    if (!checkCodewordSkew(paramInt4, paramInt5, paramInt6))
      return null; 
    paramInt2 = PDF417CodewordDecoder.getDecodedValue(arrayOfInt);
    paramInt4 = PDF417Common.getCodeword(paramInt2);
    return (paramInt4 == -1) ? null : new Codeword(paramInt3, paramInt1, getCodewordBucketNumber(paramInt2), paramInt4);
  }
  
  private static BarcodeMetadata getBarcodeMetadata(DetectionResultRowIndicatorColumn paramDetectionResultRowIndicatorColumn1, DetectionResultRowIndicatorColumn paramDetectionResultRowIndicatorColumn2) {
    BarcodeMetadata barcodeMetadata1;
    BarcodeMetadata barcodeMetadata2;
    DetectionResultRowIndicatorColumn detectionResultRowIndicatorColumn = null;
    if (paramDetectionResultRowIndicatorColumn1 != null) {
      barcodeMetadata1 = paramDetectionResultRowIndicatorColumn1.getBarcodeMetadata();
      if (barcodeMetadata1 != null) {
        if (paramDetectionResultRowIndicatorColumn2 != null) {
          barcodeMetadata2 = paramDetectionResultRowIndicatorColumn2.getBarcodeMetadata();
          if (barcodeMetadata2 != null && barcodeMetadata1.getColumnCount() != barcodeMetadata2.getColumnCount() && barcodeMetadata1.getErrorCorrectionLevel() != barcodeMetadata2.getErrorCorrectionLevel() && barcodeMetadata1.getRowCount() != barcodeMetadata2.getRowCount())
            return null; 
        } 
        return barcodeMetadata1;
      } 
    } 
    if (barcodeMetadata2 == null) {
      paramDetectionResultRowIndicatorColumn1 = detectionResultRowIndicatorColumn;
    } else {
      barcodeMetadata1 = barcodeMetadata2.getBarcodeMetadata();
    } 
    return barcodeMetadata1;
  }
  
  private static int[] getBitCountForCodeword(int paramInt) {
    int[] arrayOfInt = new int[8];
    int j = 0;
    for (int i = 7;; i = k) {
      int n = paramInt & 0x1;
      int m = j;
      int k = i;
      if (n != j) {
        k = i - 1;
        if (k < 0)
          return arrayOfInt; 
        m = n;
      } 
      arrayOfInt[k] = arrayOfInt[k] + 1;
      paramInt >>= 1;
      j = m;
    } 
  }
  
  private static int getCodewordBucketNumber(int paramInt) {
    return getCodewordBucketNumber(getBitCountForCodeword(paramInt));
  }
  
  private static int getCodewordBucketNumber(int[] paramArrayOfint) {
    return (paramArrayOfint[0] - paramArrayOfint[2] + paramArrayOfint[4] - paramArrayOfint[6] + 9) % 9;
  }
  
  private static int getMax(int[] paramArrayOfint) {
    int j = paramArrayOfint.length;
    int i = -1;
    for (byte b = 0; b < j; b++)
      i = Math.max(i, paramArrayOfint[b]); 
    return i;
  }
  
  private static int[] getModuleBitCount(BitMatrix paramBitMatrix, int paramInt1, int paramInt2, boolean paramBoolean, int paramInt3, int paramInt4) {
    byte b;
    int[] arrayOfInt = new int[8];
    if (paramBoolean) {
      b = 1;
    } else {
      b = -1;
    } 
    byte b1 = 0;
    boolean bool = paramBoolean;
    while ((paramBoolean ? (paramInt3 < paramInt2) : (paramInt3 >= paramInt1)) && b1 < 8) {
      if (paramBitMatrix.get(paramInt3, paramInt4) == bool) {
        arrayOfInt[b1] = arrayOfInt[b1] + 1;
        paramInt3 += b;
        continue;
      } 
      b1++;
      int i = bool ^ true;
    } 
    if (b1 != 8) {
      if (paramBoolean)
        paramInt1 = paramInt2; 
      if (paramInt3 != paramInt1 || b1 != 7)
        return null; 
    } 
    return arrayOfInt;
  }
  
  private static int getNumberOfECCodeWords(int paramInt) {
    return 2 << paramInt;
  }
  
  private static DetectionResultRowIndicatorColumn getRowIndicatorColumn(BitMatrix paramBitMatrix, BoundingBox paramBoundingBox, ResultPoint paramResultPoint, boolean paramBoolean, int paramInt1, int paramInt2) {
    DetectionResultRowIndicatorColumn detectionResultRowIndicatorColumn = new DetectionResultRowIndicatorColumn(paramBoundingBox, paramBoolean);
    for (byte b = 0; b < 2; b++) {
      byte b1;
      if (b == 0) {
        b1 = 1;
      } else {
        b1 = -1;
      } 
      int i = (int)paramResultPoint.getX();
      int j;
      for (j = (int)paramResultPoint.getY(); j <= paramBoundingBox.getMaxY() && j >= paramBoundingBox.getMinY(); j += b1) {
        Codeword codeword = detectCodeword(paramBitMatrix, 0, paramBitMatrix.getWidth(), paramBoolean, i, j, paramInt1, paramInt2);
        if (codeword != null) {
          detectionResultRowIndicatorColumn.setCodeword(j, codeword);
          if (paramBoolean) {
            i = codeword.getStartX();
          } else {
            i = codeword.getEndX();
          } 
        } 
      } 
    } 
    return detectionResultRowIndicatorColumn;
  }
  
  private static int getStartColumn(DetectionResult paramDetectionResult, int paramInt1, int paramInt2, boolean paramBoolean) {
    byte b;
    if (paramBoolean) {
      b = 1;
    } else {
      b = -1;
    } 
    int i = paramInt1 - b;
    if (isValidBarcodeColumn(paramDetectionResult, i)) {
      codeword = paramDetectionResult.getDetectionResultColumn(i).getCodeword(paramInt2);
    } else {
      codeword = null;
    } 
    if (codeword != null) {
      if (paramBoolean) {
        paramInt1 = codeword.getEndX();
      } else {
        paramInt1 = codeword.getStartX();
      } 
      return paramInt1;
    } 
    Codeword codeword = paramDetectionResult.getDetectionResultColumn(paramInt1).getCodewordNearby(paramInt2);
    if (codeword != null) {
      if (paramBoolean) {
        paramInt1 = codeword.getStartX();
      } else {
        paramInt1 = codeword.getEndX();
      } 
      return paramInt1;
    } 
    if (isValidBarcodeColumn(paramDetectionResult, i))
      codeword = paramDetectionResult.getDetectionResultColumn(i).getCodewordNearby(paramInt2); 
    if (codeword != null) {
      if (paramBoolean) {
        paramInt1 = codeword.getEndX();
      } else {
        paramInt1 = codeword.getStartX();
      } 
      return paramInt1;
    } 
    i = 0;
    paramInt2 = paramInt1;
    paramInt1 = i;
    while (true) {
      i = paramInt2 - b;
      if (isValidBarcodeColumn(paramDetectionResult, i)) {
        Codeword[] arrayOfCodeword = paramDetectionResult.getDetectionResultColumn(i).getCodewords();
        int j = arrayOfCodeword.length;
        for (paramInt2 = 0; paramInt2 < j; paramInt2++) {
          Codeword codeword1 = arrayOfCodeword[paramInt2];
          if (codeword1 != null) {
            if (paramBoolean) {
              paramInt2 = codeword1.getEndX();
            } else {
              paramInt2 = codeword1.getStartX();
            } 
            return paramInt2 + b * paramInt1 * (codeword1.getEndX() - codeword1.getStartX());
          } 
        } 
        paramInt1++;
        paramInt2 = i;
        continue;
      } 
      BoundingBox boundingBox = paramDetectionResult.getBoundingBox();
      if (paramBoolean) {
        paramInt1 = boundingBox.getMinX();
      } else {
        paramInt1 = boundingBox.getMaxX();
      } 
      return paramInt1;
    } 
  }
  
  private static boolean isValidBarcodeColumn(DetectionResult paramDetectionResult, int paramInt) {
    if (paramInt >= 0) {
      int i = paramDetectionResult.getBarcodeColumnCount();
      boolean bool = true;
      if (paramInt <= i + 1)
        return bool; 
    } 
    return false;
  }
  
  private static DetectionResult merge(DetectionResultRowIndicatorColumn paramDetectionResultRowIndicatorColumn1, DetectionResultRowIndicatorColumn paramDetectionResultRowIndicatorColumn2) throws NotFoundException {
    if (paramDetectionResultRowIndicatorColumn1 == null && paramDetectionResultRowIndicatorColumn2 == null)
      return null; 
    BarcodeMetadata barcodeMetadata = getBarcodeMetadata(paramDetectionResultRowIndicatorColumn1, paramDetectionResultRowIndicatorColumn2);
    return (barcodeMetadata == null) ? null : new DetectionResult(barcodeMetadata, BoundingBox.merge(adjustBoundingBox(paramDetectionResultRowIndicatorColumn1), adjustBoundingBox(paramDetectionResultRowIndicatorColumn2)));
  }
  
  public static String toString(BarcodeValue[][] paramArrayOfBarcodeValue) {
    Formatter formatter = new Formatter();
    byte b = 0;
    try {
      while (b < paramArrayOfBarcodeValue.length) {
        formatter.format("Row %2d: ", new Object[] { Integer.valueOf(b) });
        byte b1 = 0;
        while (true) {
          BarcodeValue[] arrayOfBarcodeValue = paramArrayOfBarcodeValue[b];
          if (b1 < arrayOfBarcodeValue.length) {
            Object[] arrayOfObject;
            BarcodeValue barcodeValue = arrayOfBarcodeValue[b1];
            if ((barcodeValue.getValue()).length == 0) {
              arrayOfObject = (Object[])null;
              formatter.format("        ", null);
            } else {
              formatter.format("%4d(%2d)", new Object[] { Integer.valueOf(arrayOfObject.getValue()[0]), arrayOfObject.getConfidence(arrayOfObject.getValue()[0]) });
            } 
            b1++;
            continue;
          } 
          formatter.format("%n", new Object[0]);
          b++;
        } 
      } 
      return formatter.toString();
    } finally {
      paramArrayOfBarcodeValue = null;
    } 
  }
  
  private static void verifyCodewordCount(int[] paramArrayOfint, int paramInt) throws FormatException {
    if (paramArrayOfint.length >= 4) {
      int i = paramArrayOfint[0];
      if (i <= paramArrayOfint.length) {
        if (i == 0)
          if (paramInt < paramArrayOfint.length) {
            paramArrayOfint[0] = paramArrayOfint.length - paramInt;
          } else {
            throw FormatException.getFormatInstance();
          }  
        return;
      } 
      throw FormatException.getFormatInstance();
    } 
    throw FormatException.getFormatInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\PDF417ScanningDecoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */