package com.google.zxing.aztec.encoder;

import com.google.zxing.common.BitArray;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.reedsolomon.GenericGF;
import com.google.zxing.common.reedsolomon.ReedSolomonEncoder;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;

public final class Encoder {
  public static final int DEFAULT_AZTEC_LAYERS = 0;
  
  public static final int DEFAULT_EC_PERCENT = 33;
  
  private static final int MAX_NB_BITS = 32;
  
  private static final int MAX_NB_BITS_COMPACT = 4;
  
  private static final int[] WORD_SIZE = new int[] { 
      4, 6, 6, 8, 8, 8, 8, 8, 8, 10, 
      10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 
      10, 10, 10, 12, 12, 12, 12, 12, 12, 12, 
      12, 12, 12 };
  
  private static int[] bitsToWords(BitArray paramBitArray, int paramInt1, int paramInt2) {
    int[] arrayOfInt = new int[paramInt2];
    int i = paramBitArray.getSize() / paramInt1;
    for (paramInt2 = 0; paramInt2 < i; paramInt2++) {
      byte b = 0;
      int j = 0;
      while (b < paramInt1) {
        byte b1;
        if (paramBitArray.get(paramInt2 * paramInt1 + b)) {
          b1 = 1 << paramInt1 - b - 1;
        } else {
          b1 = 0;
        } 
        j |= b1;
        b++;
      } 
      arrayOfInt[paramInt2] = j;
    } 
    return arrayOfInt;
  }
  
  private static void drawBullsEye(BitMatrix paramBitMatrix, int paramInt1, int paramInt2) {
    int i = 0;
    while (i < paramInt2) {
      int m = paramInt1 - i;
      int k = m;
      while (true) {
        int n = paramInt1 + i;
        if (k <= n) {
          paramBitMatrix.set(k, m);
          paramBitMatrix.set(k, n);
          paramBitMatrix.set(m, k);
          paramBitMatrix.set(n, k);
          k++;
          continue;
        } 
        i += 2;
      } 
    } 
    int j = paramInt1 - paramInt2;
    paramBitMatrix.set(j, j);
    i = j + 1;
    paramBitMatrix.set(i, j);
    paramBitMatrix.set(j, i);
    paramInt1 += paramInt2;
    paramBitMatrix.set(paramInt1, j);
    paramBitMatrix.set(paramInt1, i);
    paramBitMatrix.set(paramInt1, paramInt1 - 1);
  }
  
  private static void drawModeMessage(BitMatrix paramBitMatrix, boolean paramBoolean, int paramInt, BitArray paramBitArray) {
    int j = paramInt / 2;
    paramInt = 0;
    int i = 0;
    if (paramBoolean) {
      for (paramInt = i; paramInt < 7; paramInt++) {
        i = j - 3 + paramInt;
        if (paramBitArray.get(paramInt))
          paramBitMatrix.set(i, j - 5); 
        if (paramBitArray.get(paramInt + 7))
          paramBitMatrix.set(j + 5, i); 
        if (paramBitArray.get(20 - paramInt))
          paramBitMatrix.set(i, j + 5); 
        if (paramBitArray.get(27 - paramInt))
          paramBitMatrix.set(j - 5, i); 
      } 
    } else {
      while (paramInt < 10) {
        i = j - 5 + paramInt + paramInt / 5;
        if (paramBitArray.get(paramInt))
          paramBitMatrix.set(i, j - 7); 
        if (paramBitArray.get(paramInt + 10))
          paramBitMatrix.set(j + 7, i); 
        if (paramBitArray.get(29 - paramInt))
          paramBitMatrix.set(i, j + 7); 
        if (paramBitArray.get(39 - paramInt))
          paramBitMatrix.set(j - 7, i); 
        paramInt++;
      } 
    } 
  }
  
  public static AztecCode encode(String paramString) {
    return encode(paramString.getBytes(StandardCharsets.ISO_8859_1));
  }
  
  public static AztecCode encode(String paramString, int paramInt1, int paramInt2) {
    return encode(paramString.getBytes(StandardCharsets.ISO_8859_1), paramInt1, paramInt2, (Charset)null);
  }
  
  public static AztecCode encode(String paramString, int paramInt1, int paramInt2, Charset paramCharset) {
    Charset charset;
    if (paramCharset != null) {
      charset = paramCharset;
    } else {
      charset = StandardCharsets.ISO_8859_1;
    } 
    return encode(paramString.getBytes(charset), paramInt1, paramInt2, paramCharset);
  }
  
  public static AztecCode encode(byte[] paramArrayOfbyte) {
    return encode(paramArrayOfbyte, 33, 0, (Charset)null);
  }
  
  public static AztecCode encode(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    return encode(paramArrayOfbyte, paramInt1, paramInt2, (Charset)null);
  }
  
  public static AztecCode encode(byte[] paramArrayOfbyte, int paramInt1, int paramInt2, Charset paramCharset) {
    // Byte code:
    //   0: new com/google/zxing/aztec/encoder/HighLevelEncoder
    //   3: dup
    //   4: aload_0
    //   5: aload_3
    //   6: invokespecial <init> : ([BLjava/nio/charset/Charset;)V
    //   9: invokevirtual encode : ()Lcom/google/zxing/common/BitArray;
    //   12: astore #14
    //   14: aload #14
    //   16: invokevirtual getSize : ()I
    //   19: iload_1
    //   20: imul
    //   21: bipush #100
    //   23: idiv
    //   24: bipush #11
    //   26: iadd
    //   27: istore #12
    //   29: aload #14
    //   31: invokevirtual getSize : ()I
    //   34: istore #9
    //   36: bipush #32
    //   38: istore #4
    //   40: iconst_1
    //   41: istore #8
    //   43: iconst_1
    //   44: istore_1
    //   45: iload_2
    //   46: ifeq -> 225
    //   49: iload_2
    //   50: ifge -> 58
    //   53: iconst_1
    //   54: istore_1
    //   55: goto -> 60
    //   58: iconst_0
    //   59: istore_1
    //   60: iload_2
    //   61: invokestatic abs : (I)I
    //   64: istore #9
    //   66: iload_1
    //   67: ifeq -> 73
    //   70: iconst_4
    //   71: istore #4
    //   73: iload #9
    //   75: iload #4
    //   77: if_icmpgt -> 201
    //   80: iload #9
    //   82: iload_1
    //   83: invokestatic totalBitsInLayer : (IZ)I
    //   86: istore #11
    //   88: getstatic com/google/zxing/aztec/encoder/Encoder.WORD_SIZE : [I
    //   91: iload #9
    //   93: iaload
    //   94: istore #10
    //   96: aload #14
    //   98: iload #10
    //   100: invokestatic stuffBits : (Lcom/google/zxing/common/BitArray;I)Lcom/google/zxing/common/BitArray;
    //   103: astore_3
    //   104: aload_3
    //   105: invokevirtual getSize : ()I
    //   108: iload #12
    //   110: iadd
    //   111: iload #11
    //   113: iload #11
    //   115: iload #10
    //   117: irem
    //   118: isub
    //   119: if_icmpgt -> 191
    //   122: aload_3
    //   123: astore_0
    //   124: iload_1
    //   125: istore #4
    //   127: iload #11
    //   129: istore #7
    //   131: iload #8
    //   133: istore #5
    //   135: iload #9
    //   137: istore_2
    //   138: iload #10
    //   140: istore #6
    //   142: iload_1
    //   143: ifeq -> 396
    //   146: aload_3
    //   147: invokevirtual getSize : ()I
    //   150: iload #10
    //   152: bipush #64
    //   154: imul
    //   155: if_icmpgt -> 181
    //   158: aload_3
    //   159: astore_0
    //   160: iload_1
    //   161: istore #4
    //   163: iload #11
    //   165: istore #7
    //   167: iload #8
    //   169: istore #5
    //   171: iload #9
    //   173: istore_2
    //   174: iload #10
    //   176: istore #6
    //   178: goto -> 396
    //   181: new java/lang/IllegalArgumentException
    //   184: dup
    //   185: ldc 'Data to large for user specified layer'
    //   187: invokespecial <init> : (Ljava/lang/String;)V
    //   190: athrow
    //   191: new java/lang/IllegalArgumentException
    //   194: dup
    //   195: ldc 'Data to large for user specified layer'
    //   197: invokespecial <init> : (Ljava/lang/String;)V
    //   200: athrow
    //   201: new java/lang/IllegalArgumentException
    //   204: dup
    //   205: ldc 'Illegal value %s for layers'
    //   207: iconst_1
    //   208: anewarray java/lang/Object
    //   211: dup
    //   212: iconst_0
    //   213: iload_2
    //   214: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   217: aastore
    //   218: invokestatic format : (Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   221: invokespecial <init> : (Ljava/lang/String;)V
    //   224: athrow
    //   225: aconst_null
    //   226: astore_0
    //   227: iconst_0
    //   228: istore #4
    //   230: iconst_0
    //   231: istore #6
    //   233: iload #4
    //   235: bipush #32
    //   237: if_icmpgt -> 1037
    //   240: iload #4
    //   242: iconst_3
    //   243: if_icmpgt -> 252
    //   246: iload_1
    //   247: istore #5
    //   249: goto -> 255
    //   252: iconst_0
    //   253: istore #5
    //   255: iload #5
    //   257: ifeq -> 269
    //   260: iload #4
    //   262: iconst_1
    //   263: iadd
    //   264: istore #7
    //   266: goto -> 273
    //   269: iload #4
    //   271: istore #7
    //   273: iload #7
    //   275: iload #5
    //   277: invokestatic totalBitsInLayer : (IZ)I
    //   280: istore #8
    //   282: iload #9
    //   284: iload #12
    //   286: iadd
    //   287: iload #8
    //   289: if_icmple -> 297
    //   292: aload_0
    //   293: astore_3
    //   294: goto -> 1029
    //   297: aload_0
    //   298: ifnull -> 315
    //   301: iload #6
    //   303: istore_2
    //   304: iload #6
    //   306: getstatic com/google/zxing/aztec/encoder/Encoder.WORD_SIZE : [I
    //   309: iload #7
    //   311: iaload
    //   312: if_icmpeq -> 329
    //   315: getstatic com/google/zxing/aztec/encoder/Encoder.WORD_SIZE : [I
    //   318: iload #7
    //   320: iaload
    //   321: istore_2
    //   322: aload #14
    //   324: iload_2
    //   325: invokestatic stuffBits : (Lcom/google/zxing/common/BitArray;I)Lcom/google/zxing/common/BitArray;
    //   328: astore_0
    //   329: iload #5
    //   331: ifeq -> 353
    //   334: aload_0
    //   335: invokevirtual getSize : ()I
    //   338: iload_2
    //   339: bipush #64
    //   341: imul
    //   342: if_icmple -> 353
    //   345: aload_0
    //   346: astore_3
    //   347: iload_2
    //   348: istore #6
    //   350: goto -> 294
    //   353: aload_0
    //   354: astore_3
    //   355: iload_2
    //   356: istore #6
    //   358: aload_0
    //   359: invokevirtual getSize : ()I
    //   362: iload #12
    //   364: iadd
    //   365: iload #8
    //   367: iload #8
    //   369: iload_2
    //   370: irem
    //   371: isub
    //   372: if_icmpgt -> 294
    //   375: iload #5
    //   377: istore #4
    //   379: iload #7
    //   381: istore #5
    //   383: iload #8
    //   385: istore #7
    //   387: iload_2
    //   388: istore #6
    //   390: iload #5
    //   392: istore_2
    //   393: iload_1
    //   394: istore #5
    //   396: aload_0
    //   397: iload #7
    //   399: iload #6
    //   401: invokestatic generateCheckWords : (Lcom/google/zxing/common/BitArray;II)Lcom/google/zxing/common/BitArray;
    //   404: astore_3
    //   405: aload_0
    //   406: invokevirtual getSize : ()I
    //   409: iload #6
    //   411: idiv
    //   412: istore #10
    //   414: iload #4
    //   416: iload_2
    //   417: iload #10
    //   419: invokestatic generateModeMessage : (ZII)Lcom/google/zxing/common/BitArray;
    //   422: astore #15
    //   424: iload #4
    //   426: ifeq -> 435
    //   429: bipush #11
    //   431: istore_1
    //   432: goto -> 438
    //   435: bipush #14
    //   437: istore_1
    //   438: iload_1
    //   439: iload_2
    //   440: iconst_4
    //   441: imul
    //   442: iadd
    //   443: istore #9
    //   445: iload #9
    //   447: newarray int
    //   449: astore #14
    //   451: iload #4
    //   453: ifeq -> 481
    //   456: iconst_0
    //   457: istore_1
    //   458: iload_1
    //   459: iload #9
    //   461: if_icmpge -> 475
    //   464: aload #14
    //   466: iload_1
    //   467: iload_1
    //   468: iastore
    //   469: iinc #1, 1
    //   472: goto -> 458
    //   475: iload #9
    //   477: istore_1
    //   478: goto -> 568
    //   481: iload #9
    //   483: iconst_2
    //   484: idiv
    //   485: istore #8
    //   487: iload #9
    //   489: iconst_1
    //   490: iadd
    //   491: iload #8
    //   493: iconst_1
    //   494: isub
    //   495: bipush #15
    //   497: idiv
    //   498: iconst_2
    //   499: imul
    //   500: iadd
    //   501: istore #7
    //   503: iload #7
    //   505: iconst_2
    //   506: idiv
    //   507: istore #11
    //   509: iconst_0
    //   510: istore #6
    //   512: iload #7
    //   514: istore_1
    //   515: iload #6
    //   517: iload #8
    //   519: if_icmpge -> 568
    //   522: iload #6
    //   524: bipush #15
    //   526: idiv
    //   527: iload #6
    //   529: iadd
    //   530: istore_1
    //   531: aload #14
    //   533: iload #8
    //   535: iload #6
    //   537: isub
    //   538: iconst_1
    //   539: isub
    //   540: iload #11
    //   542: iload_1
    //   543: isub
    //   544: iconst_1
    //   545: isub
    //   546: iastore
    //   547: aload #14
    //   549: iload #8
    //   551: iload #6
    //   553: iadd
    //   554: iload_1
    //   555: iload #11
    //   557: iadd
    //   558: iload #5
    //   560: iadd
    //   561: iastore
    //   562: iinc #6, 1
    //   565: goto -> 512
    //   568: new com/google/zxing/common/BitMatrix
    //   571: dup
    //   572: iload_1
    //   573: invokespecial <init> : (I)V
    //   576: astore_0
    //   577: iconst_0
    //   578: istore #6
    //   580: iconst_0
    //   581: istore #5
    //   583: iload #6
    //   585: iload_2
    //   586: if_icmpge -> 864
    //   589: iload #4
    //   591: ifeq -> 601
    //   594: bipush #9
    //   596: istore #7
    //   598: goto -> 605
    //   601: bipush #12
    //   603: istore #7
    //   605: iload_2
    //   606: iload #6
    //   608: isub
    //   609: iconst_4
    //   610: imul
    //   611: iload #7
    //   613: iadd
    //   614: istore #11
    //   616: iconst_0
    //   617: istore #7
    //   619: iload #7
    //   621: iload #11
    //   623: if_icmpge -> 848
    //   626: iload #7
    //   628: iconst_2
    //   629: imul
    //   630: istore #12
    //   632: iconst_0
    //   633: istore #8
    //   635: iload #8
    //   637: iconst_2
    //   638: if_icmpge -> 842
    //   641: aload_3
    //   642: iload #5
    //   644: iload #12
    //   646: iadd
    //   647: iload #8
    //   649: iadd
    //   650: invokevirtual get : (I)Z
    //   653: ifeq -> 682
    //   656: iload #6
    //   658: iconst_2
    //   659: imul
    //   660: istore #13
    //   662: aload_0
    //   663: aload #14
    //   665: iload #13
    //   667: iload #8
    //   669: iadd
    //   670: iaload
    //   671: aload #14
    //   673: iload #13
    //   675: iload #7
    //   677: iadd
    //   678: iaload
    //   679: invokevirtual set : (II)V
    //   682: aload_3
    //   683: iload #11
    //   685: iconst_2
    //   686: imul
    //   687: iload #5
    //   689: iadd
    //   690: iload #12
    //   692: iadd
    //   693: iload #8
    //   695: iadd
    //   696: invokevirtual get : (I)Z
    //   699: ifeq -> 733
    //   702: iload #6
    //   704: iconst_2
    //   705: imul
    //   706: istore #13
    //   708: aload_0
    //   709: aload #14
    //   711: iload #13
    //   713: iload #7
    //   715: iadd
    //   716: iaload
    //   717: aload #14
    //   719: iload #9
    //   721: iconst_1
    //   722: isub
    //   723: iload #13
    //   725: isub
    //   726: iload #8
    //   728: isub
    //   729: iaload
    //   730: invokevirtual set : (II)V
    //   733: aload_3
    //   734: iload #11
    //   736: iconst_4
    //   737: imul
    //   738: iload #5
    //   740: iadd
    //   741: iload #12
    //   743: iadd
    //   744: iload #8
    //   746: iadd
    //   747: invokevirtual get : (I)Z
    //   750: ifeq -> 784
    //   753: iload #9
    //   755: iconst_1
    //   756: isub
    //   757: iload #6
    //   759: iconst_2
    //   760: imul
    //   761: isub
    //   762: istore #13
    //   764: aload_0
    //   765: aload #14
    //   767: iload #13
    //   769: iload #8
    //   771: isub
    //   772: iaload
    //   773: aload #14
    //   775: iload #13
    //   777: iload #7
    //   779: isub
    //   780: iaload
    //   781: invokevirtual set : (II)V
    //   784: aload_3
    //   785: iload #11
    //   787: bipush #6
    //   789: imul
    //   790: iload #5
    //   792: iadd
    //   793: iload #12
    //   795: iadd
    //   796: iload #8
    //   798: iadd
    //   799: invokevirtual get : (I)Z
    //   802: ifeq -> 836
    //   805: iload #6
    //   807: iconst_2
    //   808: imul
    //   809: istore #13
    //   811: aload_0
    //   812: aload #14
    //   814: iload #9
    //   816: iconst_1
    //   817: isub
    //   818: iload #13
    //   820: isub
    //   821: iload #7
    //   823: isub
    //   824: iaload
    //   825: aload #14
    //   827: iload #13
    //   829: iload #8
    //   831: iadd
    //   832: iaload
    //   833: invokevirtual set : (II)V
    //   836: iinc #8, 1
    //   839: goto -> 635
    //   842: iinc #7, 1
    //   845: goto -> 619
    //   848: iload #5
    //   850: iload #11
    //   852: bipush #8
    //   854: imul
    //   855: iadd
    //   856: istore #5
    //   858: iinc #6, 1
    //   861: goto -> 583
    //   864: aload_0
    //   865: iload #4
    //   867: iload_1
    //   868: aload #15
    //   870: invokestatic drawModeMessage : (Lcom/google/zxing/common/BitMatrix;ZILcom/google/zxing/common/BitArray;)V
    //   873: iload #4
    //   875: ifeq -> 889
    //   878: aload_0
    //   879: iload_1
    //   880: iconst_2
    //   881: idiv
    //   882: iconst_5
    //   883: invokestatic drawBullsEye : (Lcom/google/zxing/common/BitMatrix;II)V
    //   886: goto -> 992
    //   889: iload_1
    //   890: iconst_2
    //   891: idiv
    //   892: istore #8
    //   894: aload_0
    //   895: iload #8
    //   897: bipush #7
    //   899: invokestatic drawBullsEye : (Lcom/google/zxing/common/BitMatrix;II)V
    //   902: iconst_0
    //   903: istore #5
    //   905: iconst_0
    //   906: istore #6
    //   908: iload #6
    //   910: iload #9
    //   912: iconst_2
    //   913: idiv
    //   914: iconst_1
    //   915: isub
    //   916: if_icmpge -> 992
    //   919: iload #8
    //   921: iconst_1
    //   922: iand
    //   923: istore #7
    //   925: iload #7
    //   927: iload_1
    //   928: if_icmpge -> 983
    //   931: iload #8
    //   933: iload #5
    //   935: isub
    //   936: istore #11
    //   938: aload_0
    //   939: iload #11
    //   941: iload #7
    //   943: invokevirtual set : (II)V
    //   946: iload #8
    //   948: iload #5
    //   950: iadd
    //   951: istore #12
    //   953: aload_0
    //   954: iload #12
    //   956: iload #7
    //   958: invokevirtual set : (II)V
    //   961: aload_0
    //   962: iload #7
    //   964: iload #11
    //   966: invokevirtual set : (II)V
    //   969: aload_0
    //   970: iload #7
    //   972: iload #12
    //   974: invokevirtual set : (II)V
    //   977: iinc #7, 2
    //   980: goto -> 925
    //   983: iinc #6, 15
    //   986: iinc #5, 16
    //   989: goto -> 908
    //   992: new com/google/zxing/aztec/encoder/AztecCode
    //   995: dup
    //   996: invokespecial <init> : ()V
    //   999: astore_3
    //   1000: aload_3
    //   1001: iload #4
    //   1003: invokevirtual setCompact : (Z)V
    //   1006: aload_3
    //   1007: iload_1
    //   1008: invokevirtual setSize : (I)V
    //   1011: aload_3
    //   1012: iload_2
    //   1013: invokevirtual setLayers : (I)V
    //   1016: aload_3
    //   1017: iload #10
    //   1019: invokevirtual setCodeWords : (I)V
    //   1022: aload_3
    //   1023: aload_0
    //   1024: invokevirtual setMatrix : (Lcom/google/zxing/common/BitMatrix;)V
    //   1027: aload_3
    //   1028: areturn
    //   1029: iinc #4, 1
    //   1032: aload_3
    //   1033: astore_0
    //   1034: goto -> 233
    //   1037: new java/lang/IllegalArgumentException
    //   1040: dup
    //   1041: ldc 'Data too large for an Aztec code'
    //   1043: invokespecial <init> : (Ljava/lang/String;)V
    //   1046: athrow
  }
  
  private static BitArray generateCheckWords(BitArray paramBitArray, int paramInt1, int paramInt2) {
    int i = paramBitArray.getSize() / paramInt2;
    ReedSolomonEncoder reedSolomonEncoder = new ReedSolomonEncoder(getGF(paramInt2));
    int j = paramInt1 / paramInt2;
    int[] arrayOfInt = bitsToWords(paramBitArray, paramInt2, j);
    reedSolomonEncoder.encode(arrayOfInt, j - i);
    BitArray bitArray = new BitArray();
    i = 0;
    bitArray.appendBits(0, paramInt1 % paramInt2);
    j = arrayOfInt.length;
    for (paramInt1 = i; paramInt1 < j; paramInt1++)
      bitArray.appendBits(arrayOfInt[paramInt1], paramInt2); 
    return bitArray;
  }
  
  static BitArray generateModeMessage(boolean paramBoolean, int paramInt1, int paramInt2) {
    BitArray bitArray = new BitArray();
    if (paramBoolean) {
      bitArray.appendBits(paramInt1 - 1, 2);
      bitArray.appendBits(paramInt2 - 1, 6);
      bitArray = generateCheckWords(bitArray, 28, 4);
    } else {
      bitArray.appendBits(paramInt1 - 1, 5);
      bitArray.appendBits(paramInt2 - 1, 11);
      bitArray = generateCheckWords(bitArray, 40, 4);
    } 
    return bitArray;
  }
  
  private static GenericGF getGF(int paramInt) {
    if (paramInt != 4) {
      if (paramInt != 6) {
        if (paramInt != 8) {
          if (paramInt != 10) {
            if (paramInt == 12)
              return GenericGF.AZTEC_DATA_12; 
            throw new IllegalArgumentException("Unsupported word size " + paramInt);
          } 
          return GenericGF.AZTEC_DATA_10;
        } 
        return GenericGF.AZTEC_DATA_8;
      } 
      return GenericGF.AZTEC_DATA_6;
    } 
    return GenericGF.AZTEC_PARAM;
  }
  
  static BitArray stuffBits(BitArray paramBitArray, int paramInt) {
    // Byte code:
    //   0: new com/google/zxing/common/BitArray
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #9
    //   9: aload_0
    //   10: invokevirtual getSize : ()I
    //   13: istore #7
    //   15: iconst_1
    //   16: iload_1
    //   17: ishl
    //   18: iconst_2
    //   19: isub
    //   20: istore #6
    //   22: iconst_0
    //   23: istore_2
    //   24: iload_2
    //   25: iload #7
    //   27: if_icmpge -> 145
    //   30: iconst_0
    //   31: istore #5
    //   33: iconst_0
    //   34: istore_3
    //   35: iload #5
    //   37: iload_1
    //   38: if_icmpge -> 87
    //   41: iload_2
    //   42: iload #5
    //   44: iadd
    //   45: istore #8
    //   47: iload #8
    //   49: iload #7
    //   51: if_icmpge -> 66
    //   54: iload_3
    //   55: istore #4
    //   57: aload_0
    //   58: iload #8
    //   60: invokevirtual get : (I)Z
    //   63: ifeq -> 78
    //   66: iload_3
    //   67: iconst_1
    //   68: iload_1
    //   69: iconst_1
    //   70: isub
    //   71: iload #5
    //   73: isub
    //   74: ishl
    //   75: ior
    //   76: istore #4
    //   78: iinc #5, 1
    //   81: iload #4
    //   83: istore_3
    //   84: goto -> 35
    //   87: iload_3
    //   88: iload #6
    //   90: iand
    //   91: istore #4
    //   93: iload #4
    //   95: iload #6
    //   97: if_icmpne -> 114
    //   100: aload #9
    //   102: iload #4
    //   104: iload_1
    //   105: invokevirtual appendBits : (II)V
    //   108: iinc #2, -1
    //   111: goto -> 138
    //   114: iload #4
    //   116: ifne -> 131
    //   119: aload #9
    //   121: iload_3
    //   122: iconst_1
    //   123: ior
    //   124: iload_1
    //   125: invokevirtual appendBits : (II)V
    //   128: goto -> 108
    //   131: aload #9
    //   133: iload_3
    //   134: iload_1
    //   135: invokevirtual appendBits : (II)V
    //   138: iload_2
    //   139: iload_1
    //   140: iadd
    //   141: istore_2
    //   142: goto -> 24
    //   145: aload #9
    //   147: areturn
  }
  
  private static int totalBitsInLayer(int paramInt, boolean paramBoolean) {
    byte b;
    if (paramBoolean) {
      b = 88;
    } else {
      b = 112;
    } 
    return (b + paramInt * 16) * paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\encoder\Encoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */