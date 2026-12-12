package com.google.zxing.oned.rss;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.ResultPointCallback;
import com.google.zxing.common.BitArray;
import com.google.zxing.common.detector.MathUtils;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import java.util.Map;

public final class RSS14Reader extends AbstractRSSReader {
  private static final int[][] FINDER_PATTERNS;
  
  private static final int[] INSIDE_GSUM;
  
  private static final int[] INSIDE_ODD_TOTAL_SUBSET;
  
  private static final int[] INSIDE_ODD_WIDEST;
  
  private static final int[] OUTSIDE_EVEN_TOTAL_SUBSET = new int[] { 1, 10, 34, 70, 126 };
  
  private static final int[] OUTSIDE_GSUM;
  
  private static final int[] OUTSIDE_ODD_WIDEST;
  
  private final List<Pair> possibleLeftPairs = new ArrayList<>();
  
  private final List<Pair> possibleRightPairs = new ArrayList<>();
  
  static {
    INSIDE_ODD_TOTAL_SUBSET = new int[] { 4, 20, 48, 81 };
    OUTSIDE_GSUM = new int[] { 0, 161, 961, 2015, 2715 };
    INSIDE_GSUM = new int[] { 0, 336, 1036, 1516 };
    OUTSIDE_ODD_WIDEST = new int[] { 8, 6, 4, 3, 1 };
    INSIDE_ODD_WIDEST = new int[] { 2, 4, 6, 8 };
    int[] arrayOfInt1 = { 3, 8, 2, 1 };
    int[] arrayOfInt2 = { 2, 7, 4, 1 };
    FINDER_PATTERNS = new int[][] { arrayOfInt1, { 3, 5, 5, 1 }, { 3, 3, 7, 1 }, { 3, 1, 9, 1 }, arrayOfInt2, { 2, 5, 6, 1 }, { 2, 3, 8, 1 }, { 1, 5, 7, 1 }, { 1, 3, 9, 1 } };
  }
  
  private static void addOrTally(Collection<Pair> paramCollection, Pair paramPair) {
    // Byte code:
    //   0: aload_1
    //   1: ifnonnull -> 5
    //   4: return
    //   5: aload_0
    //   6: invokeinterface iterator : ()Ljava/util/Iterator;
    //   11: astore_2
    //   12: aload_2
    //   13: invokeinterface hasNext : ()Z
    //   18: ifeq -> 49
    //   21: aload_2
    //   22: invokeinterface next : ()Ljava/lang/Object;
    //   27: checkcast com/google/zxing/oned/rss/Pair
    //   30: astore_3
    //   31: aload_3
    //   32: invokevirtual getValue : ()I
    //   35: aload_1
    //   36: invokevirtual getValue : ()I
    //   39: if_icmpne -> 12
    //   42: aload_3
    //   43: invokevirtual incrementCount : ()V
    //   46: goto -> 57
    //   49: aload_0
    //   50: aload_1
    //   51: invokeinterface add : (Ljava/lang/Object;)Z
    //   56: pop
    //   57: return
  }
  
  private void adjustOddEvenCounts(boolean paramBoolean, int paramInt) throws NotFoundException {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getOddCounts : ()[I
    //   4: invokestatic sum : ([I)I
    //   7: istore #9
    //   9: aload_0
    //   10: invokevirtual getEvenCounts : ()[I
    //   13: invokestatic sum : ([I)I
    //   16: istore #10
    //   18: iconst_1
    //   19: istore #8
    //   21: iconst_0
    //   22: istore #7
    //   24: iload_1
    //   25: ifeq -> 102
    //   28: iload #9
    //   30: bipush #12
    //   32: if_icmple -> 43
    //   35: iconst_1
    //   36: istore_3
    //   37: iconst_0
    //   38: istore #4
    //   40: goto -> 62
    //   43: iload #9
    //   45: iconst_4
    //   46: if_icmpge -> 57
    //   49: iconst_1
    //   50: istore #4
    //   52: iconst_0
    //   53: istore_3
    //   54: goto -> 62
    //   57: iconst_0
    //   58: istore #4
    //   60: iconst_0
    //   61: istore_3
    //   62: iload #10
    //   64: bipush #12
    //   66: if_icmple -> 79
    //   69: iload #4
    //   71: istore #6
    //   73: iload_3
    //   74: istore #5
    //   76: goto -> 150
    //   79: iload #4
    //   81: istore #6
    //   83: iload_3
    //   84: istore #5
    //   86: iload #10
    //   88: iconst_4
    //   89: if_icmpge -> 186
    //   92: iload #4
    //   94: istore #6
    //   96: iload_3
    //   97: istore #5
    //   99: goto -> 178
    //   102: iload #9
    //   104: bipush #11
    //   106: if_icmple -> 117
    //   109: iconst_1
    //   110: istore #4
    //   112: iconst_0
    //   113: istore_3
    //   114: goto -> 136
    //   117: iload #9
    //   119: iconst_5
    //   120: if_icmpge -> 131
    //   123: iconst_1
    //   124: istore_3
    //   125: iconst_0
    //   126: istore #4
    //   128: goto -> 136
    //   131: iconst_0
    //   132: istore_3
    //   133: iconst_0
    //   134: istore #4
    //   136: iload #10
    //   138: bipush #10
    //   140: if_icmple -> 158
    //   143: iload #4
    //   145: istore #5
    //   147: iload_3
    //   148: istore #6
    //   150: iconst_1
    //   151: istore_3
    //   152: iconst_0
    //   153: istore #4
    //   155: goto -> 191
    //   158: iload_3
    //   159: istore #6
    //   161: iload #4
    //   163: istore #5
    //   165: iload #10
    //   167: iconst_4
    //   168: if_icmpge -> 186
    //   171: iload #4
    //   173: istore #5
    //   175: iload_3
    //   176: istore #6
    //   178: iconst_1
    //   179: istore #4
    //   181: iconst_0
    //   182: istore_3
    //   183: goto -> 191
    //   186: iconst_0
    //   187: istore #4
    //   189: iconst_0
    //   190: istore_3
    //   191: iload #9
    //   193: iload #10
    //   195: iadd
    //   196: iload_2
    //   197: isub
    //   198: istore #11
    //   200: iload #9
    //   202: iconst_1
    //   203: iand
    //   204: iload_1
    //   205: if_icmpne -> 213
    //   208: iconst_1
    //   209: istore_2
    //   210: goto -> 215
    //   213: iconst_0
    //   214: istore_2
    //   215: iload #10
    //   217: iconst_1
    //   218: iand
    //   219: iconst_1
    //   220: if_icmpne -> 226
    //   223: iconst_1
    //   224: istore #7
    //   226: iload #11
    //   228: iconst_m1
    //   229: if_icmpeq -> 332
    //   232: iload #11
    //   234: ifeq -> 280
    //   237: iload #11
    //   239: iconst_1
    //   240: if_icmpne -> 276
    //   243: iload_2
    //   244: ifeq -> 262
    //   247: iload #7
    //   249: ifne -> 258
    //   252: iconst_1
    //   253: istore #5
    //   255: goto -> 322
    //   258: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   261: athrow
    //   262: iload #7
    //   264: ifeq -> 272
    //   267: iconst_1
    //   268: istore_3
    //   269: goto -> 322
    //   272: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   275: athrow
    //   276: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   279: athrow
    //   280: iload_2
    //   281: ifeq -> 317
    //   284: iload #7
    //   286: ifeq -> 313
    //   289: iload #9
    //   291: iload #10
    //   293: if_icmpge -> 304
    //   296: iconst_1
    //   297: istore_3
    //   298: iload #8
    //   300: istore_2
    //   301: goto -> 362
    //   304: iconst_1
    //   305: istore #4
    //   307: iconst_1
    //   308: istore #5
    //   310: goto -> 322
    //   313: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   316: athrow
    //   317: iload #7
    //   319: ifne -> 328
    //   322: iload #6
    //   324: istore_2
    //   325: goto -> 362
    //   328: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   331: athrow
    //   332: iload_2
    //   333: ifeq -> 351
    //   336: iload #7
    //   338: ifne -> 347
    //   341: iload #8
    //   343: istore_2
    //   344: goto -> 362
    //   347: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   350: athrow
    //   351: iload #7
    //   353: ifeq -> 448
    //   356: iconst_1
    //   357: istore #4
    //   359: goto -> 322
    //   362: iload_2
    //   363: ifeq -> 389
    //   366: iload #5
    //   368: ifne -> 385
    //   371: aload_0
    //   372: invokevirtual getOddCounts : ()[I
    //   375: aload_0
    //   376: invokevirtual getOddRoundingErrors : ()[F
    //   379: invokestatic increment : ([I[F)V
    //   382: goto -> 389
    //   385: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   388: athrow
    //   389: iload #5
    //   391: ifeq -> 405
    //   394: aload_0
    //   395: invokevirtual getOddCounts : ()[I
    //   398: aload_0
    //   399: invokevirtual getOddRoundingErrors : ()[F
    //   402: invokestatic decrement : ([I[F)V
    //   405: iload #4
    //   407: ifeq -> 432
    //   410: iload_3
    //   411: ifne -> 428
    //   414: aload_0
    //   415: invokevirtual getEvenCounts : ()[I
    //   418: aload_0
    //   419: invokevirtual getOddRoundingErrors : ()[F
    //   422: invokestatic increment : ([I[F)V
    //   425: goto -> 432
    //   428: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   431: athrow
    //   432: iload_3
    //   433: ifeq -> 447
    //   436: aload_0
    //   437: invokevirtual getEvenCounts : ()[I
    //   440: aload_0
    //   441: invokevirtual getEvenRoundingErrors : ()[F
    //   444: invokestatic decrement : ([I[F)V
    //   447: return
    //   448: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   451: athrow
  }
  
  private static boolean checkChecksum(Pair paramPair1, Pair paramPair2) {
    boolean bool;
    int m = paramPair1.getChecksumPortion();
    int k = paramPair2.getChecksumPortion();
    int j = paramPair1.getFinderPattern().getValue() * 9 + paramPair2.getFinderPattern().getValue();
    int i = j;
    if (j > 72)
      i = j - 1; 
    j = i;
    if (i > 8)
      j = i - 1; 
    if ((m + k * 16) % 79 == j) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static Result constructResult(Pair paramPair1, Pair paramPair2) {
    String str2 = String.valueOf(paramPair1.getValue() * 4537077L + paramPair2.getValue());
    StringBuilder stringBuilder = new StringBuilder(14);
    int i;
    for (i = 13 - str2.length(); i > 0; i--)
      stringBuilder.append('0'); 
    stringBuilder.append(str2);
    int j = 0;
    i = 0;
    while (j < 13) {
      int m = stringBuilder.charAt(j) - 48;
      int k = m;
      if ((j & 0x1) == 0)
        k = m * 3; 
      i += k;
      j++;
    } 
    j = 10 - i % 10;
    i = j;
    if (j == 10)
      i = 0; 
    stringBuilder.append(i);
    ResultPoint[] arrayOfResultPoint2 = paramPair1.getFinderPattern().getResultPoints();
    ResultPoint[] arrayOfResultPoint1 = paramPair2.getFinderPattern().getResultPoints();
    String str1 = stringBuilder.toString();
    ResultPoint resultPoint1 = arrayOfResultPoint2[0];
    ResultPoint resultPoint3 = arrayOfResultPoint2[1];
    ResultPoint resultPoint4 = arrayOfResultPoint1[0];
    ResultPoint resultPoint2 = arrayOfResultPoint1[1];
    BarcodeFormat barcodeFormat = BarcodeFormat.RSS_14;
    Result result = new Result(str1, null, new ResultPoint[] { resultPoint1, resultPoint3, resultPoint4, resultPoint2 }, barcodeFormat);
    result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]e0");
    return result;
  }
  
  private DataCharacter decodeDataCharacter(BitArray paramBitArray, FinderPattern paramFinderPattern, boolean paramBoolean) throws NotFoundException {
    int[] arrayOfInt3 = getDataCharacterCounters();
    Arrays.fill(arrayOfInt3, 0);
    if (paramBoolean) {
      recordPatternInReverse(paramBitArray, paramFinderPattern.getStartEnd()[0], arrayOfInt3);
    } else {
      recordPattern(paramBitArray, paramFinderPattern.getStartEnd()[1], arrayOfInt3);
      j = arrayOfInt3.length - 1;
      byte b = 0;
      while (b < j) {
        int i1 = arrayOfInt3[b];
        arrayOfInt3[b] = arrayOfInt3[j];
        arrayOfInt3[j] = i1;
        b++;
        j--;
      } 
    } 
    if (paramBoolean) {
      j = 16;
    } else {
      j = 15;
    } 
    float f = MathUtils.sum(arrayOfInt3) / j;
    int[] arrayOfInt1 = getOddCounts();
    int[] arrayOfInt2 = getEvenCounts();
    float[] arrayOfFloat1 = getOddRoundingErrors();
    float[] arrayOfFloat2 = getEvenRoundingErrors();
    int k;
    for (k = 0; k < arrayOfInt3.length; k++) {
      int i1;
      float f1 = arrayOfInt3[k] / f;
      int i2 = (int)(0.5F + f1);
      if (i2 < 1) {
        i1 = 1;
      } else {
        i1 = i2;
        if (i2 > 8)
          i1 = 8; 
      } 
      i2 = k / 2;
      if ((k & 0x1) == 0) {
        arrayOfInt1[i2] = i1;
        arrayOfFloat1[i2] = f1 - i1;
      } else {
        arrayOfInt2[i2] = i1;
        arrayOfFloat2[i2] = f1 - i1;
      } 
    } 
    adjustOddEvenCounts(paramBoolean, j);
    k = arrayOfInt1.length - 1;
    int j = 0;
    int i = 0;
    while (k >= 0) {
      int i1 = arrayOfInt1[k];
      j = j * 9 + i1;
      i += i1;
      k--;
    } 
    int m = arrayOfInt2.length - 1;
    int n = 0;
    k = 0;
    while (m >= 0) {
      int i1 = arrayOfInt2[m];
      n = n * 9 + i1;
      k += i1;
      m--;
    } 
    j += n * 3;
    if (paramBoolean) {
      if ((i & 0x1) == 0 && i <= 12 && i >= 4) {
        k = (12 - i) / 2;
        m = OUTSIDE_ODD_WIDEST[k];
        i = RSSUtils.getRSSvalue(arrayOfInt1, m, false);
        m = RSSUtils.getRSSvalue(arrayOfInt2, 9 - m, true);
        return new DataCharacter(i * OUTSIDE_EVEN_TOTAL_SUBSET[k] + m + OUTSIDE_GSUM[k], j);
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
    if ((k & 0x1) == 0 && k <= 10 && k >= 4) {
      k = (10 - k) / 2;
      i = INSIDE_ODD_WIDEST[k];
      m = RSSUtils.getRSSvalue(arrayOfInt1, i, true);
      return new DataCharacter(RSSUtils.getRSSvalue(arrayOfInt2, 9 - i, false) * INSIDE_ODD_TOTAL_SUBSET[k] + m + INSIDE_GSUM[k], j);
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private Pair decodePair(BitArray paramBitArray, boolean paramBoolean, int paramInt, Map<DecodeHintType, ?> paramMap) {
    try {
      ResultPointCallback resultPointCallback;
      FinderPattern finderPattern = parseFoundFinderPattern(paramBitArray, paramInt, paramBoolean, findFinderPattern(paramBitArray, paramBoolean));
      if (paramMap == null) {
        paramMap = null;
      } else {
        resultPointCallback = (ResultPointCallback)paramMap.get(DecodeHintType.NEED_RESULT_POINT_CALLBACK);
      } 
      if (resultPointCallback != null) {
        int[] arrayOfInt = finderPattern.getStartEnd();
        float f2 = (arrayOfInt[0] + arrayOfInt[1] - 1) / 2.0F;
        float f1 = f2;
        if (paramBoolean)
          f1 = (paramBitArray.getSize() - 1) - f2; 
        ResultPoint resultPoint = new ResultPoint();
        this(f1, paramInt);
        resultPointCallback.foundPossibleResultPoint(resultPoint);
      } 
      DataCharacter dataCharacter = decodeDataCharacter(paramBitArray, finderPattern, true);
      null = decodeDataCharacter(paramBitArray, finderPattern, false);
      return new Pair(dataCharacter.getValue() * 1597 + null.getValue(), dataCharacter.getChecksumPortion() + null.getChecksumPortion() * 4, finderPattern);
    } catch (NotFoundException notFoundException) {
      return null;
    } 
  }
  
  private int[] findFinderPattern(BitArray paramBitArray, int paramBoolean) throws NotFoundException {
    int[] arrayOfInt = getDecodeFinderCounters();
    arrayOfInt[0] = 0;
    arrayOfInt[1] = 0;
    arrayOfInt[2] = 0;
    arrayOfInt[3] = 0;
    int n = paramBitArray.getSize();
    int i = 0;
    int i1 = 0;
    while (i < n) {
      i1 = paramBitArray.get(i) ^ true;
      if (paramBoolean == i1)
        break; 
      i++;
    } 
    int m = 0;
    int j = i;
    int k = i;
    while (k < n) {
      if (paramBitArray.get(k) != i1) {
        arrayOfInt[m] = arrayOfInt[m] + 1;
        i = m;
      } else {
        if (m == 3) {
          if (isFinderPattern(arrayOfInt))
            return new int[] { j, k }; 
          j += arrayOfInt[0] + arrayOfInt[1];
          arrayOfInt[0] = arrayOfInt[2];
          arrayOfInt[1] = arrayOfInt[3];
          arrayOfInt[2] = 0;
          arrayOfInt[3] = 0;
          i = m - 1;
        } else {
          i = m + 1;
        } 
        arrayOfInt[i] = 1;
        int i2 = i1 ^ 0x1;
      } 
      k++;
      m = i;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private FinderPattern parseFoundFinderPattern(BitArray paramBitArray, int paramInt, boolean paramBoolean, int[] paramArrayOfint) throws NotFoundException {
    boolean bool = paramBitArray.get(paramArrayOfint[0]);
    int i;
    for (i = paramArrayOfint[0] - 1; i >= 0 && bool != paramBitArray.get(i); i--);
    int k = i + 1;
    i = paramArrayOfint[0];
    int[] arrayOfInt = getDecodeFinderCounters();
    System.arraycopy(arrayOfInt, 0, arrayOfInt, 1, arrayOfInt.length - 1);
    arrayOfInt[0] = i - k;
    int m = parseFinderValue(arrayOfInt, FINDER_PATTERNS);
    int j = paramArrayOfint[1];
    if (paramBoolean) {
      i = paramBitArray.getSize();
      j = paramBitArray.getSize() - 1 - j;
      i = i - 1 - k;
    } else {
      i = k;
    } 
    return new FinderPattern(m, new int[] { k, paramArrayOfint[1] }, i, j, paramInt);
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException {
    pair2 = decodePair(paramBitArray, false, paramInt, paramMap);
    addOrTally(this.possibleLeftPairs, pair2);
    paramBitArray.reverse();
    Pair pair1 = decodePair(paramBitArray, true, paramInt, paramMap);
    addOrTally(this.possibleRightPairs, pair1);
    paramBitArray.reverse();
    for (Pair pair2 : this.possibleLeftPairs) {
      if (pair2.getCount() > 1)
        for (Pair pair : this.possibleRightPairs) {
          if (pair.getCount() > 1 && checkChecksum(pair2, pair))
            return constructResult(pair2, pair); 
        }  
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  public void reset() {
    this.possibleLeftPairs.clear();
    this.possibleRightPairs.clear();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\RSS14Reader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */