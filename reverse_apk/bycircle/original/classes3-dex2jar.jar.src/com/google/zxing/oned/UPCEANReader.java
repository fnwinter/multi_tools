package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.ChecksumException;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.ReaderException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.ResultPointCallback;
import com.google.zxing.common.BitArray;
import java.util.Arrays;
import java.util.Map;

public abstract class UPCEANReader extends OneDReader {
  static final int[] END_PATTERN;
  
  static final int[][] L_AND_G_PATTERNS;
  
  static final int[][] L_PATTERNS;
  
  private static final float MAX_AVG_VARIANCE = 0.48F;
  
  private static final float MAX_INDIVIDUAL_VARIANCE = 0.7F;
  
  static final int[] MIDDLE_PATTERN;
  
  static final int[] START_END_PATTERN = new int[] { 1, 1, 1 };
  
  private final StringBuilder decodeRowStringBuffer = new StringBuilder(20);
  
  private final EANManufacturerOrgSupport eanManSupport = new EANManufacturerOrgSupport();
  
  private final UPCEANExtensionSupport extensionReader = new UPCEANExtensionSupport();
  
  static {
    MIDDLE_PATTERN = new int[] { 1, 1, 1, 1, 1 };
    END_PATTERN = new int[] { 1, 1, 1, 1, 1, 1 };
    int[][] arrayOfInt2 = new int[10][];
    (new int[4])[0] = 3;
    (new int[4])[1] = 2;
    (new int[4])[2] = 1;
    (new int[4])[3] = 1;
    arrayOfInt2[0] = new int[4];
    (new int[4])[0] = 2;
    (new int[4])[1] = 2;
    (new int[4])[2] = 2;
    (new int[4])[3] = 1;
    arrayOfInt2[1] = new int[4];
    (new int[4])[0] = 2;
    (new int[4])[1] = 1;
    (new int[4])[2] = 2;
    (new int[4])[3] = 2;
    arrayOfInt2[2] = new int[4];
    (new int[4])[0] = 1;
    (new int[4])[1] = 4;
    (new int[4])[2] = 1;
    (new int[4])[3] = 1;
    arrayOfInt2[3] = new int[4];
    (new int[4])[0] = 1;
    (new int[4])[1] = 1;
    (new int[4])[2] = 3;
    (new int[4])[3] = 2;
    arrayOfInt2[4] = new int[4];
    (new int[4])[0] = 1;
    (new int[4])[1] = 2;
    (new int[4])[2] = 3;
    (new int[4])[3] = 1;
    arrayOfInt2[5] = new int[4];
    (new int[4])[0] = 1;
    (new int[4])[1] = 1;
    (new int[4])[2] = 1;
    (new int[4])[3] = 4;
    arrayOfInt2[6] = new int[4];
    (new int[4])[0] = 1;
    (new int[4])[1] = 3;
    (new int[4])[2] = 1;
    (new int[4])[3] = 2;
    arrayOfInt2[7] = new int[4];
    (new int[4])[0] = 1;
    (new int[4])[1] = 2;
    (new int[4])[2] = 1;
    (new int[4])[3] = 3;
    arrayOfInt2[8] = new int[4];
    (new int[4])[0] = 3;
    (new int[4])[1] = 1;
    (new int[4])[2] = 1;
    (new int[4])[3] = 2;
    arrayOfInt2[9] = new int[4];
    L_PATTERNS = arrayOfInt2;
    int[][] arrayOfInt1 = new int[20][];
    L_AND_G_PATTERNS = arrayOfInt1;
    byte b = 10;
    System.arraycopy(arrayOfInt2, 0, arrayOfInt1, 0, 10);
    while (b < 20) {
      int[] arrayOfInt3 = L_PATTERNS[b - 10];
      int[] arrayOfInt4 = new int[arrayOfInt3.length];
      for (byte b1 = 0; b1 < arrayOfInt3.length; b1++)
        arrayOfInt4[b1] = arrayOfInt3[arrayOfInt3.length - b1 - 1]; 
      L_AND_G_PATTERNS[b] = arrayOfInt4;
      b++;
    } 
  }
  
  static boolean checkStandardUPCEANChecksum(CharSequence paramCharSequence) throws FormatException {
    int i = paramCharSequence.length();
    boolean bool = false;
    if (i == 0)
      return false; 
    int j = i - 1;
    i = Character.digit(paramCharSequence.charAt(j), 10);
    if (getStandardUPCEANChecksum(paramCharSequence.subSequence(0, j)) == i)
      bool = true; 
    return bool;
  }
  
  static int decodeDigit(BitArray paramBitArray, int[] paramArrayOfint, int paramInt, int[][] paramArrayOfint1) throws NotFoundException {
    recordPattern(paramBitArray, paramInt, paramArrayOfint);
    int j = paramArrayOfint1.length;
    float f = 0.48F;
    int i = -1;
    paramInt = 0;
    while (paramInt < j) {
      float f2 = patternMatchVariance(paramArrayOfint, paramArrayOfint1[paramInt], 0.7F);
      float f1 = f;
      if (f2 < f) {
        i = paramInt;
        f1 = f2;
      } 
      paramInt++;
      f = f1;
    } 
    if (i >= 0)
      return i; 
    throw NotFoundException.getNotFoundInstance();
  }
  
  static int[] findGuardPattern(BitArray paramBitArray, int paramInt, boolean paramBoolean, int[] paramArrayOfint) throws NotFoundException {
    return findGuardPattern(paramBitArray, paramInt, paramBoolean, paramArrayOfint, new int[paramArrayOfint.length]);
  }
  
  private static int[] findGuardPattern(BitArray paramBitArray, int paramInt, boolean paramBoolean, int[] paramArrayOfint1, int[] paramArrayOfint2) throws NotFoundException {
    int m = paramBitArray.getSize();
    if (paramBoolean) {
      paramInt = paramBitArray.getNextUnset(paramInt);
    } else {
      paramInt = paramBitArray.getNextSet(paramInt);
    } 
    int n = paramArrayOfint1.length;
    int k = 0;
    int i = paramInt;
    int j = paramInt;
    paramInt = k;
    while (j < m) {
      if (paramBitArray.get(j) != paramBoolean) {
        paramArrayOfint2[paramInt] = paramArrayOfint2[paramInt] + 1;
      } else {
        if (paramInt == n - 1) {
          if (patternMatchVariance(paramArrayOfint2, paramArrayOfint1, 0.7F) < 0.48F)
            return new int[] { i, j }; 
          i += paramArrayOfint2[0] + paramArrayOfint2[1];
          k = paramInt - 1;
          System.arraycopy(paramArrayOfint2, 2, paramArrayOfint2, 0, k);
          paramArrayOfint2[k] = 0;
          paramArrayOfint2[paramInt] = 0;
          paramInt--;
        } else {
          paramInt++;
        } 
        paramArrayOfint2[paramInt] = 1;
        int i1 = paramBoolean ^ true;
      } 
      j++;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  static int[] findStartGuardPattern(BitArray paramBitArray) throws NotFoundException {
    int[] arrayOfInt2 = new int[START_END_PATTERN.length];
    int[] arrayOfInt1 = null;
    boolean bool = false;
    int i = 0;
    while (!bool) {
      arrayOfInt1 = START_END_PATTERN;
      Arrays.fill(arrayOfInt2, 0, arrayOfInt1.length, 0);
      arrayOfInt1 = findGuardPattern(paramBitArray, i, false, arrayOfInt1, arrayOfInt2);
      int j = arrayOfInt1[0];
      i = arrayOfInt1[1];
      int k = j - i - j;
      if (k >= 0)
        bool = paramBitArray.isRange(k, j, false); 
    } 
    return arrayOfInt1;
  }
  
  static int getStandardUPCEANChecksum(CharSequence paramCharSequence) throws FormatException {
    int k = paramCharSequence.length();
    int j = k - 1;
    int i = 0;
    while (j >= 0) {
      int m = paramCharSequence.charAt(j) - 48;
      if (m >= 0 && m <= 9) {
        i += m;
        j -= 2;
        continue;
      } 
      throw FormatException.getFormatInstance();
    } 
    i *= 3;
    j = k - 2;
    while (j >= 0) {
      k = paramCharSequence.charAt(j) - 48;
      if (k >= 0 && k <= 9) {
        i += k;
        j -= 2;
        continue;
      } 
      throw FormatException.getFormatInstance();
    } 
    return (1000 - i) % 10;
  }
  
  boolean checkChecksum(String paramString) throws FormatException {
    return checkStandardUPCEANChecksum(paramString);
  }
  
  int[] decodeEnd(BitArray paramBitArray, int paramInt) throws NotFoundException {
    return findGuardPattern(paramBitArray, paramInt, false, START_END_PATTERN);
  }
  
  protected abstract int decodeMiddle(BitArray paramBitArray, int[] paramArrayOfint, StringBuilder paramStringBuilder) throws NotFoundException;
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException, ChecksumException, FormatException {
    return decodeRow(paramInt, paramBitArray, findStartGuardPattern(paramBitArray), paramMap);
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, int[] paramArrayOfint, Map<DecodeHintType, ?> paramMap) throws NotFoundException, ChecksumException, FormatException {
    ResultPointCallback resultPointCallback;
    BitArray bitArray = null;
    if (paramMap == null) {
      resultPointCallback = null;
    } else {
      resultPointCallback = (ResultPointCallback)paramMap.get(DecodeHintType.NEED_RESULT_POINT_CALLBACK);
    } 
    boolean bool = false;
    if (resultPointCallback != null)
      resultPointCallback.foundPossibleResultPoint(new ResultPoint((paramArrayOfint[0] + paramArrayOfint[1]) / 2.0F, paramInt)); 
    StringBuilder stringBuilder = this.decodeRowStringBuffer;
    stringBuilder.setLength(0);
    int i = decodeMiddle(paramBitArray, paramArrayOfint, stringBuilder);
    if (resultPointCallback != null)
      resultPointCallback.foundPossibleResultPoint(new ResultPoint(i, paramInt)); 
    int[] arrayOfInt = decodeEnd(paramBitArray, i);
    if (resultPointCallback != null)
      resultPointCallback.foundPossibleResultPoint(new ResultPoint((arrayOfInt[0] + arrayOfInt[1]) / 2.0F, paramInt)); 
    int j = arrayOfInt[1];
    i = j - arrayOfInt[0] + j;
    if (i < paramBitArray.getSize() && paramBitArray.isRange(j, i, false)) {
      String str = stringBuilder.toString();
      if (str.length() >= 8) {
        if (checkChecksum(str)) {
          int[] arrayOfInt1;
          float f2 = (paramArrayOfint[1] + paramArrayOfint[0]) / 2.0F;
          float f1 = (arrayOfInt[1] + arrayOfInt[0]) / 2.0F;
          BarcodeFormat barcodeFormat = getBarcodeFormat();
          float f3 = paramInt;
          Result result = new Result(str, null, new ResultPoint[] { new ResultPoint(f2, f3), new ResultPoint(f1, f3) }barcodeFormat);
          try {
            Result result1 = this.extensionReader.decodeRow(paramInt, paramBitArray, arrayOfInt[1]);
            result.putMetadata(ResultMetadataType.UPC_EAN_EXTENSION, result1.getText());
            result.putAllMetadata(result1.getResultMetadata());
            result.addResultPoints(result1.getResultPoints());
            paramInt = result1.getText().length();
          } catch (ReaderException readerException) {
            paramInt = 0;
          } 
          if (paramMap == null) {
            paramBitArray = bitArray;
          } else {
            arrayOfInt1 = (int[])paramMap.get(DecodeHintType.ALLOWED_EAN_EXTENSIONS);
          } 
          if (arrayOfInt1 != null) {
            j = arrayOfInt1.length;
            i = 0;
            while (true) {
              if (i < j) {
                if (paramInt == arrayOfInt1[i])
                  break; 
                i++;
                continue;
              } 
              throw NotFoundException.getNotFoundInstance();
            } 
          } 
          if (barcodeFormat == BarcodeFormat.EAN_13 || barcodeFormat == BarcodeFormat.UPC_A) {
            String str1 = this.eanManSupport.lookupCountryIdentifier(str);
            if (str1 != null)
              result.putMetadata(ResultMetadataType.POSSIBLE_COUNTRY, str1); 
          } 
          paramInt = bool;
          if (barcodeFormat == BarcodeFormat.EAN_8)
            paramInt = 4; 
          result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]E" + paramInt);
          return result;
        } 
        throw ChecksumException.getChecksumInstance();
      } 
      throw FormatException.getFormatInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  abstract BarcodeFormat getBarcodeFormat();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\UPCEANReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */