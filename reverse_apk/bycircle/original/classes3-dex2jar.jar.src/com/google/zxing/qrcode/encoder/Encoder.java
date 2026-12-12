package com.google.zxing.qrcode.encoder;

import com.google.zxing.EncodeHintType;
import com.google.zxing.WriterException;
import com.google.zxing.common.BitArray;
import com.google.zxing.common.CharacterSetECI;
import com.google.zxing.common.StringUtils;
import com.google.zxing.common.reedsolomon.GenericGF;
import com.google.zxing.common.reedsolomon.ReedSolomonEncoder;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import com.google.zxing.qrcode.decoder.Mode;
import com.google.zxing.qrcode.decoder.Version;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;

public final class Encoder {
  private static final int[] ALPHANUMERIC_TABLE = new int[] { 
      -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 
      -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 
      -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 
      -1, -1, 36, -1, -1, -1, 37, 38, -1, -1, 
      -1, -1, 39, 40, -1, 41, 42, 43, 0, 1, 
      2, 3, 4, 5, 6, 7, 8, 9, 44, -1, 
      -1, -1, -1, -1, -1, 10, 11, 12, 13, 14, 
      15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 
      25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 
      35, -1, -1, -1, -1, -1 };
  
  static final Charset DEFAULT_BYTE_MODE_ENCODING = StandardCharsets.ISO_8859_1;
  
  static void append8BitBytes(String paramString, BitArray paramBitArray, Charset paramCharset) {
    byte[] arrayOfByte = paramString.getBytes(paramCharset);
    int i = arrayOfByte.length;
    for (byte b = 0; b < i; b++)
      paramBitArray.appendBits(arrayOfByte[b], 8); 
  }
  
  static void appendAlphanumericBytes(CharSequence paramCharSequence, BitArray paramBitArray) throws WriterException {
    int j = paramCharSequence.length();
    int i = 0;
    while (i < j) {
      int k = getAlphanumericCode(paramCharSequence.charAt(i));
      if (k != -1) {
        int m = i + 1;
        if (m < j) {
          m = getAlphanumericCode(paramCharSequence.charAt(m));
          if (m != -1) {
            paramBitArray.appendBits(k * 45 + m, 11);
            i += 2;
            continue;
          } 
          throw new WriterException();
        } 
        paramBitArray.appendBits(k, 6);
        i = m;
        continue;
      } 
      throw new WriterException();
    } 
  }
  
  static void appendBytes(String paramString, Mode paramMode, BitArray paramBitArray, Charset paramCharset) throws WriterException {
    int i = null.$SwitchMap$com$google$zxing$qrcode$decoder$Mode[paramMode.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i == 4) {
            appendKanjiBytes(paramString, paramBitArray);
          } else {
            throw new WriterException("Invalid mode: " + paramMode);
          } 
        } else {
          append8BitBytes(paramString, paramBitArray, paramCharset);
        } 
      } else {
        appendAlphanumericBytes(paramString, paramBitArray);
      } 
    } else {
      appendNumericBytes(paramString, paramBitArray);
    } 
  }
  
  private static void appendECI(CharacterSetECI paramCharacterSetECI, BitArray paramBitArray) {
    paramBitArray.appendBits(Mode.ECI.getBits(), 4);
    paramBitArray.appendBits(paramCharacterSetECI.getValue(), 8);
  }
  
  static void appendKanjiBytes(String paramString, BitArray paramBitArray) throws WriterException {
    if (StringUtils.SHIFT_JIS_CHARSET != null) {
      byte[] arrayOfByte = paramString.getBytes(StringUtils.SHIFT_JIS_CHARSET);
      if (arrayOfByte.length % 2 == 0) {
        int i = arrayOfByte.length;
        byte b = 0;
        while (true) {
          int j;
          if (b < i - 1) {
            int k = (arrayOfByte[b] & 0xFF) << 8 | arrayOfByte[b + 1] & 0xFF;
            j = 33088;
            if (k < 33088 || k > 40956)
              if (k >= 57408 && k <= 60351) {
                j = 49472;
              } else {
                j = -1;
                if (j != -1) {
                  paramBitArray.appendBits((j >> 8) * 192 + (j & 0xFF), 13);
                  b += 2;
                  continue;
                } 
              }  
            j = k - j;
          } else {
            break;
          } 
          if (j != -1) {
            paramBitArray.appendBits((j >> 8) * 192 + (j & 0xFF), 13);
            b += 2;
          } 
        } 
        return;
      } 
      throw new WriterException("Kanji byte size not even");
    } 
    throw new WriterException("SJIS Charset not supported on this platform");
  }
  
  static void appendLengthInfo(int paramInt, Version paramVersion, Mode paramMode, BitArray paramBitArray) throws WriterException {
    int j = paramMode.getCharacterCountBits(paramVersion);
    int i = 1 << j;
    if (paramInt < i) {
      paramBitArray.appendBits(paramInt, j);
      return;
    } 
    throw new WriterException(paramInt + " is bigger than " + (i - 1));
  }
  
  static void appendModeInfo(Mode paramMode, BitArray paramBitArray) {
    paramBitArray.appendBits(paramMode.getBits(), 4);
  }
  
  static void appendNumericBytes(CharSequence paramCharSequence, BitArray paramBitArray) {
    int j = paramCharSequence.length();
    int i = 0;
    while (i < j) {
      int m = paramCharSequence.charAt(i) - 48;
      int k = i + 2;
      if (k < j) {
        paramBitArray.appendBits(m * 100 + (paramCharSequence.charAt(i + 1) - 48) * 10 + paramCharSequence.charAt(k) - 48, 10);
        i += 3;
        continue;
      } 
      if (++i < j) {
        paramBitArray.appendBits(m * 10 + paramCharSequence.charAt(i) - 48, 7);
        i = k;
        continue;
      } 
      paramBitArray.appendBits(m, 4);
    } 
  }
  
  private static int calculateBitsNeeded(Mode paramMode, BitArray paramBitArray1, BitArray paramBitArray2, Version paramVersion) {
    return paramBitArray1.getSize() + paramMode.getCharacterCountBits(paramVersion) + paramBitArray2.getSize();
  }
  
  private static int calculateMaskPenalty(ByteMatrix paramByteMatrix) {
    return MaskUtil.applyMaskPenaltyRule1(paramByteMatrix) + MaskUtil.applyMaskPenaltyRule2(paramByteMatrix) + MaskUtil.applyMaskPenaltyRule3(paramByteMatrix) + MaskUtil.applyMaskPenaltyRule4(paramByteMatrix);
  }
  
  private static int chooseMaskPattern(BitArray paramBitArray, ErrorCorrectionLevel paramErrorCorrectionLevel, Version paramVersion, ByteMatrix paramByteMatrix) throws WriterException {
    int i = Integer.MAX_VALUE;
    byte b1 = -1;
    byte b = 0;
    while (b < 8) {
      MatrixUtil.buildMatrix(paramBitArray, paramErrorCorrectionLevel, paramVersion, b, paramByteMatrix);
      int k = calculateMaskPenalty(paramByteMatrix);
      int j = i;
      if (k < i) {
        b1 = b;
        j = k;
      } 
      b++;
      i = j;
    } 
    return b1;
  }
  
  public static Mode chooseMode(String paramString) {
    return chooseMode(paramString, null);
  }
  
  private static Mode chooseMode(String paramString, Charset paramCharset) {
    if (StringUtils.SHIFT_JIS_CHARSET != null && StringUtils.SHIFT_JIS_CHARSET.equals(paramCharset) && isOnlyDoubleByteKanji(paramString))
      return Mode.KANJI; 
    byte b = 0;
    boolean bool2 = false;
    boolean bool1 = false;
    while (b < paramString.length()) {
      char c = paramString.charAt(b);
      if (c >= '0' && c <= '9') {
        bool1 = true;
      } else if (getAlphanumericCode(c) != -1) {
        bool2 = true;
      } else {
        return Mode.BYTE;
      } 
      b++;
    } 
    return bool2 ? Mode.ALPHANUMERIC : (bool1 ? Mode.NUMERIC : Mode.BYTE);
  }
  
  private static Version chooseVersion(int paramInt, ErrorCorrectionLevel paramErrorCorrectionLevel) throws WriterException {
    for (byte b = 1; b <= 40; b++) {
      Version version = Version.getVersionForNumber(b);
      if (willFit(paramInt, version, paramErrorCorrectionLevel))
        return version; 
    } 
    throw new WriterException("Data too big");
  }
  
  public static QRCode encode(String paramString, ErrorCorrectionLevel paramErrorCorrectionLevel) throws WriterException {
    return encode(paramString, paramErrorCorrectionLevel, null);
  }
  
  public static QRCode encode(String paramString, ErrorCorrectionLevel paramErrorCorrectionLevel, Map<EncodeHintType, ?> paramMap) throws WriterException {
    // Byte code:
    //   0: iconst_1
    //   1: istore #4
    //   3: aload_2
    //   4: ifnull -> 43
    //   7: aload_2
    //   8: getstatic com/google/zxing/EncodeHintType.GS1_FORMAT : Lcom/google/zxing/EncodeHintType;
    //   11: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   16: ifeq -> 43
    //   19: aload_2
    //   20: getstatic com/google/zxing/EncodeHintType.GS1_FORMAT : Lcom/google/zxing/EncodeHintType;
    //   23: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   28: invokevirtual toString : ()Ljava/lang/String;
    //   31: invokestatic parseBoolean : (Ljava/lang/String;)Z
    //   34: ifeq -> 43
    //   37: iconst_1
    //   38: istore #5
    //   40: goto -> 46
    //   43: iconst_0
    //   44: istore #5
    //   46: aload_2
    //   47: ifnull -> 85
    //   50: aload_2
    //   51: getstatic com/google/zxing/EncodeHintType.QR_COMPACT : Lcom/google/zxing/EncodeHintType;
    //   54: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   59: ifeq -> 85
    //   62: aload_2
    //   63: getstatic com/google/zxing/EncodeHintType.QR_COMPACT : Lcom/google/zxing/EncodeHintType;
    //   66: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   71: invokevirtual toString : ()Ljava/lang/String;
    //   74: invokestatic parseBoolean : (Ljava/lang/String;)Z
    //   77: ifeq -> 85
    //   80: iconst_1
    //   81: istore_3
    //   82: goto -> 87
    //   85: iconst_0
    //   86: istore_3
    //   87: getstatic com/google/zxing/qrcode/encoder/Encoder.DEFAULT_BYTE_MODE_ENCODING : Ljava/nio/charset/Charset;
    //   90: astore #7
    //   92: aload_2
    //   93: ifnull -> 111
    //   96: aload_2
    //   97: getstatic com/google/zxing/EncodeHintType.CHARACTER_SET : Lcom/google/zxing/EncodeHintType;
    //   100: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   105: ifeq -> 111
    //   108: goto -> 114
    //   111: iconst_0
    //   112: istore #4
    //   114: aload #7
    //   116: astore #6
    //   118: iload #4
    //   120: ifeq -> 140
    //   123: aload_2
    //   124: getstatic com/google/zxing/EncodeHintType.CHARACTER_SET : Lcom/google/zxing/EncodeHintType;
    //   127: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   132: invokevirtual toString : ()Ljava/lang/String;
    //   135: invokestatic forName : (Ljava/lang/String;)Ljava/nio/charset/Charset;
    //   138: astore #6
    //   140: iload_3
    //   141: ifeq -> 209
    //   144: getstatic com/google/zxing/qrcode/decoder/Mode.BYTE : Lcom/google/zxing/qrcode/decoder/Mode;
    //   147: astore #8
    //   149: aload #6
    //   151: astore #7
    //   153: aload #6
    //   155: getstatic com/google/zxing/qrcode/encoder/Encoder.DEFAULT_BYTE_MODE_ENCODING : Ljava/nio/charset/Charset;
    //   158: invokevirtual equals : (Ljava/lang/Object;)Z
    //   161: ifeq -> 167
    //   164: aconst_null
    //   165: astore #7
    //   167: aload_0
    //   168: aconst_null
    //   169: aload #7
    //   171: iload #5
    //   173: aload_1
    //   174: invokestatic encode : (Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/Version;Ljava/nio/charset/Charset;ZLcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    //   177: astore_0
    //   178: new com/google/zxing/common/BitArray
    //   181: dup
    //   182: invokespecial <init> : ()V
    //   185: astore #7
    //   187: aload_0
    //   188: aload #7
    //   190: invokevirtual getBits : (Lcom/google/zxing/common/BitArray;)V
    //   193: aload_0
    //   194: invokevirtual getVersion : ()Lcom/google/zxing/qrcode/decoder/Version;
    //   197: astore_0
    //   198: aload #8
    //   200: astore #6
    //   202: aload #7
    //   204: astore #8
    //   206: goto -> 441
    //   209: aload_0
    //   210: aload #6
    //   212: invokestatic chooseMode : (Ljava/lang/String;Ljava/nio/charset/Charset;)Lcom/google/zxing/qrcode/decoder/Mode;
    //   215: astore #7
    //   217: new com/google/zxing/common/BitArray
    //   220: dup
    //   221: invokespecial <init> : ()V
    //   224: astore #9
    //   226: aload #7
    //   228: getstatic com/google/zxing/qrcode/decoder/Mode.BYTE : Lcom/google/zxing/qrcode/decoder/Mode;
    //   231: if_acmpne -> 258
    //   234: iload #4
    //   236: ifeq -> 258
    //   239: aload #6
    //   241: invokestatic getCharacterSetECI : (Ljava/nio/charset/Charset;)Lcom/google/zxing/common/CharacterSetECI;
    //   244: astore #8
    //   246: aload #8
    //   248: ifnull -> 258
    //   251: aload #8
    //   253: aload #9
    //   255: invokestatic appendECI : (Lcom/google/zxing/common/CharacterSetECI;Lcom/google/zxing/common/BitArray;)V
    //   258: iload #5
    //   260: ifeq -> 271
    //   263: getstatic com/google/zxing/qrcode/decoder/Mode.FNC1_FIRST_POSITION : Lcom/google/zxing/qrcode/decoder/Mode;
    //   266: aload #9
    //   268: invokestatic appendModeInfo : (Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
    //   271: aload #7
    //   273: aload #9
    //   275: invokestatic appendModeInfo : (Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
    //   278: new com/google/zxing/common/BitArray
    //   281: dup
    //   282: invokespecial <init> : ()V
    //   285: astore #10
    //   287: aload_0
    //   288: aload #7
    //   290: aload #10
    //   292: aload #6
    //   294: invokestatic appendBytes : (Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Ljava/nio/charset/Charset;)V
    //   297: aload_2
    //   298: ifnull -> 367
    //   301: aload_2
    //   302: getstatic com/google/zxing/EncodeHintType.QR_VERSION : Lcom/google/zxing/EncodeHintType;
    //   305: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   310: ifeq -> 367
    //   313: aload_2
    //   314: getstatic com/google/zxing/EncodeHintType.QR_VERSION : Lcom/google/zxing/EncodeHintType;
    //   317: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   322: invokevirtual toString : ()Ljava/lang/String;
    //   325: invokestatic parseInt : (Ljava/lang/String;)I
    //   328: invokestatic getVersionForNumber : (I)Lcom/google/zxing/qrcode/decoder/Version;
    //   331: astore #6
    //   333: aload #7
    //   335: aload #9
    //   337: aload #10
    //   339: aload #6
    //   341: invokestatic calculateBitsNeeded : (Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/Version;)I
    //   344: aload #6
    //   346: aload_1
    //   347: invokestatic willFit : (ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
    //   350: ifeq -> 356
    //   353: goto -> 379
    //   356: new com/google/zxing/WriterException
    //   359: dup
    //   360: ldc_w 'Data too big for requested version'
    //   363: invokespecial <init> : (Ljava/lang/String;)V
    //   366: athrow
    //   367: aload_1
    //   368: aload #7
    //   370: aload #9
    //   372: aload #10
    //   374: invokestatic recommendVersion : (Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;)Lcom/google/zxing/qrcode/decoder/Version;
    //   377: astore #6
    //   379: new com/google/zxing/common/BitArray
    //   382: dup
    //   383: invokespecial <init> : ()V
    //   386: astore #8
    //   388: aload #8
    //   390: aload #9
    //   392: invokevirtual appendBitArray : (Lcom/google/zxing/common/BitArray;)V
    //   395: aload #7
    //   397: getstatic com/google/zxing/qrcode/decoder/Mode.BYTE : Lcom/google/zxing/qrcode/decoder/Mode;
    //   400: if_acmpne -> 412
    //   403: aload #10
    //   405: invokevirtual getSizeInBytes : ()I
    //   408: istore_3
    //   409: goto -> 417
    //   412: aload_0
    //   413: invokevirtual length : ()I
    //   416: istore_3
    //   417: iload_3
    //   418: aload #6
    //   420: aload #7
    //   422: aload #8
    //   424: invokestatic appendLengthInfo : (ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
    //   427: aload #8
    //   429: aload #10
    //   431: invokevirtual appendBitArray : (Lcom/google/zxing/common/BitArray;)V
    //   434: aload #6
    //   436: astore_0
    //   437: aload #7
    //   439: astore #6
    //   441: aload_0
    //   442: aload_1
    //   443: invokevirtual getECBlocksForLevel : (Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    //   446: astore #7
    //   448: aload_0
    //   449: invokevirtual getTotalCodewords : ()I
    //   452: aload #7
    //   454: invokevirtual getTotalECCodewords : ()I
    //   457: isub
    //   458: istore_3
    //   459: iload_3
    //   460: aload #8
    //   462: invokestatic terminateBits : (ILcom/google/zxing/common/BitArray;)V
    //   465: aload #8
    //   467: aload_0
    //   468: invokevirtual getTotalCodewords : ()I
    //   471: iload_3
    //   472: aload #7
    //   474: invokevirtual getNumBlocks : ()I
    //   477: invokestatic interleaveWithECBytes : (Lcom/google/zxing/common/BitArray;III)Lcom/google/zxing/common/BitArray;
    //   480: astore #7
    //   482: new com/google/zxing/qrcode/encoder/QRCode
    //   485: dup
    //   486: invokespecial <init> : ()V
    //   489: astore #8
    //   491: aload #8
    //   493: aload_1
    //   494: invokevirtual setECLevel : (Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)V
    //   497: aload #8
    //   499: aload #6
    //   501: invokevirtual setMode : (Lcom/google/zxing/qrcode/decoder/Mode;)V
    //   504: aload #8
    //   506: aload_0
    //   507: invokevirtual setVersion : (Lcom/google/zxing/qrcode/decoder/Version;)V
    //   510: aload_0
    //   511: invokevirtual getDimensionForVersion : ()I
    //   514: istore_3
    //   515: new com/google/zxing/qrcode/encoder/ByteMatrix
    //   518: dup
    //   519: iload_3
    //   520: iload_3
    //   521: invokespecial <init> : (II)V
    //   524: astore #6
    //   526: aload_2
    //   527: ifnull -> 568
    //   530: aload_2
    //   531: getstatic com/google/zxing/EncodeHintType.QR_MASK_PATTERN : Lcom/google/zxing/EncodeHintType;
    //   534: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   539: ifeq -> 568
    //   542: aload_2
    //   543: getstatic com/google/zxing/EncodeHintType.QR_MASK_PATTERN : Lcom/google/zxing/EncodeHintType;
    //   546: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   551: invokevirtual toString : ()Ljava/lang/String;
    //   554: invokestatic parseInt : (Ljava/lang/String;)I
    //   557: istore_3
    //   558: iload_3
    //   559: invokestatic isValidMaskPattern : (I)Z
    //   562: ifeq -> 568
    //   565: goto -> 570
    //   568: iconst_m1
    //   569: istore_3
    //   570: iload_3
    //   571: istore #4
    //   573: iload_3
    //   574: iconst_m1
    //   575: if_icmpne -> 589
    //   578: aload #7
    //   580: aload_1
    //   581: aload_0
    //   582: aload #6
    //   584: invokestatic chooseMaskPattern : (Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
    //   587: istore #4
    //   589: aload #8
    //   591: iload #4
    //   593: invokevirtual setMaskPattern : (I)V
    //   596: aload #7
    //   598: aload_1
    //   599: aload_0
    //   600: iload #4
    //   602: aload #6
    //   604: invokestatic buildMatrix : (Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Version;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
    //   607: aload #8
    //   609: aload #6
    //   611: invokevirtual setMatrix : (Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
    //   614: aload #8
    //   616: areturn
    //   617: astore #6
    //   619: aload #7
    //   621: astore #6
    //   623: goto -> 140
    // Exception table:
    //   from	to	target	type
    //   123	140	617	java/nio/charset/UnsupportedCharsetException
  }
  
  static byte[] generateECBytes(byte[] paramArrayOfbyte, int paramInt) {
    int i = paramArrayOfbyte.length;
    int[] arrayOfInt = new int[i + paramInt];
    boolean bool = false;
    byte b;
    for (b = 0; b < i; b++)
      arrayOfInt[b] = paramArrayOfbyte[b] & 0xFF; 
    (new ReedSolomonEncoder(GenericGF.QR_CODE_FIELD_256)).encode(arrayOfInt, paramInt);
    paramArrayOfbyte = new byte[paramInt];
    for (b = bool; b < paramInt; b++)
      paramArrayOfbyte[b] = (byte)arrayOfInt[i + b]; 
    return paramArrayOfbyte;
  }
  
  static int getAlphanumericCode(int paramInt) {
    int[] arrayOfInt = ALPHANUMERIC_TABLE;
    return (paramInt < arrayOfInt.length) ? arrayOfInt[paramInt] : -1;
  }
  
  static void getNumDataBytesAndNumECBytesForBlockID(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int[] paramArrayOfint1, int[] paramArrayOfint2) throws WriterException {
    if (paramInt4 < paramInt3) {
      int i = paramInt1 % paramInt3;
      int j = paramInt3 - i;
      int k = paramInt1 / paramInt3;
      int n = paramInt2 / paramInt3;
      paramInt2 = n + 1;
      int m = k - n;
      k = k + 1 - paramInt2;
      if (m == k) {
        if (paramInt3 == j + i) {
          if (paramInt1 == (n + m) * j + (paramInt2 + k) * i) {
            if (paramInt4 < j) {
              paramArrayOfint1[0] = n;
              paramArrayOfint2[0] = m;
            } else {
              paramArrayOfint1[0] = paramInt2;
              paramArrayOfint2[0] = k;
            } 
            return;
          } 
          throw new WriterException("Total bytes mismatch");
        } 
        throw new WriterException("RS blocks mismatch");
      } 
      throw new WriterException("EC bytes mismatch");
    } 
    throw new WriterException("Block ID too large");
  }
  
  static BitArray interleaveWithECBytes(BitArray paramBitArray, int paramInt1, int paramInt2, int paramInt3) throws WriterException {
    if (paramBitArray.getSizeInBytes() == paramInt2) {
      ArrayList<BlockPair> arrayList = new ArrayList(paramInt3);
      boolean bool = false;
      byte b = 0;
      int k = 0;
      int i = k;
      int j = i;
      while (b < paramInt3) {
        int[] arrayOfInt1 = new int[1];
        int[] arrayOfInt2 = new int[1];
        getNumDataBytesAndNumECBytesForBlockID(paramInt1, paramInt2, paramInt3, b, arrayOfInt1, arrayOfInt2);
        int m = arrayOfInt1[0];
        byte[] arrayOfByte1 = new byte[m];
        paramBitArray.toBytes(k * 8, arrayOfByte1, 0, m);
        byte[] arrayOfByte2 = generateECBytes(arrayOfByte1, arrayOfInt2[0]);
        arrayList.add(new BlockPair(arrayOfByte1, arrayOfByte2));
        i = Math.max(i, m);
        j = Math.max(j, arrayOfByte2.length);
        k += arrayOfInt1[0];
        b++;
      } 
      if (paramInt2 == k) {
        paramBitArray = new BitArray();
        paramInt3 = 0;
        while (true) {
          paramInt2 = bool;
          if (paramInt3 < i) {
            Iterator<BlockPair> iterator = arrayList.iterator();
            while (iterator.hasNext()) {
              byte[] arrayOfByte = ((BlockPair)iterator.next()).getDataBytes();
              if (paramInt3 < arrayOfByte.length)
                paramBitArray.appendBits(arrayOfByte[paramInt3], 8); 
            } 
            paramInt3++;
            continue;
          } 
          break;
        } 
        while (paramInt2 < j) {
          Iterator<BlockPair> iterator = arrayList.iterator();
          while (iterator.hasNext()) {
            byte[] arrayOfByte = ((BlockPair)iterator.next()).getErrorCorrectionBytes();
            if (paramInt2 < arrayOfByte.length)
              paramBitArray.appendBits(arrayOfByte[paramInt2], 8); 
          } 
          paramInt2++;
        } 
        if (paramInt1 == paramBitArray.getSizeInBytes())
          return paramBitArray; 
        throw new WriterException("Interleaving error: " + paramInt1 + " and " + paramBitArray.getSizeInBytes() + " differ.");
      } 
      throw new WriterException("Data bytes does not match offset");
    } 
    throw new WriterException("Number of bits and data bytes does not match");
  }
  
  static boolean isOnlyDoubleByteKanji(String paramString) {
    byte[] arrayOfByte = paramString.getBytes(StringUtils.SHIFT_JIS_CHARSET);
    int i = arrayOfByte.length;
    if (i % 2 != 0)
      return false; 
    for (byte b = 0; b < i; b += 2) {
      int j = arrayOfByte[b] & 0xFF;
      if ((j < 129 || j > 159) && (j < 224 || j > 235))
        return false; 
    } 
    return true;
  }
  
  private static Version recommendVersion(ErrorCorrectionLevel paramErrorCorrectionLevel, Mode paramMode, BitArray paramBitArray1, BitArray paramBitArray2) throws WriterException {
    return chooseVersion(calculateBitsNeeded(paramMode, paramBitArray1, paramBitArray2, chooseVersion(calculateBitsNeeded(paramMode, paramBitArray1, paramBitArray2, Version.getVersionForNumber(1)), paramErrorCorrectionLevel)), paramErrorCorrectionLevel);
  }
  
  static void terminateBits(int paramInt, BitArray paramBitArray) throws WriterException {
    int i = paramInt * 8;
    if (paramBitArray.getSize() <= i) {
      char c = Character.MIN_VALUE;
      int j;
      for (j = 0; j < 4 && paramBitArray.getSize() < i; j++)
        paramBitArray.appendBit(false); 
      j = paramBitArray.getSize() & 0x7;
      if (j > 0)
        while (j < 8) {
          paramBitArray.appendBit(false);
          j++;
        }  
      int k = paramBitArray.getSizeInBytes();
      for (j = c; j < paramInt - k; j++) {
        if ((j & 0x1) == 0) {
          c = 'ì';
        } else {
          c = '\021';
        } 
        paramBitArray.appendBits(c, 8);
      } 
      if (paramBitArray.getSize() == i)
        return; 
      throw new WriterException("Bits size does not equal capacity");
    } 
    throw new WriterException("data bits cannot fit in the QR Code" + paramBitArray.getSize() + " > " + i);
  }
  
  static boolean willFit(int paramInt, Version paramVersion, ErrorCorrectionLevel paramErrorCorrectionLevel) {
    boolean bool;
    if (paramVersion.getTotalCodewords() - paramVersion.getECBlocksForLevel(paramErrorCorrectionLevel).getTotalECCodewords() >= (paramInt + 7) / 8) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\qrcode\encoder\Encoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */