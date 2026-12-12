package com.google.zxing.pdf417.decoder;

import com.google.zxing.FormatException;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.ECIStringBuilder;
import com.google.zxing.pdf417.PDF417ResultMetadata;
import java.math.BigInteger;

final class DecodedBitStreamParser {
  private static final int AL = 28;
  
  private static final int AS = 27;
  
  private static final int BEGIN_MACRO_PDF417_CONTROL_BLOCK = 928;
  
  private static final int BEGIN_MACRO_PDF417_OPTIONAL_FIELD = 923;
  
  private static final int BYTE_COMPACTION_MODE_LATCH = 901;
  
  private static final int BYTE_COMPACTION_MODE_LATCH_6 = 924;
  
  private static final int ECI_CHARSET = 927;
  
  private static final int ECI_GENERAL_PURPOSE = 926;
  
  private static final int ECI_USER_DEFINED = 925;
  
  private static final BigInteger[] EXP900;
  
  private static final int LL = 27;
  
  private static final int MACRO_PDF417_OPTIONAL_FIELD_ADDRESSEE = 4;
  
  private static final int MACRO_PDF417_OPTIONAL_FIELD_CHECKSUM = 6;
  
  private static final int MACRO_PDF417_OPTIONAL_FIELD_FILE_NAME = 0;
  
  private static final int MACRO_PDF417_OPTIONAL_FIELD_FILE_SIZE = 5;
  
  private static final int MACRO_PDF417_OPTIONAL_FIELD_SEGMENT_COUNT = 1;
  
  private static final int MACRO_PDF417_OPTIONAL_FIELD_SENDER = 3;
  
  private static final int MACRO_PDF417_OPTIONAL_FIELD_TIME_STAMP = 2;
  
  private static final int MACRO_PDF417_TERMINATOR = 922;
  
  private static final int MAX_NUMERIC_CODEWORDS = 15;
  
  private static final char[] MIXED_CHARS;
  
  private static final int ML = 28;
  
  private static final int MODE_SHIFT_TO_BYTE_COMPACTION_MODE = 913;
  
  private static final int NUMBER_OF_SEQUENCE_CODEWORDS = 2;
  
  private static final int NUMERIC_COMPACTION_MODE_LATCH = 902;
  
  private static final int PAL = 29;
  
  private static final int PL = 25;
  
  private static final int PS = 29;
  
  private static final char[] PUNCT_CHARS = ";<>@[\\]_`~!\r\t,:\n-.$/\"|*()?{}'".toCharArray();
  
  private static final int TEXT_COMPACTION_MODE_LATCH = 900;
  
  static {
    MIXED_CHARS = "0123456789&\r\t,:#-.$/+%*=^".toCharArray();
    BigInteger[] arrayOfBigInteger = new BigInteger[16];
    EXP900 = arrayOfBigInteger;
    arrayOfBigInteger[0] = BigInteger.ONE;
    BigInteger bigInteger = BigInteger.valueOf(900L);
    arrayOfBigInteger[1] = bigInteger;
    byte b = 2;
    while (true) {
      arrayOfBigInteger = EXP900;
      if (b < arrayOfBigInteger.length) {
        arrayOfBigInteger[b] = arrayOfBigInteger[b - 1].multiply(bigInteger);
        b++;
        continue;
      } 
      break;
    } 
  }
  
  private static int byteCompaction(int paramInt1, int[] paramArrayOfint, int paramInt2, ECIStringBuilder paramECIStringBuilder) throws FormatException {
    int j = 0;
    int i = paramInt2;
    for (paramInt2 = j; i < paramArrayOfint[0] && paramInt2 == 0; paramInt2 = k) {
      while (true) {
        j = paramArrayOfint[0];
        if (i < j && paramArrayOfint[i] == 927) {
          paramECIStringBuilder.appendECI(paramArrayOfint[i + 1]);
          i += 2;
          continue;
        } 
        break;
      } 
      if (i >= j || paramArrayOfint[i] >= 900) {
        paramInt2 = 1;
        continue;
      } 
      long l = 0L;
      j = 0;
      int k;
      for (k = i;; k = i) {
        i = k + 1;
        l = l * 900L + paramArrayOfint[k];
        if (++j >= 5 || i >= paramArrayOfint[0] || paramArrayOfint[i] >= 900)
          break; 
      } 
      if (j == 5 && (paramInt1 == 924 || (i < paramArrayOfint[0] && paramArrayOfint[i] < 900))) {
        byte b = 0;
        while (true) {
          k = paramInt2;
          j = i;
          if (b < 6) {
            paramECIStringBuilder.append((byte)(int)(l >> (5 - b) * 8));
            b++;
            continue;
          } 
          break;
        } 
      } else {
        i -= j;
        while (true) {
          k = paramInt2;
          j = i;
          if (i < paramArrayOfint[0]) {
            k = paramInt2;
            j = i;
            if (paramInt2 == 0) {
              j = i + 1;
              k = paramArrayOfint[i];
              if (k < 900) {
                paramECIStringBuilder.append((byte)k);
                i = j;
                continue;
              } 
              if (k == 927) {
                i += 2;
                paramECIStringBuilder.appendECI(paramArrayOfint[j]);
                continue;
              } 
              paramInt2 = 1;
              continue;
            } 
          } 
          break;
        } 
      } 
      i = j;
    } 
    return i;
  }
  
  static DecoderResult decode(int[] paramArrayOfint, String paramString) throws FormatException {
    ECIStringBuilder eCIStringBuilder = new ECIStringBuilder(paramArrayOfint.length * 2);
    int i = textCompaction(paramArrayOfint, 1, eCIStringBuilder);
    PDF417ResultMetadata pDF417ResultMetadata = new PDF417ResultMetadata();
    while (i < paramArrayOfint[0]) {
      int j = i + 1;
      int k = paramArrayOfint[i];
      if (k != 913) {
        switch (k) {
          default:
            switch (k) {
              default:
                i = textCompaction(paramArrayOfint, i, eCIStringBuilder);
                continue;
              case 928:
                i = decodeMacroBlock(paramArrayOfint, j, pDF417ResultMetadata);
                continue;
              case 927:
                i += 2;
                eCIStringBuilder.appendECI(paramArrayOfint[j]);
                continue;
              case 926:
                i += 3;
                continue;
              case 925:
                i += 2;
                continue;
              case 922:
              case 923:
                throw FormatException.getFormatInstance();
              case 924:
                break;
            } 
          case 902:
            i = numericCompaction(paramArrayOfint, j, eCIStringBuilder);
            continue;
          case 901:
            i = byteCompaction(k, paramArrayOfint, j, eCIStringBuilder);
            continue;
          case 900:
            break;
        } 
        i = textCompaction(paramArrayOfint, j, eCIStringBuilder);
        continue;
      } 
      i += 2;
      eCIStringBuilder.append((char)paramArrayOfint[j]);
    } 
    if (!eCIStringBuilder.isEmpty() || pDF417ResultMetadata.getFileId() != null) {
      DecoderResult decoderResult = new DecoderResult(null, eCIStringBuilder.toString(), null, paramString);
      decoderResult.setOther(pDF417ResultMetadata);
      return decoderResult;
    } 
    throw FormatException.getFormatInstance();
  }
  
  private static String decodeBase900toBase10(int[] paramArrayOfint, int paramInt) throws FormatException {
    BigInteger bigInteger = BigInteger.ZERO;
    for (byte b = 0; b < paramInt; b++)
      bigInteger = bigInteger.add(EXP900[paramInt - b - 1].multiply(BigInteger.valueOf(paramArrayOfint[b]))); 
    String str = bigInteger.toString();
    if (str.charAt(0) == '1')
      return str.substring(1); 
    throw FormatException.getFormatInstance();
  }
  
  static int decodeMacroBlock(int[] paramArrayOfint, int paramInt, PDF417ResultMetadata paramPDF417ResultMetadata) throws FormatException {
    // Byte code:
    //   0: iload_1
    //   1: iconst_2
    //   2: iadd
    //   3: aload_0
    //   4: iconst_0
    //   5: iaload
    //   6: if_icmpgt -> 572
    //   9: iconst_2
    //   10: newarray int
    //   12: astore #6
    //   14: iconst_0
    //   15: istore_3
    //   16: iload_3
    //   17: iconst_2
    //   18: if_icmpge -> 37
    //   21: aload #6
    //   23: iload_3
    //   24: aload_0
    //   25: iload_1
    //   26: iaload
    //   27: iastore
    //   28: iinc #3, 1
    //   31: iinc #1, 1
    //   34: goto -> 16
    //   37: aload #6
    //   39: iconst_2
    //   40: invokestatic decodeBase900toBase10 : ([II)Ljava/lang/String;
    //   43: astore #6
    //   45: aload #6
    //   47: invokevirtual isEmpty : ()Z
    //   50: ifeq -> 61
    //   53: aload_2
    //   54: iconst_0
    //   55: invokevirtual setSegmentIndex : (I)V
    //   58: goto -> 70
    //   61: aload_2
    //   62: aload #6
    //   64: invokestatic parseInt : (Ljava/lang/String;)I
    //   67: invokevirtual setSegmentIndex : (I)V
    //   70: new java/lang/StringBuilder
    //   73: dup
    //   74: invokespecial <init> : ()V
    //   77: astore #6
    //   79: iload_1
    //   80: aload_0
    //   81: iconst_0
    //   82: iaload
    //   83: if_icmpge -> 138
    //   86: iload_1
    //   87: aload_0
    //   88: arraylength
    //   89: if_icmpge -> 138
    //   92: aload_0
    //   93: iload_1
    //   94: iaload
    //   95: istore_3
    //   96: iload_3
    //   97: sipush #922
    //   100: if_icmpeq -> 138
    //   103: iload_3
    //   104: sipush #923
    //   107: if_icmpeq -> 138
    //   110: aload #6
    //   112: ldc '%03d'
    //   114: iconst_1
    //   115: anewarray java/lang/Object
    //   118: dup
    //   119: iconst_0
    //   120: iload_3
    //   121: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   124: aastore
    //   125: invokestatic format : (Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   128: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   131: pop
    //   132: iinc #1, 1
    //   135: goto -> 79
    //   138: aload #6
    //   140: invokevirtual length : ()I
    //   143: ifeq -> 563
    //   146: aload_2
    //   147: aload #6
    //   149: invokevirtual toString : ()Ljava/lang/String;
    //   152: invokevirtual setFileId : (Ljava/lang/String;)V
    //   155: aload_0
    //   156: iload_1
    //   157: iaload
    //   158: sipush #923
    //   161: if_icmpne -> 171
    //   164: iload_1
    //   165: iconst_1
    //   166: iadd
    //   167: istore_3
    //   168: goto -> 173
    //   171: iconst_m1
    //   172: istore_3
    //   173: iload_1
    //   174: aload_0
    //   175: iconst_0
    //   176: iaload
    //   177: if_icmpge -> 516
    //   180: aload_0
    //   181: iload_1
    //   182: iaload
    //   183: istore #4
    //   185: iload #4
    //   187: sipush #922
    //   190: if_icmpeq -> 505
    //   193: iload #4
    //   195: sipush #923
    //   198: if_icmpne -> 501
    //   201: aload_0
    //   202: iload_1
    //   203: iconst_1
    //   204: iadd
    //   205: iaload
    //   206: tableswitch default -> 248, 0 -> 470, 1 -> 431, 2 -> 392, 3 -> 361, 4 -> 330, 5 -> 291, 6 -> 252
    //   248: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   251: athrow
    //   252: new com/google/zxing/common/ECIStringBuilder
    //   255: dup
    //   256: invokespecial <init> : ()V
    //   259: astore #6
    //   261: aload_0
    //   262: iload_1
    //   263: iconst_2
    //   264: iadd
    //   265: aload #6
    //   267: invokestatic numericCompaction : ([IILcom/google/zxing/common/ECIStringBuilder;)I
    //   270: istore_1
    //   271: aload_2
    //   272: aload #6
    //   274: invokevirtual toString : ()Ljava/lang/String;
    //   277: invokestatic parseInt : (Ljava/lang/String;)I
    //   280: invokevirtual setChecksum : (I)V
    //   283: goto -> 173
    //   286: astore_0
    //   287: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   290: athrow
    //   291: new com/google/zxing/common/ECIStringBuilder
    //   294: dup
    //   295: invokespecial <init> : ()V
    //   298: astore #6
    //   300: aload_0
    //   301: iload_1
    //   302: iconst_2
    //   303: iadd
    //   304: aload #6
    //   306: invokestatic numericCompaction : ([IILcom/google/zxing/common/ECIStringBuilder;)I
    //   309: istore_1
    //   310: aload_2
    //   311: aload #6
    //   313: invokevirtual toString : ()Ljava/lang/String;
    //   316: invokestatic parseLong : (Ljava/lang/String;)J
    //   319: invokevirtual setFileSize : (J)V
    //   322: goto -> 173
    //   325: astore_0
    //   326: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   329: athrow
    //   330: new com/google/zxing/common/ECIStringBuilder
    //   333: dup
    //   334: invokespecial <init> : ()V
    //   337: astore #6
    //   339: aload_0
    //   340: iload_1
    //   341: iconst_2
    //   342: iadd
    //   343: aload #6
    //   345: invokestatic textCompaction : ([IILcom/google/zxing/common/ECIStringBuilder;)I
    //   348: istore_1
    //   349: aload_2
    //   350: aload #6
    //   352: invokevirtual toString : ()Ljava/lang/String;
    //   355: invokevirtual setAddressee : (Ljava/lang/String;)V
    //   358: goto -> 173
    //   361: new com/google/zxing/common/ECIStringBuilder
    //   364: dup
    //   365: invokespecial <init> : ()V
    //   368: astore #6
    //   370: aload_0
    //   371: iload_1
    //   372: iconst_2
    //   373: iadd
    //   374: aload #6
    //   376: invokestatic textCompaction : ([IILcom/google/zxing/common/ECIStringBuilder;)I
    //   379: istore_1
    //   380: aload_2
    //   381: aload #6
    //   383: invokevirtual toString : ()Ljava/lang/String;
    //   386: invokevirtual setSender : (Ljava/lang/String;)V
    //   389: goto -> 173
    //   392: new com/google/zxing/common/ECIStringBuilder
    //   395: dup
    //   396: invokespecial <init> : ()V
    //   399: astore #6
    //   401: aload_0
    //   402: iload_1
    //   403: iconst_2
    //   404: iadd
    //   405: aload #6
    //   407: invokestatic numericCompaction : ([IILcom/google/zxing/common/ECIStringBuilder;)I
    //   410: istore_1
    //   411: aload_2
    //   412: aload #6
    //   414: invokevirtual toString : ()Ljava/lang/String;
    //   417: invokestatic parseLong : (Ljava/lang/String;)J
    //   420: invokevirtual setTimestamp : (J)V
    //   423: goto -> 173
    //   426: astore_0
    //   427: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   430: athrow
    //   431: new com/google/zxing/common/ECIStringBuilder
    //   434: dup
    //   435: invokespecial <init> : ()V
    //   438: astore #6
    //   440: aload_0
    //   441: iload_1
    //   442: iconst_2
    //   443: iadd
    //   444: aload #6
    //   446: invokestatic numericCompaction : ([IILcom/google/zxing/common/ECIStringBuilder;)I
    //   449: istore_1
    //   450: aload_2
    //   451: aload #6
    //   453: invokevirtual toString : ()Ljava/lang/String;
    //   456: invokestatic parseInt : (Ljava/lang/String;)I
    //   459: invokevirtual setSegmentCount : (I)V
    //   462: goto -> 173
    //   465: astore_0
    //   466: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   469: athrow
    //   470: new com/google/zxing/common/ECIStringBuilder
    //   473: dup
    //   474: invokespecial <init> : ()V
    //   477: astore #6
    //   479: aload_0
    //   480: iload_1
    //   481: iconst_2
    //   482: iadd
    //   483: aload #6
    //   485: invokestatic textCompaction : ([IILcom/google/zxing/common/ECIStringBuilder;)I
    //   488: istore_1
    //   489: aload_2
    //   490: aload #6
    //   492: invokevirtual toString : ()Ljava/lang/String;
    //   495: invokevirtual setFileName : (Ljava/lang/String;)V
    //   498: goto -> 173
    //   501: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   504: athrow
    //   505: iinc #1, 1
    //   508: aload_2
    //   509: iconst_1
    //   510: invokevirtual setLastSegment : (Z)V
    //   513: goto -> 173
    //   516: iload_3
    //   517: iconst_m1
    //   518: if_icmpeq -> 561
    //   521: iload_1
    //   522: iload_3
    //   523: isub
    //   524: istore #5
    //   526: iload #5
    //   528: istore #4
    //   530: aload_2
    //   531: invokevirtual isLastSegment : ()Z
    //   534: ifeq -> 543
    //   537: iload #5
    //   539: iconst_1
    //   540: isub
    //   541: istore #4
    //   543: iload #4
    //   545: ifle -> 561
    //   548: aload_2
    //   549: aload_0
    //   550: iload_3
    //   551: iload #4
    //   553: iload_3
    //   554: iadd
    //   555: invokestatic copyOfRange : ([III)[I
    //   558: invokevirtual setOptionalData : ([I)V
    //   561: iload_1
    //   562: ireturn
    //   563: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   566: athrow
    //   567: astore_0
    //   568: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   571: athrow
    //   572: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   575: athrow
    // Exception table:
    //   from	to	target	type
    //   61	70	567	java/lang/NumberFormatException
    //   271	283	286	java/lang/NumberFormatException
    //   310	322	325	java/lang/NumberFormatException
    //   411	423	426	java/lang/NumberFormatException
    //   450	462	465	java/lang/NumberFormatException
  }
  
  private static Mode decodeTextCompaction(int[] paramArrayOfint1, int[] paramArrayOfint2, int paramInt, ECIStringBuilder paramECIStringBuilder, Mode paramMode) {
    // Byte code:
    //   0: aload #4
    //   2: astore #11
    //   4: aload #11
    //   6: astore #4
    //   8: aload #4
    //   10: astore #9
    //   12: iconst_0
    //   13: istore #6
    //   15: iload #6
    //   17: iload_2
    //   18: if_icmpge -> 773
    //   21: aload_0
    //   22: iload #6
    //   24: iaload
    //   25: istore #7
    //   27: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$1.$SwitchMap$com$google$zxing$pdf417$decoder$DecodedBitStreamParser$Mode : [I
    //   30: aload #4
    //   32: invokevirtual ordinal : ()I
    //   35: iaload
    //   36: istore #8
    //   38: bipush #32
    //   40: istore #5
    //   42: iload #8
    //   44: tableswitch default -> 84, 1 -> 551, 2 -> 431, 3 -> 300, 4 -> 232, 5 -> 169, 6 -> 102
    //   84: aload #9
    //   86: astore #10
    //   88: iconst_0
    //   89: istore #5
    //   91: aload #4
    //   93: astore #9
    //   95: aload #10
    //   97: astore #4
    //   99: goto -> 744
    //   102: iload #7
    //   104: bipush #29
    //   106: if_icmpge -> 120
    //   109: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser.PUNCT_CHARS : [C
    //   112: iload #7
    //   114: caload
    //   115: istore #5
    //   117: goto -> 184
    //   120: iload #7
    //   122: bipush #29
    //   124: if_icmpeq -> 161
    //   127: iload #7
    //   129: sipush #900
    //   132: if_icmpeq -> 161
    //   135: iload #7
    //   137: sipush #913
    //   140: if_icmpeq -> 146
    //   143: goto -> 155
    //   146: aload_3
    //   147: aload_1
    //   148: iload #6
    //   150: iaload
    //   151: i2c
    //   152: invokevirtual append : (C)V
    //   155: iconst_0
    //   156: istore #5
    //   158: goto -> 184
    //   161: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.ALPHA : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   164: astore #4
    //   166: goto -> 84
    //   169: iload #7
    //   171: bipush #26
    //   173: if_icmpge -> 191
    //   176: iload #7
    //   178: bipush #65
    //   180: iadd
    //   181: i2c
    //   182: istore #5
    //   184: aload #9
    //   186: astore #4
    //   188: goto -> 744
    //   191: iload #7
    //   193: bipush #26
    //   195: if_icmpeq -> 209
    //   198: iload #7
    //   200: sipush #900
    //   203: if_icmpeq -> 224
    //   206: iconst_0
    //   207: istore #5
    //   209: aload #9
    //   211: astore #10
    //   213: aload #11
    //   215: astore #12
    //   217: aload #9
    //   219: astore #13
    //   221: goto -> 732
    //   224: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.ALPHA : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   227: astore #4
    //   229: goto -> 706
    //   232: iload #7
    //   234: bipush #29
    //   236: if_icmpge -> 250
    //   239: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser.PUNCT_CHARS : [C
    //   242: iload #7
    //   244: caload
    //   245: istore #5
    //   247: goto -> 566
    //   250: iload #7
    //   252: bipush #29
    //   254: if_icmpeq -> 288
    //   257: iload #7
    //   259: sipush #900
    //   262: if_icmpeq -> 288
    //   265: iload #7
    //   267: sipush #913
    //   270: if_icmpeq -> 276
    //   273: goto -> 84
    //   276: aload_3
    //   277: aload_1
    //   278: iload #6
    //   280: iaload
    //   281: i2c
    //   282: invokevirtual append : (C)V
    //   285: goto -> 84
    //   288: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.ALPHA : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   291: astore #11
    //   293: aload #11
    //   295: astore #4
    //   297: goto -> 84
    //   300: iload #7
    //   302: bipush #25
    //   304: if_icmpge -> 318
    //   307: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser.MIXED_CHARS : [C
    //   310: iload #7
    //   312: caload
    //   313: istore #5
    //   315: goto -> 566
    //   318: iload #7
    //   320: sipush #900
    //   323: if_icmpeq -> 423
    //   326: iload #7
    //   328: sipush #913
    //   331: if_icmpeq -> 411
    //   334: aload #11
    //   336: astore #12
    //   338: aload #4
    //   340: astore #10
    //   342: aload #9
    //   344: astore #13
    //   346: iload #7
    //   348: tableswitch default -> 384, 25 -> 403, 26 -> 732, 27 -> 395, 28 -> 423, 29 -> 387
    //   384: goto -> 706
    //   387: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.PUNCT_SHIFT : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   390: astore #9
    //   392: goto -> 648
    //   395: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.LOWER : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   398: astore #4
    //   400: goto -> 679
    //   403: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.PUNCT : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   406: astore #4
    //   408: goto -> 679
    //   411: aload_3
    //   412: aload_1
    //   413: iload #6
    //   415: iaload
    //   416: i2c
    //   417: invokevirtual append : (C)V
    //   420: goto -> 706
    //   423: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.ALPHA : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   426: astore #4
    //   428: goto -> 679
    //   431: iload #7
    //   433: bipush #26
    //   435: if_icmpge -> 444
    //   438: iinc #7, 97
    //   441: goto -> 561
    //   444: iload #7
    //   446: sipush #900
    //   449: if_icmpeq -> 543
    //   452: iload #7
    //   454: sipush #913
    //   457: if_icmpeq -> 531
    //   460: aload #11
    //   462: astore #12
    //   464: aload #4
    //   466: astore #10
    //   468: aload #9
    //   470: astore #13
    //   472: iload #7
    //   474: tableswitch default -> 504, 26 -> 732, 27 -> 523, 28 -> 515, 29 -> 507
    //   504: goto -> 706
    //   507: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.PUNCT_SHIFT : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   510: astore #9
    //   512: goto -> 648
    //   515: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.MIXED : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   518: astore #4
    //   520: goto -> 679
    //   523: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.ALPHA_SHIFT : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   526: astore #9
    //   528: goto -> 648
    //   531: aload_3
    //   532: aload_1
    //   533: iload #6
    //   535: iaload
    //   536: i2c
    //   537: invokevirtual append : (C)V
    //   540: goto -> 706
    //   543: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.ALPHA : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   546: astore #4
    //   548: goto -> 679
    //   551: iload #7
    //   553: bipush #26
    //   555: if_icmpge -> 581
    //   558: iinc #7, 65
    //   561: iload #7
    //   563: i2c
    //   564: istore #5
    //   566: aload #4
    //   568: astore #10
    //   570: aload #9
    //   572: astore #4
    //   574: aload #10
    //   576: astore #9
    //   578: goto -> 744
    //   581: iload #7
    //   583: sipush #900
    //   586: if_icmpeq -> 724
    //   589: iload #7
    //   591: sipush #913
    //   594: if_icmpeq -> 697
    //   597: aload #11
    //   599: astore #12
    //   601: aload #4
    //   603: astore #10
    //   605: aload #9
    //   607: astore #13
    //   609: iload #7
    //   611: tableswitch default -> 640, 26 -> 732, 27 -> 674, 28 -> 666, 29 -> 643
    //   640: goto -> 706
    //   643: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.PUNCT_SHIFT : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   646: astore #9
    //   648: iconst_0
    //   649: istore #5
    //   651: aload #11
    //   653: astore #12
    //   655: aload #9
    //   657: astore #10
    //   659: aload #4
    //   661: astore #13
    //   663: goto -> 732
    //   666: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.MIXED : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   669: astore #4
    //   671: goto -> 679
    //   674: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.LOWER : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   677: astore #4
    //   679: iconst_0
    //   680: istore #5
    //   682: aload #4
    //   684: astore #10
    //   686: aload #4
    //   688: astore #12
    //   690: aload #9
    //   692: astore #13
    //   694: goto -> 732
    //   697: aload_3
    //   698: aload_1
    //   699: iload #6
    //   701: iaload
    //   702: i2c
    //   703: invokevirtual append : (C)V
    //   706: iconst_0
    //   707: istore #5
    //   709: aload #11
    //   711: astore #12
    //   713: aload #4
    //   715: astore #10
    //   717: aload #9
    //   719: astore #13
    //   721: goto -> 732
    //   724: getstatic com/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode.ALPHA : Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    //   727: astore #4
    //   729: goto -> 679
    //   732: aload #13
    //   734: astore #4
    //   736: aload #10
    //   738: astore #9
    //   740: aload #12
    //   742: astore #11
    //   744: iload #5
    //   746: ifeq -> 755
    //   749: aload_3
    //   750: iload #5
    //   752: invokevirtual append : (C)V
    //   755: iinc #6, 1
    //   758: aload #9
    //   760: astore #10
    //   762: aload #4
    //   764: astore #9
    //   766: aload #10
    //   768: astore #4
    //   770: goto -> 15
    //   773: aload #11
    //   775: areturn
  }
  
  private static int numericCompaction(int[] paramArrayOfint, int paramInt, ECIStringBuilder paramECIStringBuilder) throws FormatException {
    Object object;
    int[] arrayOfInt = new int[15];
    int i = 0;
    int j = 0;
    int k = paramInt;
    paramInt = j;
    while (true) {
      j = paramArrayOfint[0];
      if (object < j && i == 0) {
        int m = object + 1;
        int n = paramArrayOfint[object];
        if (m == j)
          i = 1; 
        if (n < 900) {
          arrayOfInt[paramInt] = n;
          paramInt++;
        } 
        if (n != 900 && n != 901 && n != 927 && n != 928) {
          Object object1;
          int i1;
          switch (n) {
            default:
              j = i;
              i1 = paramInt;
              break;
            case 922:
            case 923:
            case 924:
              j = 1;
              object1 = object;
              i1 = paramInt;
              break;
          } 
        } 
      } 
      break;
      if (SYNTHETIC_LOCAL_VARIABLE_7 > null) {
        paramECIStringBuilder.append(decodeBase900toBase10(arrayOfInt, SYNTHETIC_LOCAL_VARIABLE_7));
        paramInt = 0;
        i = j;
        object = SYNTHETIC_LOCAL_VARIABLE_6;
      } 
    } 
    return object;
  }
  
  private static int textCompaction(int[] paramArrayOfint, int paramInt, ECIStringBuilder paramECIStringBuilder) throws FormatException {
    int i = paramArrayOfint[0];
    int[] arrayOfInt2 = new int[(i - paramInt) * 2];
    int[] arrayOfInt1 = new int[(i - paramInt) * 2];
    Mode mode = Mode.ALPHA;
    boolean bool = false;
    int j = 0;
    i = paramInt;
    paramInt = j;
    while (true) {
      if (i < paramArrayOfint[0] && !bool) {
        j = i + 1;
        int k = paramArrayOfint[i];
        if (k < 900) {
          arrayOfInt2[paramInt] = k / 30;
          arrayOfInt2[paramInt + 1] = k % 30;
          paramInt += 2;
        } else {
          if (k != 913) {
            if (k != 927) {
              if (k != 928)
                switch (k) {
                  default:
                    switch (k) {
                      case 922:
                      case 923:
                      case 924:
                        break;
                    } 
                    continue;
                  case 900:
                    arrayOfInt2[paramInt] = 900;
                    paramInt++;
                    i = j;
                    break;
                  case 901:
                  case 902:
                    break;
                }  
              bool = true;
              continue;
            } 
            mode = decodeTextCompaction(arrayOfInt2, arrayOfInt1, paramInt, paramECIStringBuilder, mode);
            i += 2;
            paramECIStringBuilder.appendECI(paramArrayOfint[j]);
            paramInt = paramArrayOfint[0];
            if (i <= paramInt) {
              arrayOfInt2 = new int[(paramInt - i) * 2];
              arrayOfInt1 = new int[(paramInt - i) * 2];
              paramInt = 0;
              continue;
            } 
            throw FormatException.getFormatInstance();
          } 
          arrayOfInt2[paramInt] = 913;
          i += 2;
          arrayOfInt1[paramInt] = paramArrayOfint[j];
          paramInt++;
          continue;
        } 
      } else {
        break;
      } 
      i = j;
      break;
    } 
    decodeTextCompaction(arrayOfInt2, arrayOfInt1, paramInt, paramECIStringBuilder, mode);
    return i;
  }
  
  private enum Mode {
    ALPHA, ALPHA_SHIFT, LOWER, MIXED, PUNCT, PUNCT_SHIFT;
    
    private static final Mode[] $VALUES;
    
    static {
      Mode mode5 = new Mode("ALPHA", 0);
      ALPHA = mode5;
      Mode mode1 = new Mode("LOWER", 1);
      LOWER = mode1;
      Mode mode4 = new Mode("MIXED", 2);
      MIXED = mode4;
      Mode mode6 = new Mode("PUNCT", 3);
      PUNCT = mode6;
      Mode mode3 = new Mode("ALPHA_SHIFT", 4);
      ALPHA_SHIFT = mode3;
      Mode mode2 = new Mode("PUNCT_SHIFT", 5);
      PUNCT_SHIFT = mode2;
      $VALUES = new Mode[] { mode5, mode1, mode4, mode6, mode3, mode2 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\pdf417\decoder\DecodedBitStreamParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */