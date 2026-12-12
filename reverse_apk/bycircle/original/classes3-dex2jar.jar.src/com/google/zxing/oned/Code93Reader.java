package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.ChecksumException;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitArray;
import java.util.Arrays;
import java.util.Map;

public final class Code93Reader extends OneDReader {
  private static final char[] ALPHABET = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*".toCharArray();
  
  static final String ALPHABET_STRING = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*";
  
  static final int ASTERISK_ENCODING;
  
  static final int[] CHARACTER_ENCODINGS;
  
  private final int[] counters = new int[6];
  
  private final StringBuilder decodeRowResult = new StringBuilder(20);
  
  static {
    int[] arrayOfInt = new int[48];
    arrayOfInt[0] = 276;
    arrayOfInt[1] = 328;
    arrayOfInt[2] = 324;
    arrayOfInt[3] = 322;
    arrayOfInt[4] = 296;
    arrayOfInt[5] = 292;
    arrayOfInt[6] = 290;
    arrayOfInt[7] = 336;
    arrayOfInt[8] = 274;
    arrayOfInt[9] = 266;
    arrayOfInt[10] = 424;
    arrayOfInt[11] = 420;
    arrayOfInt[12] = 418;
    arrayOfInt[13] = 404;
    arrayOfInt[14] = 402;
    arrayOfInt[15] = 394;
    arrayOfInt[16] = 360;
    arrayOfInt[17] = 356;
    arrayOfInt[18] = 354;
    arrayOfInt[19] = 308;
    arrayOfInt[20] = 282;
    arrayOfInt[21] = 344;
    arrayOfInt[22] = 332;
    arrayOfInt[23] = 326;
    arrayOfInt[24] = 300;
    arrayOfInt[25] = 278;
    arrayOfInt[26] = 436;
    arrayOfInt[27] = 434;
    arrayOfInt[28] = 428;
    arrayOfInt[29] = 422;
    arrayOfInt[30] = 406;
    arrayOfInt[31] = 410;
    arrayOfInt[32] = 364;
    arrayOfInt[33] = 358;
    arrayOfInt[34] = 310;
    arrayOfInt[35] = 314;
    arrayOfInt[36] = 302;
    arrayOfInt[37] = 468;
    arrayOfInt[38] = 466;
    arrayOfInt[39] = 458;
    arrayOfInt[40] = 366;
    arrayOfInt[41] = 374;
    arrayOfInt[42] = 430;
    arrayOfInt[43] = 294;
    arrayOfInt[44] = 474;
    arrayOfInt[45] = 470;
    arrayOfInt[46] = 306;
    arrayOfInt[47] = 350;
    CHARACTER_ENCODINGS = arrayOfInt;
    ASTERISK_ENCODING = arrayOfInt[47];
  }
  
  private static void checkChecksums(CharSequence paramCharSequence) throws ChecksumException {
    int i = paramCharSequence.length();
    checkOneChecksum(paramCharSequence, i - 2, 20);
    checkOneChecksum(paramCharSequence, i - 1, 15);
  }
  
  private static void checkOneChecksum(CharSequence paramCharSequence, int paramInt1, int paramInt2) throws ChecksumException {
    int j = paramInt1 - 1;
    int k = 0;
    int i = 1;
    while (j >= 0) {
      k += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*".indexOf(paramCharSequence.charAt(j)) * i;
      int m = i + 1;
      i = m;
      if (m > paramInt2)
        i = 1; 
      j--;
    } 
    if (paramCharSequence.charAt(paramInt1) == ALPHABET[k % 47])
      return; 
    throw ChecksumException.getChecksumInstance();
  }
  
  private static String decodeExtended(CharSequence paramCharSequence) throws FormatException {
    int j = paramCharSequence.length();
    StringBuilder stringBuilder = new StringBuilder(j);
    for (int i = 0; i < j; i++) {
      char c = paramCharSequence.charAt(i);
      if (c >= 'a' && c <= 'd') {
        if (i < j - 1) {
          int k = i + 1;
          i = paramCharSequence.charAt(k);
          switch (c) {
            default:
              c = Character.MIN_VALUE;
            case 'd':
              if (i >= 65 && i <= 90) {
                i += ' ';
              } else {
                throw FormatException.getFormatInstance();
              } 
              c = (char)i;
              break;
            case 'c':
              if (i >= 65 && i <= 79) {
                i -= ' ';
              } else {
                if (i == 90) {
                  c = ':';
                  break;
                } 
                throw FormatException.getFormatInstance();
              } 
              c = (char)i;
              break;
            case 'b':
              if (i >= 65 && i <= 69) {
                i -= '&';
              } else if (i >= 70 && i <= 74) {
                i -= '\013';
              } else if (i >= 75 && i <= 79) {
                i += '\020';
              } else if (i >= 80 && i <= 84) {
                i += '+';
              } else if (i != 85) {
                if (i == 86) {
                  c = '@';
                  break;
                } 
                if (i == 87) {
                  c = '`';
                  break;
                } 
                if (i >= 88 && i <= 90) {
                  c = '';
                  break;
                } 
                throw FormatException.getFormatInstance();
              } 
              c = (char)i;
              break;
            case 'a':
              if (i >= 65 && i <= 90) {
                i -= '@';
              } else {
                throw FormatException.getFormatInstance();
              } 
              c = (char)i;
              break;
          } 
          stringBuilder.append(c);
          i = k;
        } else {
          throw FormatException.getFormatInstance();
        } 
      } else {
        stringBuilder.append(c);
      } 
    } 
    return stringBuilder.toString();
  }
  
  private int[] findAsteriskPattern(BitArray paramBitArray) throws NotFoundException {
    int m = paramBitArray.getSize();
    int j = paramBitArray.getNextSet(0);
    Arrays.fill(this.counters, 0);
    int[] arrayOfInt = this.counters;
    int k = arrayOfInt.length;
    boolean bool = false;
    byte b = 0;
    int i = j;
    while (j < m) {
      if (paramBitArray.get(j) != bool) {
        arrayOfInt[b] = arrayOfInt[b] + 1;
      } else {
        if (b == k - 1) {
          if (toPattern(arrayOfInt) == ASTERISK_ENCODING)
            return new int[] { i, j }; 
          i += arrayOfInt[0] + arrayOfInt[1];
          int i1 = b - 1;
          System.arraycopy(arrayOfInt, 2, arrayOfInt, 0, i1);
          arrayOfInt[i1] = 0;
          arrayOfInt[b] = 0;
          b--;
        } else {
          b++;
        } 
        arrayOfInt[b] = 1;
        int n = bool ^ true;
      } 
      j++;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static char patternToChar(int paramInt) throws NotFoundException {
    byte b = 0;
    while (true) {
      int[] arrayOfInt = CHARACTER_ENCODINGS;
      if (b < arrayOfInt.length) {
        if (arrayOfInt[b] == paramInt)
          return ALPHABET[b]; 
        b++;
        continue;
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  private static int toPattern(int[] paramArrayOfint) {
    int j = paramArrayOfint.length;
    int i = 0;
    int k = 0;
    while (i < j) {
      k += paramArrayOfint[i];
      i++;
    } 
    int m = paramArrayOfint.length;
    byte b = 0;
    for (i = 0; b < m; i = j) {
      int n = Math.round(paramArrayOfint[b] * 9.0F / k);
      if (n < 1 || n > 4)
        return -1; 
      if ((b & 0x1) == 0) {
        byte b1 = 0;
        while (true) {
          j = i;
          if (b1 < n) {
            i = i << 1 | 0x1;
            b1++;
            continue;
          } 
          break;
        } 
      } else {
        j = i << n;
      } 
      b++;
    } 
    return i;
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException, ChecksumException, FormatException {
    int[] arrayOfInt1 = findAsteriskPattern(paramBitArray);
    int i = paramBitArray.getNextSet(arrayOfInt1[1]);
    int j = paramBitArray.getSize();
    int[] arrayOfInt2 = this.counters;
    Arrays.fill(arrayOfInt2, 0);
    StringBuilder stringBuilder = this.decodeRowResult;
    stringBuilder.setLength(0);
    while (true) {
      recordPattern(paramBitArray, i, arrayOfInt2);
      int k = toPattern(arrayOfInt2);
      if (k >= 0) {
        char c = patternToChar(k);
        stringBuilder.append(c);
        int m = arrayOfInt2.length;
        k = i;
        byte b;
        for (b = 0; b < m; b++)
          k += arrayOfInt2[b]; 
        m = paramBitArray.getNextSet(k);
        if (c == '*') {
          stringBuilder.deleteCharAt(stringBuilder.length() - 1);
          int n = arrayOfInt2.length;
          b = 0;
          k = 0;
          while (b < n) {
            k += arrayOfInt2[b];
            b++;
          } 
          if (m != j && paramBitArray.get(m)) {
            if (stringBuilder.length() >= 2) {
              checkChecksums(stringBuilder);
              stringBuilder.setLength(stringBuilder.length() - 2);
              String str = decodeExtended(stringBuilder);
              float f1 = (arrayOfInt1[1] + arrayOfInt1[0]) / 2.0F;
              float f2 = i;
              float f4 = k / 2.0F;
              float f3 = paramInt;
              ResultPoint resultPoint2 = new ResultPoint(f1, f3);
              ResultPoint resultPoint1 = new ResultPoint(f2 + f4, f3);
              BarcodeFormat barcodeFormat = BarcodeFormat.CODE_93;
              Result result = new Result(str, null, new ResultPoint[] { resultPoint2, resultPoint1 }, barcodeFormat);
              result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]G0");
              return result;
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\Code93Reader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */