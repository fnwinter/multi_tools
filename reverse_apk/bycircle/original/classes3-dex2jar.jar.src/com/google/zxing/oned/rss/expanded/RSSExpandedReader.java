package com.google.zxing.oned.rss.expanded;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.DecodeHintType;
import com.google.zxing.FormatException;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.ResultMetadataType;
import com.google.zxing.ResultPoint;
import com.google.zxing.common.BitArray;
import com.google.zxing.common.detector.MathUtils;
import com.google.zxing.oned.rss.AbstractRSSReader;
import com.google.zxing.oned.rss.DataCharacter;
import com.google.zxing.oned.rss.FinderPattern;
import com.google.zxing.oned.rss.RSSUtils;
import com.google.zxing.oned.rss.expanded.decoders.AbstractExpandedDecoder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

public final class RSSExpandedReader extends AbstractRSSReader {
  private static final float DATA_CHARACTER_MODULES = 17.0F;
  
  private static final int[] EVEN_TOTAL_SUBSET;
  
  private static final int[][] FINDER_PATTERNS;
  
  private static final float FINDER_PATTERN_MODULES = 15.0F;
  
  private static final int[][] FINDER_PATTERN_SEQUENCES;
  
  private static final int FINDER_PAT_A = 0;
  
  private static final int FINDER_PAT_B = 1;
  
  private static final int FINDER_PAT_C = 2;
  
  private static final int FINDER_PAT_D = 3;
  
  private static final int FINDER_PAT_E = 4;
  
  private static final int FINDER_PAT_F = 5;
  
  private static final int[] GSUM;
  
  private static final float MAX_FINDER_PATTERN_DISTANCE_VARIANCE = 0.1F;
  
  private static final int MAX_PAIRS = 11;
  
  private static final int[] SYMBOL_WIDEST = new int[] { 7, 5, 4, 3, 1 };
  
  private static final int[][] WEIGHTS;
  
  private final List<ExpandedPair> pairs = new ArrayList<>(11);
  
  private final List<ExpandedRow> rows = new ArrayList<>();
  
  private final int[] startEnd = new int[2];
  
  private boolean startFromEven;
  
  static {
    EVEN_TOTAL_SUBSET = new int[] { 4, 20, 52, 104, 204 };
    GSUM = new int[] { 0, 348, 1388, 2948, 3988 };
    FINDER_PATTERNS = new int[][] { { 1, 8, 4, 1 }, { 3, 6, 4, 1 }, { 3, 4, 6, 1 }, { 3, 2, 8, 1 }, { 2, 6, 5, 1 }, { 2, 2, 9, 1 } };
    WEIGHTS = new int[][] { 
        { 1, 3, 9, 27, 81, 32, 96, 77 }, { 20, 60, 180, 118, 143, 7, 21, 63 }, { 189, 145, 13, 39, 117, 140, 209, 205 }, { 193, 157, 49, 147, 19, 57, 171, 91 }, { 62, 186, 136, 197, 169, 85, 44, 132 }, { 185, 133, 188, 142, 4, 12, 36, 108 }, { 113, 128, 173, 97, 80, 29, 87, 50 }, { 150, 28, 84, 41, 123, 158, 52, 156 }, { 46, 138, 203, 187, 139, 206, 196, 166 }, { 76, 17, 51, 153, 37, 111, 122, 155 }, 
        { 43, 129, 176, 106, 107, 110, 119, 146 }, { 16, 48, 144, 10, 30, 90, 59, 177 }, { 109, 116, 137, 200, 178, 112, 125, 164 }, { 70, 210, 208, 202, 184, 130, 179, 115 }, { 134, 191, 151, 31, 93, 68, 204, 190 }, { 148, 22, 66, 198, 172, 94, 71, 2 }, { 6, 18, 54, 162, 64, 192, 154, 40 }, { 120, 149, 25, 75, 14, 42, 126, 167 }, { 79, 26, 78, 23, 69, 207, 199, 175 }, { 103, 98, 83, 38, 114, 131, 182, 124 }, 
        { 161, 61, 183, 127, 170, 88, 53, 159 }, { 55, 165, 73, 8, 24, 72, 5, 15 }, { 45, 135, 194, 160, 58, 174, 100, 89 } };
    int[] arrayOfInt3 = { 0, 0 };
    int[] arrayOfInt1 = { 0, 1, 1 };
    int[] arrayOfInt6 = { 0, 2, 1, 3 };
    int[] arrayOfInt8 = { 0, 4, 1, 3, 3, 5 };
    int[] arrayOfInt4 = { 0, 4, 1, 3, 4, 5, 5 };
    int[] arrayOfInt7 = { 0, 0, 1, 1, 2, 2, 3, 3 };
    int[] arrayOfInt2 = { 0, 0, 1, 1, 2, 2, 3, 4, 5, 5 };
    int[] arrayOfInt5 = { 
        0, 0, 1, 1, 2, 3, 3, 4, 4, 5, 
        5 };
    FINDER_PATTERN_SEQUENCES = new int[][] { arrayOfInt3, arrayOfInt1, arrayOfInt6, { 0, 4, 1, 3, 2 }, arrayOfInt8, arrayOfInt4, arrayOfInt7, { 0, 0, 1, 1, 2, 2, 3, 4, 4 }, arrayOfInt2, arrayOfInt5 };
  }
  
  private void adjustOddEvenCounts(int paramInt) throws NotFoundException {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getOddCounts : ()[I
    //   4: invokestatic sum : ([I)I
    //   7: istore #8
    //   9: aload_0
    //   10: invokevirtual getEvenCounts : ()[I
    //   13: invokestatic sum : ([I)I
    //   16: istore #9
    //   18: iconst_1
    //   19: istore #7
    //   21: iconst_0
    //   22: istore #6
    //   24: iload #8
    //   26: bipush #13
    //   28: if_icmple -> 39
    //   31: iconst_1
    //   32: istore_2
    //   33: iconst_0
    //   34: istore #5
    //   36: goto -> 58
    //   39: iload #8
    //   41: iconst_4
    //   42: if_icmpge -> 53
    //   45: iconst_1
    //   46: istore #5
    //   48: iconst_0
    //   49: istore_2
    //   50: goto -> 58
    //   53: iconst_0
    //   54: istore #5
    //   56: iconst_0
    //   57: istore_2
    //   58: iload #9
    //   60: bipush #13
    //   62: if_icmple -> 73
    //   65: iconst_1
    //   66: istore_3
    //   67: iconst_0
    //   68: istore #4
    //   70: goto -> 92
    //   73: iload #9
    //   75: iconst_4
    //   76: if_icmpge -> 87
    //   79: iconst_1
    //   80: istore #4
    //   82: iconst_0
    //   83: istore_3
    //   84: goto -> 92
    //   87: iconst_0
    //   88: istore #4
    //   90: iconst_0
    //   91: istore_3
    //   92: iload #8
    //   94: iload #9
    //   96: iadd
    //   97: iload_1
    //   98: isub
    //   99: istore #10
    //   101: iload #8
    //   103: iconst_1
    //   104: iand
    //   105: iconst_1
    //   106: if_icmpne -> 114
    //   109: iconst_1
    //   110: istore_1
    //   111: goto -> 116
    //   114: iconst_0
    //   115: istore_1
    //   116: iload #9
    //   118: iconst_1
    //   119: iand
    //   120: ifne -> 126
    //   123: iconst_1
    //   124: istore #6
    //   126: iload #10
    //   128: iconst_m1
    //   129: if_icmpeq -> 230
    //   132: iload #10
    //   134: ifeq -> 179
    //   137: iload #10
    //   139: iconst_1
    //   140: if_icmpne -> 175
    //   143: iload_1
    //   144: ifeq -> 161
    //   147: iload #6
    //   149: ifne -> 157
    //   152: iconst_1
    //   153: istore_2
    //   154: goto -> 220
    //   157: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   160: athrow
    //   161: iload #6
    //   163: ifeq -> 171
    //   166: iconst_1
    //   167: istore_3
    //   168: goto -> 220
    //   171: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   174: athrow
    //   175: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   178: athrow
    //   179: iload_1
    //   180: ifeq -> 215
    //   183: iload #6
    //   185: ifeq -> 211
    //   188: iload #8
    //   190: iload #9
    //   192: if_icmpge -> 203
    //   195: iconst_1
    //   196: istore_3
    //   197: iload #7
    //   199: istore_1
    //   200: goto -> 260
    //   203: iconst_1
    //   204: istore #4
    //   206: iconst_1
    //   207: istore_2
    //   208: goto -> 220
    //   211: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   214: athrow
    //   215: iload #6
    //   217: ifne -> 226
    //   220: iload #5
    //   222: istore_1
    //   223: goto -> 260
    //   226: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   229: athrow
    //   230: iload_1
    //   231: ifeq -> 249
    //   234: iload #6
    //   236: ifne -> 245
    //   239: iload #7
    //   241: istore_1
    //   242: goto -> 260
    //   245: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   248: athrow
    //   249: iload #6
    //   251: ifeq -> 344
    //   254: iconst_1
    //   255: istore #4
    //   257: goto -> 220
    //   260: iload_1
    //   261: ifeq -> 286
    //   264: iload_2
    //   265: ifne -> 282
    //   268: aload_0
    //   269: invokevirtual getOddCounts : ()[I
    //   272: aload_0
    //   273: invokevirtual getOddRoundingErrors : ()[F
    //   276: invokestatic increment : ([I[F)V
    //   279: goto -> 286
    //   282: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   285: athrow
    //   286: iload_2
    //   287: ifeq -> 301
    //   290: aload_0
    //   291: invokevirtual getOddCounts : ()[I
    //   294: aload_0
    //   295: invokevirtual getOddRoundingErrors : ()[F
    //   298: invokestatic decrement : ([I[F)V
    //   301: iload #4
    //   303: ifeq -> 328
    //   306: iload_3
    //   307: ifne -> 324
    //   310: aload_0
    //   311: invokevirtual getEvenCounts : ()[I
    //   314: aload_0
    //   315: invokevirtual getOddRoundingErrors : ()[F
    //   318: invokestatic increment : ([I[F)V
    //   321: goto -> 328
    //   324: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   327: athrow
    //   328: iload_3
    //   329: ifeq -> 343
    //   332: aload_0
    //   333: invokevirtual getEvenCounts : ()[I
    //   336: aload_0
    //   337: invokevirtual getEvenRoundingErrors : ()[F
    //   340: invokestatic decrement : ([I[F)V
    //   343: return
    //   344: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   347: athrow
  }
  
  private boolean checkChecksum() {
    List<ExpandedPair> list = this.pairs;
    boolean bool = false;
    ExpandedPair expandedPair = list.get(0);
    DataCharacter dataCharacter1 = expandedPair.getLeftChar();
    DataCharacter dataCharacter2 = expandedPair.getRightChar();
    if (dataCharacter2 == null)
      return false; 
    int i = dataCharacter2.getChecksumPortion();
    byte b1 = 2;
    for (byte b2 = 1; b2 < this.pairs.size(); b2++) {
      ExpandedPair expandedPair1 = this.pairs.get(b2);
      i += expandedPair1.getLeftChar().getChecksumPortion();
      DataCharacter dataCharacter = expandedPair1.getRightChar();
      if (dataCharacter != null) {
        i += dataCharacter.getChecksumPortion();
        b1 += 2;
      } else {
        b1++;
      } 
    } 
    if ((b1 - 4) * 211 + i % 211 == dataCharacter1.getValue())
      bool = true; 
    return bool;
  }
  
  private List<ExpandedPair> checkRows(List<ExpandedRow> paramList, int paramInt) throws NotFoundException {
    while (true) {
      if (paramInt < this.rows.size()) {
        ExpandedRow expandedRow = this.rows.get(paramInt);
        this.pairs.clear();
        for (ExpandedRow expandedRow1 : paramList)
          this.pairs.addAll(expandedRow1.getPairs()); 
        this.pairs.addAll(expandedRow.getPairs());
        if (isValidSequence(this.pairs, false)) {
          if (checkChecksum())
            return this.pairs; 
          ArrayList<ExpandedRow> arrayList = new ArrayList<>(paramList);
          arrayList.add(expandedRow);
          try {
            return checkRows(arrayList, paramInt + 1);
          } catch (NotFoundException notFoundException) {}
        } 
        paramInt++;
        continue;
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
  }
  
  private List<ExpandedPair> checkRows(boolean paramBoolean) {
    int i = this.rows.size();
    List<ExpandedPair> list = null;
    if (i > 25) {
      this.rows.clear();
      return null;
    } 
    this.pairs.clear();
    if (paramBoolean)
      Collections.reverse(this.rows); 
    try {
      ArrayList<ExpandedRow> arrayList = new ArrayList();
      this();
      List<ExpandedPair> list1 = checkRows(arrayList, 0);
      list = list1;
    } catch (NotFoundException notFoundException) {}
    if (paramBoolean)
      Collections.reverse(this.rows); 
    return list;
  }
  
  static Result constructResult(List<ExpandedPair> paramList) throws NotFoundException, FormatException {
    String str = AbstractExpandedDecoder.createDecoder(BitArrayBuilder.buildBitArray(paramList)).parseInformation();
    ResultPoint[] arrayOfResultPoint1 = ((ExpandedPair)paramList.get(0)).getFinderPattern().getResultPoints();
    ResultPoint[] arrayOfResultPoint2 = ((ExpandedPair)paramList.get(paramList.size() - 1)).getFinderPattern().getResultPoints();
    ResultPoint resultPoint1 = arrayOfResultPoint1[0];
    ResultPoint resultPoint3 = arrayOfResultPoint1[1];
    ResultPoint resultPoint2 = arrayOfResultPoint2[0];
    ResultPoint resultPoint4 = arrayOfResultPoint2[1];
    BarcodeFormat barcodeFormat = BarcodeFormat.RSS_EXPANDED;
    Result result = new Result(str, null, new ResultPoint[] { resultPoint1, resultPoint3, resultPoint2, resultPoint4 }, barcodeFormat);
    result.putMetadata(ResultMetadataType.SYMBOLOGY_IDENTIFIER, "]e0");
    return result;
  }
  
  private void findNextPair(BitArray paramBitArray, List<ExpandedPair> paramList, int paramInt) throws NotFoundException {
    int[] arrayOfInt = getDecodeFinderCounters();
    arrayOfInt[0] = 0;
    arrayOfInt[1] = 0;
    arrayOfInt[2] = 0;
    arrayOfInt[3] = 0;
    int m = paramBitArray.getSize();
    if (paramInt < 0)
      if (paramList.isEmpty()) {
        paramInt = 0;
      } else {
        paramInt = ((ExpandedPair)paramList.get(paramList.size() - 1)).getFinderPattern().getStartEnd()[1];
      }  
    if (paramList.size() % 2 != 0) {
      b = 1;
    } else {
      b = 0;
    } 
    int i = b;
    if (this.startFromEven)
      i = b ^ 0x1; 
    int n = 0;
    while (paramInt < m) {
      boolean bool = paramBitArray.get(paramInt);
      n = bool ^ true;
      if (bool)
        break; 
      paramInt++;
    } 
    byte b = 0;
    int k = paramInt;
    int j = paramInt;
    paramInt = k;
    while (j < m) {
      if (paramBitArray.get(j) != n) {
        arrayOfInt[b] = arrayOfInt[b] + 1;
      } else {
        if (b == 3) {
          if (i != 0)
            reverseCounters(arrayOfInt); 
          if (isFinderPattern(arrayOfInt)) {
            int[] arrayOfInt1 = this.startEnd;
            arrayOfInt1[0] = paramInt;
            arrayOfInt1[1] = j;
            return;
          } 
          if (i != 0)
            reverseCounters(arrayOfInt); 
          paramInt += arrayOfInt[0] + arrayOfInt[1];
          arrayOfInt[0] = arrayOfInt[2];
          arrayOfInt[1] = arrayOfInt[3];
          arrayOfInt[2] = 0;
          arrayOfInt[3] = 0;
          b--;
        } else {
          b++;
        } 
        arrayOfInt[b] = 1;
        n ^= 0x1;
      } 
      j++;
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  private static int getNextSecondBar(BitArray paramBitArray, int paramInt) {
    if (paramBitArray.get(paramInt)) {
      paramInt = paramBitArray.getNextSet(paramBitArray.getNextUnset(paramInt));
    } else {
      paramInt = paramBitArray.getNextUnset(paramBitArray.getNextSet(paramInt));
    } 
    return paramInt;
  }
  
  private static boolean isNotA1left(FinderPattern paramFinderPattern, boolean paramBoolean1, boolean paramBoolean2) {
    return (paramFinderPattern.getValue() != 0 || !paramBoolean1 || !paramBoolean2);
  }
  
  private static boolean isPartialRow(Iterable<ExpandedPair> paramIterable, Iterable<ExpandedRow> paramIterable1) {
    label15: for (ExpandedRow expandedRow : paramIterable1) {
      label13: for (ExpandedPair expandedPair : paramIterable) {
        Iterator<ExpandedPair> iterator = expandedRow.getPairs().iterator();
        while (iterator.hasNext()) {
          if (expandedPair.equals(iterator.next()))
            continue label13; 
        } 
        continue label15;
      } 
      return true;
    } 
    return false;
  }
  
  private static boolean isValidSequence(List<ExpandedPair> paramList, boolean paramBoolean) {
    for (int[] arrayOfInt : FINDER_PATTERN_SEQUENCES) {
      int i = paramList.size();
      int j = arrayOfInt.length;
      if (paramBoolean ? (i == j) : (i <= j)) {
        i = 0;
        while (true) {
          if (i < paramList.size()) {
            if (((ExpandedPair)paramList.get(i)).getFinderPattern().getValue() != arrayOfInt[i])
              break; 
            i++;
            continue;
          } 
          return true;
        } 
      } 
    } 
    return false;
  }
  
  private static boolean mayFollow(List<ExpandedPair> paramList, int paramInt) {
    if (paramList.isEmpty())
      return true; 
    for (int[] arrayOfInt : FINDER_PATTERN_SEQUENCES) {
      if (paramList.size() + 1 <= arrayOfInt.length)
        for (int i = paramList.size(); i < arrayOfInt.length; i++) {
          if (arrayOfInt[i] == paramInt) {
            byte b = 0;
            while (true) {
              if (b < paramList.size()) {
                if (arrayOfInt[i - b - 1] != ((ExpandedPair)paramList.get(paramList.size() - b - 1)).getFinderPattern().getValue())
                  break; 
                b++;
                continue;
              } 
              return true;
            } 
          } 
        }  
    } 
    return false;
  }
  
  private FinderPattern parseFoundFinderPattern(BitArray paramBitArray, int paramInt, boolean paramBoolean, List<ExpandedPair> paramList) {
    int i;
    int j;
    int k;
    if (paramBoolean) {
      for (i = this.startEnd[0] - 1; i >= 0 && !paramBitArray.get(i); i--);
      i++;
      arrayOfInt = this.startEnd;
      k = arrayOfInt[0] - i;
      j = arrayOfInt[1];
    } else {
      int[] arrayOfInt1 = this.startEnd;
      i = arrayOfInt1[0];
      k = arrayOfInt.getNextUnset(arrayOfInt1[1] + 1);
      int m = this.startEnd[1];
      j = k;
      k -= m;
    } 
    int[] arrayOfInt = getDecodeFinderCounters();
    System.arraycopy(arrayOfInt, 0, arrayOfInt, 1, arrayOfInt.length - 1);
    arrayOfInt[0] = k;
    try {
      k = parseFinderValue(arrayOfInt, FINDER_PATTERNS);
      if (!mayFollow(paramList, k))
        return null; 
      if (!paramList.isEmpty()) {
        ExpandedPair expandedPair = paramList.get(paramList.size() - 1);
        int n = expandedPair.getFinderPattern().getStartEnd()[0];
        int m = expandedPair.getFinderPattern().getStartEnd()[1];
        float f2 = (m - n) / 15.0F;
        float f1 = m;
        float f3 = f2 * 17.0F * 2.0F;
        f2 = i;
        if (f2 < 0.9F * f3 + f1 || f2 > f1 + f3 * 1.1F)
          return null; 
      } 
      return new FinderPattern(k, new int[] { i, j }, i, j, paramInt);
    } catch (NotFoundException notFoundException) {
      return null;
    } 
  }
  
  private static void removePartialRows(Collection<ExpandedPair> paramCollection, Collection<ExpandedRow> paramCollection1) {
    Iterator<ExpandedRow> iterator = paramCollection1.iterator();
    label14: while (iterator.hasNext()) {
      ExpandedRow expandedRow = iterator.next();
      if (expandedRow.getPairs().size() != paramCollection.size()) {
        Iterator<ExpandedPair> iterator1 = expandedRow.getPairs().iterator();
        while (iterator1.hasNext()) {
          if (!paramCollection.contains(iterator1.next()))
            continue label14; 
        } 
        iterator.remove();
      } 
    } 
  }
  
  private static void reverseCounters(int[] paramArrayOfint) {
    int i = paramArrayOfint.length;
    for (byte b = 0; b < i / 2; b++) {
      int j = paramArrayOfint[b];
      int k = i - b - 1;
      paramArrayOfint[b] = paramArrayOfint[k];
      paramArrayOfint[k] = j;
    } 
  }
  
  private void storeRow(int paramInt) {
    boolean bool2;
    boolean bool3 = false;
    byte b = 0;
    boolean bool1 = false;
    while (true) {
      bool2 = bool3;
      if (b < this.rows.size()) {
        ExpandedRow expandedRow = this.rows.get(b);
        if (expandedRow.getRowNumber() > paramInt) {
          bool2 = expandedRow.isEquivalent(this.pairs);
          break;
        } 
        bool1 = expandedRow.isEquivalent(this.pairs);
        b++;
        continue;
      } 
      break;
    } 
    if (!bool2 && !bool1) {
      if (isPartialRow(this.pairs, this.rows))
        return; 
      this.rows.add(b, new ExpandedRow(this.pairs, paramInt));
      removePartialRows(this.pairs, this.rows);
    } 
  }
  
  DataCharacter decodeDataCharacter(BitArray paramBitArray, FinderPattern paramFinderPattern, boolean paramBoolean1, boolean paramBoolean2) throws NotFoundException {
    int[] arrayOfInt = getDataCharacterCounters();
    Arrays.fill(arrayOfInt, 0);
    if (paramBoolean2) {
      recordPatternInReverse(paramBitArray, paramFinderPattern.getStartEnd()[0], arrayOfInt);
    } else {
      recordPattern(paramBitArray, paramFinderPattern.getStartEnd()[1], arrayOfInt);
      int i = arrayOfInt.length - 1;
      byte b = 0;
      while (b < i) {
        int j = arrayOfInt[b];
        arrayOfInt[b] = arrayOfInt[i];
        arrayOfInt[i] = j;
        b++;
        i--;
      } 
    } 
    float f1 = MathUtils.sum(arrayOfInt) / 17;
    float f2 = (paramFinderPattern.getStartEnd()[1] - paramFinderPattern.getStartEnd()[0]) / 15.0F;
    if (Math.abs(f1 - f2) / f2 <= 0.3F) {
      int[] arrayOfInt2 = getOddCounts();
      int[] arrayOfInt1 = getEvenCounts();
      float[] arrayOfFloat1 = getOddRoundingErrors();
      float[] arrayOfFloat2 = getEvenRoundingErrors();
      int j;
      for (j = 0; j < arrayOfInt.length; j++) {
        f2 = arrayOfInt[j] * 1.0F / f1;
        int i1 = (int)(0.5F + f2);
        if (i1 < 1) {
          if (f2 >= 0.3F) {
            i = 1;
          } else {
            throw NotFoundException.getNotFoundInstance();
          } 
        } else {
          i = i1;
          if (i1 > 8)
            if (f2 <= 8.7F) {
              i = 8;
            } else {
              throw NotFoundException.getNotFoundInstance();
            }  
        } 
        i1 = j / 2;
        if ((j & 0x1) == 0) {
          arrayOfInt2[i1] = i;
          arrayOfFloat1[i1] = f2 - i;
        } else {
          arrayOfInt1[i1] = i;
          arrayOfFloat2[i1] = f2 - i;
        } 
      } 
      adjustOddEvenCounts(17);
      j = paramFinderPattern.getValue();
      if (paramBoolean1) {
        i = 0;
      } else {
        i = 2;
      } 
      int n = j * 4 + i + (paramBoolean2 ^ true) - 1;
      int k = arrayOfInt2.length - 1;
      int i = 0;
      j = 0;
      while (k >= 0) {
        int i1 = i;
        if (isNotA1left(paramFinderPattern, paramBoolean1, paramBoolean2)) {
          i1 = WEIGHTS[n][k * 2];
          i1 = i + arrayOfInt2[k] * i1;
        } 
        j += arrayOfInt2[k];
        k--;
        i = i1;
      } 
      int m = arrayOfInt1.length - 1;
      for (k = 0; m >= 0; k = i1) {
        int i1 = k;
        if (isNotA1left(paramFinderPattern, paramBoolean1, paramBoolean2)) {
          i1 = WEIGHTS[n][m * 2 + 1];
          i1 = k + arrayOfInt1[m] * i1;
        } 
        m--;
      } 
      if ((j & 0x1) == 0 && j <= 13 && j >= 4) {
        j = (13 - j) / 2;
        int i1 = SYMBOL_WIDEST[j];
        m = RSSUtils.getRSSvalue(arrayOfInt2, i1, true);
        i1 = RSSUtils.getRSSvalue(arrayOfInt1, 9 - i1, false);
        return new DataCharacter(m * EVEN_TOTAL_SUBSET[j] + i1 + GSUM[j], i + k);
      } 
      throw NotFoundException.getNotFoundInstance();
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  public Result decodeRow(int paramInt, BitArray paramBitArray, Map<DecodeHintType, ?> paramMap) throws NotFoundException, FormatException {
    this.startFromEven = false;
    try {
      return constructResult(decodeRow2pairs(paramInt, paramBitArray));
    } catch (NotFoundException notFoundException) {
      this.startFromEven = true;
      return constructResult(decodeRow2pairs(paramInt, paramBitArray));
    } 
  }
  
  List<ExpandedPair> decodeRow2pairs(int paramInt, BitArray paramBitArray) throws NotFoundException {
    this.pairs.clear();
    boolean bool = false;
    while (!bool) {
      try {
        List<ExpandedPair> list = this.pairs;
        list.add(retrieveNextPair(paramBitArray, list, paramInt));
      } catch (NotFoundException notFoundException) {
        if (!this.pairs.isEmpty()) {
          bool = true;
          continue;
        } 
        throw notFoundException;
      } 
    } 
    if (checkChecksum() && isValidSequence(this.pairs, true))
      return this.pairs; 
    boolean bool1 = this.rows.isEmpty();
    storeRow(paramInt);
    if (!bool1) {
      List<ExpandedPair> list = checkRows(false);
      if (list != null)
        return list; 
      list = checkRows(true);
      if (list != null)
        return list; 
    } 
    throw NotFoundException.getNotFoundInstance();
  }
  
  List<ExpandedRow> getRows() {
    return this.rows;
  }
  
  public void reset() {
    this.pairs.clear();
    this.rows.clear();
  }
  
  ExpandedPair retrieveNextPair(BitArray paramBitArray, List<ExpandedPair> paramList, int paramInt) throws NotFoundException {
    // Byte code:
    //   0: aload_2
    //   1: invokeinterface size : ()I
    //   6: iconst_2
    //   7: irem
    //   8: ifne -> 17
    //   11: iconst_1
    //   12: istore #7
    //   14: goto -> 20
    //   17: iconst_0
    //   18: istore #7
    //   20: iload #7
    //   22: istore #8
    //   24: aload_0
    //   25: getfield startFromEven : Z
    //   28: ifeq -> 37
    //   31: iload #7
    //   33: iconst_1
    //   34: ixor
    //   35: istore #8
    //   37: aconst_null
    //   38: astore #11
    //   40: iconst_m1
    //   41: istore #4
    //   43: iconst_1
    //   44: istore #5
    //   46: aconst_null
    //   47: astore #10
    //   49: aload_0
    //   50: aload_1
    //   51: aload_2
    //   52: iload #4
    //   54: invokespecial findNextPair : (Lcom/google/zxing/common/BitArray;Ljava/util/List;I)V
    //   57: aload_0
    //   58: aload_1
    //   59: iload_3
    //   60: iload #8
    //   62: aload_2
    //   63: invokespecial parseFoundFinderPattern : (Lcom/google/zxing/common/BitArray;IZLjava/util/List;)Lcom/google/zxing/oned/rss/FinderPattern;
    //   66: astore #12
    //   68: aload #12
    //   70: ifnonnull -> 96
    //   73: aload_1
    //   74: aload_0
    //   75: getfield startEnd : [I
    //   78: iconst_0
    //   79: iaload
    //   80: invokestatic getNextSecondBar : (Lcom/google/zxing/common/BitArray;I)I
    //   83: istore #4
    //   85: iload #5
    //   87: istore #6
    //   89: aload #10
    //   91: astore #9
    //   93: goto -> 136
    //   96: aload_0
    //   97: aload_1
    //   98: aload #12
    //   100: iload #8
    //   102: iconst_1
    //   103: invokevirtual decodeDataCharacter : (Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Lcom/google/zxing/oned/rss/DataCharacter;
    //   106: astore #9
    //   108: iconst_0
    //   109: istore #6
    //   111: goto -> 136
    //   114: astore #9
    //   116: aload_1
    //   117: aload_0
    //   118: getfield startEnd : [I
    //   121: iconst_0
    //   122: iaload
    //   123: invokestatic getNextSecondBar : (Lcom/google/zxing/common/BitArray;I)I
    //   126: istore #4
    //   128: aload #10
    //   130: astore #9
    //   132: iload #5
    //   134: istore #6
    //   136: iload #6
    //   138: istore #5
    //   140: aload #9
    //   142: astore #10
    //   144: iload #6
    //   146: ifne -> 49
    //   149: aload_2
    //   150: invokeinterface isEmpty : ()Z
    //   155: ifne -> 188
    //   158: aload_2
    //   159: aload_2
    //   160: invokeinterface size : ()I
    //   165: iconst_1
    //   166: isub
    //   167: invokeinterface get : (I)Ljava/lang/Object;
    //   172: checkcast com/google/zxing/oned/rss/expanded/ExpandedPair
    //   175: invokevirtual mustBeLast : ()Z
    //   178: ifne -> 184
    //   181: goto -> 188
    //   184: invokestatic getNotFoundInstance : ()Lcom/google/zxing/NotFoundException;
    //   187: athrow
    //   188: aload_0
    //   189: aload_1
    //   190: aload #12
    //   192: iload #8
    //   194: iconst_0
    //   195: invokevirtual decodeDataCharacter : (Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Lcom/google/zxing/oned/rss/DataCharacter;
    //   198: astore_1
    //   199: new com/google/zxing/oned/rss/expanded/ExpandedPair
    //   202: dup
    //   203: aload #9
    //   205: aload_1
    //   206: aload #12
    //   208: invokespecial <init> : (Lcom/google/zxing/oned/rss/DataCharacter;Lcom/google/zxing/oned/rss/DataCharacter;Lcom/google/zxing/oned/rss/FinderPattern;)V
    //   211: areturn
    //   212: astore_1
    //   213: aload #11
    //   215: astore_1
    //   216: goto -> 199
    // Exception table:
    //   from	to	target	type
    //   96	108	114	com/google/zxing/NotFoundException
    //   188	199	212	com/google/zxing/NotFoundException
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\rss\expanded\RSSExpandedReader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */