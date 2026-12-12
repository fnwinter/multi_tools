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

public final class Code39Reader extends OneDReader {
  static final String ALPHABET_STRING = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%";
  
  static final int ASTERISK_ENCODING = 148;
  
  static final int[] CHARACTER_ENCODINGS = new int[] { 
      52, 289, 97, 352, 49, 304, 112, 37, 292, 100, 
      265, 73, 328, 25, 280, 88, 13, 268, 76, 28, 
      259, 67, 322, 19, 274, 82, 7, 262, 70, 22, 
      385, 193, 448, 145, 400, 208, 133, 388, 196, 168, 
      162, 138, 42 };
  
  private final int[] counters;
  
  private final StringBuilder decodeRowResult;
  
  private final boolean extendedMode;
  
  private final boolean usingCheckDigit;
  
  public Code39Reader() {
    this(false);
  }
  
  public Code39Reader(boolean paramBoolean) {
    this(paramBoolean, false);
  }
  
  public Code39Reader(boolean paramBoolean1, boolean paramBoolean2) {
    this.usingCheckDigit = paramBoolean1;
    this.extendedMode = paramBoolean2;
    this.decodeRowResult = new StringBuilder(20);
    this.counters = new int[9];
  }
  
  private static String decodeExtended(CharSequence paramCharSequence) throws FormatException {
    // Byte code:
    //   0: aload_0
    //   1: invokeinterface length : ()I
    //   6: istore #4
    //   8: new java/lang/StringBuilder
    //   11: dup
    //   12: iload #4
    //   14: invokespecial <init> : (I)V
    //   17: astore #5
    //   19: iconst_0
    //   20: istore_2
    //   21: iload_2
    //   22: iload #4
    //   24: if_icmpge -> 342
    //   27: aload_0
    //   28: iload_2
    //   29: invokeinterface charAt : (I)C
    //   34: istore_1
    //   35: iload_1
    //   36: bipush #43
    //   38: if_icmpeq -> 72
    //   41: iload_1
    //   42: bipush #36
    //   44: if_icmpeq -> 72
    //   47: iload_1
    //   48: bipush #37
    //   50: if_icmpeq -> 72
    //   53: iload_1
    //   54: bipush #47
    //   56: if_icmpne -> 62
    //   59: goto -> 72
    //   62: aload #5
    //   64: iload_1
    //   65: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   68: pop
    //   69: goto -> 332
    //   72: iload_2
    //   73: iconst_1
    //   74: iadd
    //   75: istore_3
    //   76: aload_0
    //   77: iload_3
    //   78: invokeinterface charAt : (I)C
    //   83: istore_2
    //   84: iload_1
    //   85: bipush #36
    //   87: if_icmpeq -> 305
    //   90: iload_1
    //   91: bipush #37
    //   93: if_icmpeq -> 169
    //   96: iload_1
    //   97: bipush #43
    //   99: if_icmpeq -> 147
    //   102: iload_1
    //   103: bipush #47
    //   105: if_icmpeq -> 113
    //   108: iconst_0
    //   109: istore_1
    //   110: goto -> 323
    //   113: iload_2
    //   114: bipush #65
    //   116: if_icmplt -> 131
    //   119: iload_2
    //   120: bipush #79
    //   122: if_icmpgt -> 131
    //   125: iinc #2, -32
    //   128: goto -> 320
    //   131: iload_2
    //   132: bipush #90
    //   134: if_icmpne -> 143
    //   137: bipush #58
    //   139: istore_1
    //   140: goto -> 323
    //   143: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   146: athrow
    //   147: iload_2
    //   148: bipush #65
    //   150: if_icmplt -> 165
    //   153: iload_2
    //   154: bipush #90
    //   156: if_icmpgt -> 165
    //   159: iinc #2, 32
    //   162: goto -> 320
    //   165: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   168: athrow
    //   169: iload_2
    //   170: bipush #65
    //   172: if_icmplt -> 187
    //   175: iload_2
    //   176: bipush #69
    //   178: if_icmpgt -> 187
    //   181: iinc #2, -38
    //   184: goto -> 320
    //   187: iload_2
    //   188: bipush #70
    //   190: if_icmplt -> 205
    //   193: iload_2
    //   194: bipush #74
    //   196: if_icmpgt -> 205
    //   199: iinc #2, -11
    //   202: goto -> 320
    //   205: iload_2
    //   206: bipush #75
    //   208: if_icmplt -> 223
    //   211: iload_2
    //   212: bipush #79
    //   214: if_icmpgt -> 223
    //   217: iinc #2, 16
    //   220: goto -> 320
    //   223: iload_2
    //   224: bipush #80
    //   226: if_icmplt -> 241
    //   229: iload_2
    //   230: bipush #84
    //   232: if_icmpgt -> 241
    //   235: iinc #2, 43
    //   238: goto -> 320
    //   241: iload_2
    //   242: bipush #85
    //   244: if_icmpne -> 250
    //   247: goto -> 108
    //   250: iload_2
    //   251: bipush #86
    //   253: if_icmpne -> 262
    //   256: bipush #64
    //   258: istore_1
    //   259: goto -> 323
    //   262: iload_2
    //   263: bipush #87
    //   265: if_icmpne -> 274
    //   268: bipush #96
    //   270: istore_1
    //   271: goto -> 323
    //   274: iload_2
    //   275: bipush #88
    //   277: if_icmpeq -> 299
    //   280: iload_2
    //   281: bipush #89
    //   283: if_icmpeq -> 299
    //   286: iload_2
    //   287: bipush #90
    //   289: if_icmpne -> 295
    //   292: goto -> 299
    //   295: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   298: athrow
    //   299: bipush #127
    //   301: istore_1
    //   302: goto -> 323
    //   305: iload_2
    //   306: bipush #65
    //   308: if_icmplt -> 338
    //   311: iload_2
    //   312: bipush #90
    //   314: if_icmpgt -> 338
    //   317: iinc #2, -64
    //   320: iload_2
    //   321: i2c
    //   322: istore_1
    //   323: aload #5
    //   325: iload_1
    //   326: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   329: pop
    //   330: iload_3
    //   331: istore_2
    //   332: iinc #2, 1
    //   335: goto -> 21
    //   338: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   341: athrow
    //   342: aload #5
    //   344: invokevirtual toString : ()Ljava/lang/String;
    //   347: areturn
  }
  
  private static int[] findAsteriskPattern(BitArray paramBitArray, int[] paramArrayOfint) throws NotFoundException {
    int m = paramBitArray.getSize();
    int j = paramBitArray.getNextSet(0);
    int k = paramArrayOfint.length;
    boolean bool = false;
    byte b = 0;
    int i = j;
    while (j < m) {
      if (paramBitArray.get(j) != bool) {
        paramArrayOfint[b] = paramArrayOfint[b] + 1;
      } else {
        if (b == k - 1) {
          if (toNarrowWidePattern(paramArrayOfint) == 148 && paramBitArray.isRange(Math.max(0, i - (j - i) / 2), i, false))
            return new int[] { i, j }; 
          i += paramArrayOfint[0] + paramArrayOfint[1];
          int i1 = b - 1;
          System.arraycopy(paramArrayOfint, 2, paramArrayOfint, 0, i1);
          paramArrayOfint[i1] = 0;
          paramArrayOfint[b] = 0;
          b--;
        } else {
          b++;
        } 
        paramArrayOfint[b] = 1;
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
          return "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%".charAt(b); 
        b++;
        continue;
      } 
      if (paramInt == 148)
        return '*'; 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  private static int toNarrowWidePattern(int[] paramArrayOfint) {
    int j = paramArrayOfint.length;
    boolean bool = false;
    for (int i = 0;; i = k) {
      int i2 = paramArrayOfint.length;
      int k = Integer.MAX_VALUE;
      int m = 0;
      while (m < i2) {
        int i4 = paramArrayOfint[m];
        int i3 = k;
        if (i4 < k) {
          i3 = k;
          if (i4 > i)
            i3 = i4; 
        } 
        m++;
        k = i3;
      } 
      i2 = 0;
      int i1 = 0;
      i = i1;
      m = i;
      int n = i;
      i = i1;
      i1 = i2;
      while (i1 < j) {
        int i5 = paramArrayOfint[i1];
        int i4 = i;
        int i3 = n;
        i2 = m;
        if (i5 > k) {
          i3 = n | 1 << j - 1 - i1;
          i4 = i + 1;
          i2 = m + i5;
        } 
        i1++;
        i = i4;
        n = i3;
        m = i2;
      } 
      if (i == 3) {
        i1 = i;
        i = bool;
        while (i < j && i1 > 0) {
          int i3 = paramArrayOfint[i];
          i2 = i1;
          if (i3 > k) {
            i2 = i1 - 1;
            if (i3 * 2 >= m)
              return -1; 
          } 
          i++;
          i1 = i2;
        } 
        return n;
      } 
      if (i <= 3)
        return -1; 
    } 
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException, ChecksumException, FormatException {
    int[] arrayOfInt2 = this.counters;
    Arrays.fill(arrayOfInt2, 0);
    StringBuilder stringBuilder = this.decodeRowResult;
    stringBuilder.setLength(0);
    int[] arrayOfInt1 = findAsteriskPattern(paramBitArray, arrayOfInt2);
    int i = paramBitArray.getNextSet(arrayOfInt1[1]);
    int j = paramBitArray.getSize();
    while (true) {
      recordPattern(paramBitArray, i, arrayOfInt2);
      int k = toNarrowWidePattern(arrayOfInt2);
      if (k >= 0) {
        char c = patternToChar(k);
        stringBuilder.append(c);
        int n = arrayOfInt2.length;
        k = 0;
        int m = i;
        while (k < n) {
          m += arrayOfInt2[k];
          k++;
        } 
        n = paramBitArray.getNextSet(m);
        if (c == '*') {
          stringBuilder.setLength(stringBuilder.length() - 1);
          int i1 = arrayOfInt2.length;
          m = 0;
          k = 0;
          while (m < i1) {
            k += arrayOfInt2[m];
            m++;
          } 
          if (n == j || (n - i - k) * 2 >= k) {
            if (this.usingCheckDigit) {
              j = stringBuilder.length() - 1;
              m = 0;
              n = 0;
              while (m < j) {
                n += "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%".indexOf(this.decodeRowResult.charAt(m));
                m++;
              } 
              if (stringBuilder.charAt(j) == "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%".charAt(n % 43)) {
                stringBuilder.setLength(j);
              } else {
                throw ChecksumException.getChecksumInstance();
              } 
            } 
            if (stringBuilder.length() != 0) {
              String str;
              if (this.extendedMode) {
                str = decodeExtended(stringBuilder);
              } else {
                str = stringBuilder.toString();
              } 
              float f4 = (arrayOfInt1[1] + arrayOfInt1[0]) / 2.0F;
              float f3 = i;
              float f2 = k / 2.0F;
              float f1 = paramInt;
              ResultPoint resultPoint2 = new ResultPoint(f4, f1);
              ResultPoint resultPoint1 = new ResultPoint(f3 + f2, f1);
              BarcodeFormat barcodeFormat = BarcodeFormat.CODE_39;
              Result result = new Result(str, null, new ResultPoint[] { resultPoint2, resultPoint1 }, barcodeFormat);
              result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]A0");
              return result;
            } 
            throw NotFoundException.getNotFoundInstance();
          } 
          throw NotFoundException.getNotFoundInstance();
        } 
        i = n;
        continue;
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\Code39Reader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */