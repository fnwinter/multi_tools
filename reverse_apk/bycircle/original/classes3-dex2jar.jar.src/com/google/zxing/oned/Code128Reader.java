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
import java.util.ArrayList;
import java.util.Map;

public final class Code128Reader extends OneDReader {
  private static final int CODE_CODE_A = 101;
  
  private static final int CODE_CODE_B = 100;
  
  private static final int CODE_CODE_C = 99;
  
  private static final int CODE_FNC_1 = 102;
  
  private static final int CODE_FNC_2 = 97;
  
  private static final int CODE_FNC_3 = 96;
  
  private static final int CODE_FNC_4_A = 101;
  
  private static final int CODE_FNC_4_B = 100;
  
  static final int[][] CODE_PATTERNS;
  
  private static final int CODE_SHIFT = 98;
  
  private static final int CODE_START_A = 103;
  
  private static final int CODE_START_B = 104;
  
  private static final int CODE_START_C = 105;
  
  private static final int CODE_STOP = 106;
  
  private static final float MAX_AVG_VARIANCE = 0.25F;
  
  private static final float MAX_INDIVIDUAL_VARIANCE = 0.7F;
  
  static {
    int[] arrayOfInt22 = { 2, 1, 2, 2, 2, 2 };
    int[] arrayOfInt29 = { 2, 2, 2, 1, 2, 2 };
    int[] arrayOfInt20 = { 2, 2, 2, 2, 2, 1 };
    int[] arrayOfInt51 = { 1, 2, 1, 2, 2, 3 };
    int[] arrayOfInt43 = { 1, 2, 1, 3, 2, 2 };
    int[] arrayOfInt37 = { 1, 3, 1, 2, 2, 2 };
    int[] arrayOfInt56 = { 1, 2, 2, 2, 1, 3 };
    int[] arrayOfInt11 = { 1, 3, 2, 2, 1, 2 };
    int[] arrayOfInt15 = { 2, 2, 1, 2, 1, 3 };
    int[] arrayOfInt3 = { 2, 2, 1, 3, 1, 2 };
    int[] arrayOfInt67 = { 1, 2, 3, 1, 2, 2 };
    int[] arrayOfInt13 = { 1, 2, 3, 2, 2, 1 };
    int[] arrayOfInt49 = { 2, 2, 3, 2, 1, 1 };
    int[] arrayOfInt61 = { 2, 2, 1, 1, 3, 2 };
    int[] arrayOfInt69 = { 2, 2, 1, 2, 3, 1 };
    int[] arrayOfInt63 = { 2, 1, 3, 2, 1, 2 };
    int[] arrayOfInt65 = { 2, 2, 3, 1, 1, 2 };
    int[] arrayOfInt62 = { 3, 1, 2, 1, 3, 1 };
    int[] arrayOfInt34 = { 3, 1, 1, 2, 2, 2 };
    int[] arrayOfInt68 = { 3, 2, 1, 2, 2, 1 };
    int[] arrayOfInt46 = { 3, 2, 2, 1, 1, 2 };
    int[] arrayOfInt5 = { 2, 1, 2, 1, 2, 3 };
    int[] arrayOfInt23 = { 2, 1, 2, 3, 2, 1 };
    int[] arrayOfInt16 = { 1, 1, 1, 3, 2, 3 };
    int[] arrayOfInt8 = { 1, 3, 1, 1, 2, 3 };
    int[] arrayOfInt9 = { 1, 3, 1, 3, 2, 1 };
    int[] arrayOfInt66 = { 1, 1, 2, 3, 1, 3 };
    int[] arrayOfInt44 = { 1, 3, 2, 1, 1, 3 };
    int[] arrayOfInt28 = { 1, 3, 2, 3, 1, 1 };
    int[] arrayOfInt39 = { 2, 1, 1, 3, 1, 3 };
    int[] arrayOfInt45 = { 2, 3, 1, 1, 1, 3 };
    int[] arrayOfInt30 = { 1, 1, 2, 1, 3, 3 };
    int[] arrayOfInt40 = { 1, 1, 2, 3, 3, 1 };
    int[] arrayOfInt21 = { 1, 3, 2, 1, 3, 1 };
    int[] arrayOfInt50 = { 1, 1, 3, 1, 2, 3 };
    int[] arrayOfInt26 = { 1, 3, 3, 1, 2, 1 };
    int[] arrayOfInt59 = { 3, 1, 3, 1, 2, 1 };
    int[] arrayOfInt47 = { 2, 3, 1, 1, 3, 1 };
    int[] arrayOfInt1 = { 2, 1, 3, 3, 1, 1 };
    int[] arrayOfInt2 = { 2, 1, 3, 1, 3, 1 };
    int[] arrayOfInt7 = { 3, 1, 1, 1, 2, 3 };
    int[] arrayOfInt6 = { 3, 1, 1, 3, 2, 1 };
    int[] arrayOfInt10 = { 3, 3, 1, 1, 2, 1 };
    int[] arrayOfInt25 = { 3, 3, 2, 1, 1, 1 };
    int[] arrayOfInt24 = { 3, 1, 4, 1, 1, 1 };
    int[] arrayOfInt36 = { 4, 3, 1, 1, 1, 1 };
    int[] arrayOfInt52 = { 1, 1, 1, 4, 2, 2 };
    int[] arrayOfInt33 = { 1, 2, 1, 1, 2, 4 };
    int[] arrayOfInt31 = { 1, 2, 1, 4, 2, 1 };
    int[] arrayOfInt60 = { 1, 4, 1, 2, 2, 1 };
    int[] arrayOfInt42 = { 1, 2, 2, 4, 1, 1 };
    int[] arrayOfInt27 = { 2, 4, 1, 2, 1, 1 };
    int[] arrayOfInt55 = { 2, 2, 1, 1, 1, 4 };
    int[] arrayOfInt14 = { 4, 1, 3, 1, 1, 1 };
    int[] arrayOfInt54 = { 2, 4, 1, 1, 1, 2 };
    int[] arrayOfInt35 = { 1, 3, 4, 1, 1, 1 };
    int[] arrayOfInt57 = { 1, 1, 1, 2, 4, 2 };
    int[] arrayOfInt32 = { 1, 2, 1, 1, 4, 2 };
    int[] arrayOfInt64 = { 1, 2, 4, 1, 1, 2 };
    int[] arrayOfInt70 = { 4, 1, 1, 2, 1, 2 };
    int[] arrayOfInt58 = { 4, 1, 2, 1, 2, 1 };
    int[] arrayOfInt17 = { 1, 1, 1, 1, 4, 3 };
    int[] arrayOfInt12 = { 1, 1, 4, 3, 1, 1 };
    int[] arrayOfInt53 = { 4, 1, 1, 1, 1, 3 };
    int[] arrayOfInt18 = { 4, 1, 1, 3, 1, 1 };
    int[] arrayOfInt4 = { 1, 1, 3, 1, 4, 1 };
    int[] arrayOfInt48 = { 1, 1, 4, 1, 3, 1 };
    int[] arrayOfInt19 = { 4, 1, 1, 1, 3, 1 };
    int[] arrayOfInt38 = { 2, 1, 1, 4, 1, 2 };
    int[] arrayOfInt41 = { 2, 1, 1, 2, 3, 2 };
    CODE_PATTERNS = new int[][] { 
        arrayOfInt22, arrayOfInt29, arrayOfInt20, arrayOfInt51, arrayOfInt43, arrayOfInt37, arrayOfInt56, { 1, 2, 2, 3, 1, 2 }, arrayOfInt11, arrayOfInt15, 
        arrayOfInt3, { 2, 3, 1, 2, 1, 2 }, { 1, 1, 2, 2, 3, 2 }, { 1, 2, 2, 1, 3, 2 }, { 1, 2, 2, 2, 3, 1 }, { 1, 1, 3, 2, 2, 2 }, arrayOfInt67, arrayOfInt13, arrayOfInt49, arrayOfInt61, 
        arrayOfInt69, arrayOfInt63, arrayOfInt65, arrayOfInt62, arrayOfInt34, { 3, 2, 1, 1, 2, 2 }, arrayOfInt68, { 3, 1, 2, 2, 1, 2 }, arrayOfInt46, { 3, 2, 2, 2, 1, 1 }, 
        arrayOfInt5, arrayOfInt23, { 2, 3, 2, 1, 2, 1 }, arrayOfInt16, arrayOfInt8, arrayOfInt9, arrayOfInt66, arrayOfInt44, arrayOfInt28, arrayOfInt39, 
        arrayOfInt45, { 2, 3, 1, 3, 1, 1 }, arrayOfInt30, arrayOfInt40, arrayOfInt21, arrayOfInt50, { 1, 1, 3, 3, 2, 1 }, arrayOfInt26, arrayOfInt59, { 2, 1, 1, 3, 3, 1 }, 
        arrayOfInt47, { 2, 1, 3, 1, 1, 3 }, arrayOfInt1, arrayOfInt2, arrayOfInt7, arrayOfInt6, arrayOfInt10, { 3, 1, 2, 1, 1, 3 }, { 3, 1, 2, 3, 1, 1 }, arrayOfInt25, 
        arrayOfInt24, { 2, 2, 1, 4, 1, 1 }, arrayOfInt36, { 1, 1, 1, 2, 2, 4 }, arrayOfInt52, arrayOfInt33, arrayOfInt31, { 1, 4, 1, 1, 2, 2 }, arrayOfInt60, { 1, 1, 2, 2, 1, 4 }, 
        { 1, 1, 2, 4, 1, 2 }, { 1, 2, 2, 1, 1, 4 }, arrayOfInt42, { 1, 4, 2, 1, 1, 2 }, { 1, 4, 2, 2, 1, 1 }, arrayOfInt27, arrayOfInt55, arrayOfInt14, arrayOfInt54, arrayOfInt35, 
        arrayOfInt57, arrayOfInt32, { 1, 2, 1, 2, 4, 1 }, { 1, 1, 4, 2, 1, 2 }, arrayOfInt64, { 1, 2, 4, 2, 1, 1 }, arrayOfInt70, { 4, 2, 1, 1, 1, 2 }, { 4, 2, 1, 2, 1, 1 }, { 2, 1, 2, 1, 4, 1 }, 
        { 2, 1, 4, 1, 2, 1 }, arrayOfInt58, arrayOfInt17, { 1, 1, 1, 3, 4, 1 }, { 1, 3, 1, 1, 4, 1 }, { 1, 1, 4, 1, 1, 3 }, arrayOfInt12, arrayOfInt53, arrayOfInt18, arrayOfInt4, 
        arrayOfInt48, { 3, 1, 1, 1, 4, 1 }, arrayOfInt19, arrayOfInt38, { 2, 1, 1, 2, 1, 4 }, arrayOfInt41, { 2, 3, 3, 1, 1, 1, 2 } };
  }
  
  private static int decodeCode(BitArray paramBitArray, int[] paramArrayOfint, int paramInt) throws NotFoundException {
    recordPattern(paramBitArray, paramInt, paramArrayOfint);
    float f = 0.25F;
    int i = -1;
    paramInt = 0;
    while (true) {
      int[][] arrayOfInt = CODE_PATTERNS;
      if (paramInt < arrayOfInt.length) {
        float f2 = patternMatchVariance(paramArrayOfint, arrayOfInt[paramInt], 0.7F);
        float f1 = f;
        if (f2 < f) {
          i = paramInt;
          f1 = f2;
        } 
        paramInt++;
        f = f1;
        continue;
      } 
      if (i >= 0)
        return i; 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  private static int[] findStartPattern(BitArray paramBitArray) throws NotFoundException {
    int m = paramBitArray.getSize();
    int j = paramBitArray.getNextSet(0);
    int[] arrayOfInt = new int[6];
    boolean bool = false;
    int k = 0;
    int i = j;
    while (j < m) {
      int n;
      if (paramBitArray.get(j) != bool) {
        arrayOfInt[k] = arrayOfInt[k] + 1;
        n = k;
      } else {
        if (k == 5) {
          int i2 = -1;
          float f = 0.25F;
          n = 103;
          while (n <= 105) {
            float f2 = patternMatchVariance(arrayOfInt, CODE_PATTERNS[n], 0.7F);
            float f1 = f;
            if (f2 < f) {
              i2 = n;
              f1 = f2;
            } 
            n++;
            f = f1;
          } 
          if (i2 >= 0 && paramBitArray.isRange(Math.max(0, i - (j - i) / 2), i, false))
            return new int[] { i, j, i2 }; 
          i += arrayOfInt[0] + arrayOfInt[1];
          n = k - 1;
          System.arraycopy(arrayOfInt, 2, arrayOfInt, 0, n);
          arrayOfInt[n] = 0;
          arrayOfInt[k] = 0;
          n = k - 1;
        } else {
          n = k + 1;
        } 
        arrayOfInt[n] = 1;
        int i1 = bool ^ true;
      } 
      j++;
      k = n;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException, FormatException, ChecksumException {
    boolean bool;
    int i5 = 0;
    if (paramMap != null && paramMap.containsKey(DecodeHintType.ASSUME_GS1)) {
      bool = true;
    } else {
      bool = false;
    } 
    int[] arrayOfInt2 = findStartPattern(paramBitArray);
    int i9 = arrayOfInt2[2];
    ArrayList<Byte> arrayList = new ArrayList(20);
    arrayList.add(Byte.valueOf((byte)i9));
    switch (i9) {
      default:
        throw FormatException.getFormatInstance();
      case 105:
        i = 99;
        break;
      case 104:
        i = 100;
        break;
      case 103:
        i = 101;
        break;
    } 
    StringBuilder stringBuilder = new StringBuilder(20);
    int i6 = arrayOfInt2[0];
    int i2 = arrayOfInt2[1];
    int[] arrayOfInt1 = new int[6];
    int j = 1;
    int i10 = 0;
    byte b = 0;
    int m = b;
    int i3 = m;
    int n = i3;
    int i1 = n;
    int k = i1;
    int i7 = i1;
    int i4 = n;
    int i8 = m;
    m = i;
    i1 = i2;
    int i = i9;
    i2 = i10;
    n = i5;
    while (true) {
      if (b == 0) {
        int i11 = decodeCode(paramBitArray, arrayOfInt1, i1);
        arrayList.add(Byte.valueOf((byte)i11));
        if (i11 != 106)
          j = 1; 
        i10 = i;
        i9 = i4;
        if (i11 != 106) {
          i9 = i4 + 1;
          i10 = i + i9 * i11;
        } 
        i4 = i1;
        for (i = 0; i < 6; i++)
          i4 += arrayOfInt1[i]; 
        switch (i11) {
          default:
            switch (m) {
              default:
                i6 = n;
                i = m;
                i7 = j;
                i5 = k;
                break;
              case 101:
              
              case 100:
              
              case 99:
                if (i11 < 100) {
                  if (i11 < 10)
                    stringBuilder.append('0'); 
                  stringBuilder.append(i11);
                  i6 = n;
                  i = m;
                  i7 = j;
                  i5 = k;
                } else {
                  if (i11 != 106)
                    j = 0; 
                  if (i11 != 106) {
                    switch (i11) {
                      default:
                        i6 = n;
                        i = m;
                        i7 = j;
                        i5 = k;
                        break;
                      case 102:
                        if (stringBuilder.length() == 0) {
                          k = 1;
                        } else if (stringBuilder.length() == 1) {
                          k = 2;
                        } 
                        i6 = n;
                        i = m;
                        i7 = j;
                        i5 = k;
                        if (bool) {
                          if (stringBuilder.length() == 0) {
                            stringBuilder.append("]C1");
                            i6 = n;
                            i = m;
                            i7 = j;
                            i5 = k;
                            break;
                          } 
                          stringBuilder.append('\035');
                          i6 = n;
                          i = m;
                          i7 = j;
                          i5 = k;
                        } 
                        break;
                      case 101:
                        i = 0;
                        m = 101;
                        i5 = k;
                        break;
                      case 100:
                        i = 100;
                        i6 = n;
                        i7 = j;
                        i5 = k;
                        break;
                    } 
                  } else {
                    i = 0;
                    b = 1;
                    i5 = k;
                    break;
                  } 
                } 
                k = 0;
                j = i7;
                m = i;
                i = k;
                n = i6;
                break;
            } 
            k = m;
            if (i8 != 0)
              if (m == 101) {
                k = 100;
              } else {
                k = 101;
              }  
            continue;
          case 103:
          case 104:
          case 105:
            throw FormatException.getFormatInstance();
        } 
      } else {
        break;
      } 
      k = 0;
      j = i7;
      m = i;
      i = k;
      n = i6;
      break;
      i8 = i;
      i6 = i1;
      i1 = i4;
      i7 = i3;
      object = SYNTHETIC_LOCAL_VARIABLE_25;
      i = i10;
      m = k;
      i4 = i9;
      k = i5;
    } 
    n = paramBitArray.getNextUnset(i1);
    if (paramBitArray.isRange(n, Math.min(paramBitArray.getSize(), (n - i6) / 2 + n), false)) {
      if ((i - i4 * i7) % 103 == i7) {
        i = stringBuilder.length();
        if (i != 0) {
          if (i > 0 && j != 0)
            if (m == 99) {
              stringBuilder.delete(i - 2, i);
            } else {
              stringBuilder.delete(i - 1, i);
            }  
          float f2 = (arrayOfInt2[1] + arrayOfInt2[0]) / 2.0F;
          float f3 = i6;
          float f1 = (i1 - i6) / 2.0F;
          j = arrayList.size();
          byte[] arrayOfByte = new byte[j];
          for (i = 0; i < j; i++)
            arrayOfByte[i] = ((Byte)arrayList.get(i)).byteValue(); 
          String str = stringBuilder.toString();
          float f4 = paramInt;
          ResultPoint resultPoint1 = new ResultPoint(f2, f4);
          ResultPoint resultPoint2 = new ResultPoint(f3 + f1, f4);
          BarcodeFormat barcodeFormat = BarcodeFormat.CODE_128;
          Result result = new Result(str, arrayOfByte, new ResultPoint[] { resultPoint1, resultPoint2 }, barcodeFormat);
          result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]C" + k);
          return result;
        } 
        throw NotFoundException.getNotFoundInstance();
      } 
      throw ChecksumException.getChecksumInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\Code128Reader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */