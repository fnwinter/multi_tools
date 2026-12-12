package com.google.zxing.aztec.decoder;

import com.google.zxing.FormatException;
import com.google.zxing.aztec.AztecDetectorResult;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.CharacterSetECI;
import com.google.zxing.common.DecoderResult;
import java.io.ByteArrayOutputStream;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;

public final class Decoder {
  private static final Charset DEFAULT_ENCODING;
  
  private static final String[] DIGIT_TABLE;
  
  private static final String[] LOWER_TABLE;
  
  private static final String[] MIXED_TABLE;
  
  private static final String[] PUNCT_TABLE;
  
  private static final String[] UPPER_TABLE = new String[] { 
      "CTRL_PS", " ", "A", "B", "C", "D", "E", "F", "G", "H", 
      "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", 
      "S", "T", "U", "V", "W", "X", "Y", "Z", "CTRL_LL", "CTRL_ML", 
      "CTRL_DL", "CTRL_BS" };
  
  private AztecDetectorResult ddata;
  
  static {
    LOWER_TABLE = new String[] { 
        "CTRL_PS", " ", "a", "b", "c", "d", "e", "f", "g", "h", 
        "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", 
        "s", "t", "u", "v", "w", "x", "y", "z", "CTRL_US", "CTRL_ML", 
        "CTRL_DL", "CTRL_BS" };
    MIXED_TABLE = new String[] { 
        "CTRL_PS", " ", "\001", "\002", "\003", "\004", "\005", "\006", "\007", "\b", 
        "\t", "\n", "\013", "\f", "\r", "\033", "\034", "\035", "\036", "\037", 
        "@", "\\", "^", "_", "`", "|", "~", "", "CTRL_LL", "CTRL_UL", 
        "CTRL_PL", "CTRL_BS" };
    PUNCT_TABLE = new String[] { 
        "FLG(n)", "\r", "\r\n", ". ", ", ", ": ", "!", "\"", "#", "$", 
        "%", "&", "'", "(", ")", "*", "+", ",", "-", ".", 
        "/", ":", ";", "<", "=", ">", "?", "[", "]", "{", 
        "}", "CTRL_UL" };
    DIGIT_TABLE = new String[] { 
        "CTRL_PS", " ", "0", "1", "2", "3", "4", "5", "6", "7", 
        "8", "9", ",", ".", "CTRL_UL", "CTRL_US" };
    DEFAULT_ENCODING = StandardCharsets.ISO_8859_1;
  }
  
  static byte[] convertBoolArrayToByteArray(boolean[] paramArrayOfboolean) {
    int i = (paramArrayOfboolean.length + 7) / 8;
    byte[] arrayOfByte = new byte[i];
    for (byte b = 0; b < i; b++)
      arrayOfByte[b] = readByte(paramArrayOfboolean, b * 8); 
    return arrayOfByte;
  }
  
  private CorrectedBitsResult correctBits(boolean[] paramArrayOfboolean) throws FormatException {
    // Byte code:
    //   0: aload_0
    //   1: getfield ddata : Lcom/google/zxing/aztec/AztecDetectorResult;
    //   4: invokevirtual getNbLayers : ()I
    //   7: iconst_2
    //   8: if_icmpgt -> 22
    //   11: getstatic com/google/zxing/common/reedsolomon/GenericGF.AZTEC_DATA_6 : Lcom/google/zxing/common/reedsolomon/GenericGF;
    //   14: astore #14
    //   16: bipush #6
    //   18: istore_2
    //   19: goto -> 78
    //   22: aload_0
    //   23: getfield ddata : Lcom/google/zxing/aztec/AztecDetectorResult;
    //   26: invokevirtual getNbLayers : ()I
    //   29: istore_3
    //   30: bipush #8
    //   32: istore_2
    //   33: iload_3
    //   34: bipush #8
    //   36: if_icmpgt -> 47
    //   39: getstatic com/google/zxing/common/reedsolomon/GenericGF.AZTEC_DATA_8 : Lcom/google/zxing/common/reedsolomon/GenericGF;
    //   42: astore #14
    //   44: goto -> 78
    //   47: aload_0
    //   48: getfield ddata : Lcom/google/zxing/aztec/AztecDetectorResult;
    //   51: invokevirtual getNbLayers : ()I
    //   54: bipush #22
    //   56: if_icmpgt -> 70
    //   59: getstatic com/google/zxing/common/reedsolomon/GenericGF.AZTEC_DATA_10 : Lcom/google/zxing/common/reedsolomon/GenericGF;
    //   62: astore #14
    //   64: bipush #10
    //   66: istore_2
    //   67: goto -> 78
    //   70: getstatic com/google/zxing/common/reedsolomon/GenericGF.AZTEC_DATA_12 : Lcom/google/zxing/common/reedsolomon/GenericGF;
    //   73: astore #14
    //   75: bipush #12
    //   77: istore_2
    //   78: aload_0
    //   79: getfield ddata : Lcom/google/zxing/aztec/AztecDetectorResult;
    //   82: invokevirtual getNbDatablocks : ()I
    //   85: istore #8
    //   87: aload_1
    //   88: arraylength
    //   89: iload_2
    //   90: idiv
    //   91: istore #7
    //   93: iload #7
    //   95: iload #8
    //   97: if_icmplt -> 406
    //   100: aload_1
    //   101: arraylength
    //   102: iload_2
    //   103: irem
    //   104: istore #4
    //   106: iload #7
    //   108: newarray int
    //   110: astore #15
    //   112: iconst_0
    //   113: istore_3
    //   114: iload_3
    //   115: iload #7
    //   117: if_icmpge -> 143
    //   120: aload #15
    //   122: iload_3
    //   123: aload_1
    //   124: iload #4
    //   126: iload_2
    //   127: invokestatic readCode : ([ZII)I
    //   130: iastore
    //   131: iinc #3, 1
    //   134: iload #4
    //   136: iload_2
    //   137: iadd
    //   138: istore #4
    //   140: goto -> 114
    //   143: new com/google/zxing/common/reedsolomon/ReedSolomonDecoder
    //   146: astore_1
    //   147: aload_1
    //   148: aload #14
    //   150: invokespecial <init> : (Lcom/google/zxing/common/reedsolomon/GenericGF;)V
    //   153: iload #7
    //   155: iload #8
    //   157: isub
    //   158: istore #9
    //   160: aload_1
    //   161: aload #15
    //   163: iload #9
    //   165: invokevirtual decodeWithECCount : ([II)I
    //   168: istore #11
    //   170: iconst_1
    //   171: iload_2
    //   172: ishl
    //   173: istore #10
    //   175: iconst_0
    //   176: istore_3
    //   177: iconst_0
    //   178: istore #4
    //   180: iload_3
    //   181: iload #8
    //   183: if_icmpge -> 245
    //   186: aload #15
    //   188: iload_3
    //   189: iaload
    //   190: istore #6
    //   192: iload #6
    //   194: ifeq -> 241
    //   197: iload #6
    //   199: iload #10
    //   201: iconst_1
    //   202: isub
    //   203: if_icmpeq -> 241
    //   206: iload #6
    //   208: iconst_1
    //   209: if_icmpeq -> 225
    //   212: iload #4
    //   214: istore #5
    //   216: iload #6
    //   218: iload #10
    //   220: iconst_2
    //   221: isub
    //   222: if_icmpne -> 231
    //   225: iload #4
    //   227: iconst_1
    //   228: iadd
    //   229: istore #5
    //   231: iinc #3, 1
    //   234: iload #5
    //   236: istore #4
    //   238: goto -> 180
    //   241: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   244: athrow
    //   245: iload #8
    //   247: iload_2
    //   248: imul
    //   249: iload #4
    //   251: isub
    //   252: newarray boolean
    //   254: astore_1
    //   255: iconst_0
    //   256: istore #5
    //   258: iconst_0
    //   259: istore_3
    //   260: iload #5
    //   262: iload #8
    //   264: if_icmpge -> 381
    //   267: aload #15
    //   269: iload #5
    //   271: iaload
    //   272: istore #12
    //   274: iload #12
    //   276: iconst_1
    //   277: if_icmpeq -> 338
    //   280: iload #12
    //   282: iload #10
    //   284: iconst_2
    //   285: isub
    //   286: if_icmpne -> 292
    //   289: goto -> 338
    //   292: iload_2
    //   293: iconst_1
    //   294: isub
    //   295: istore #6
    //   297: iload_3
    //   298: istore #4
    //   300: iload #6
    //   302: iflt -> 372
    //   305: iload #12
    //   307: iconst_1
    //   308: iload #6
    //   310: ishl
    //   311: iand
    //   312: ifeq -> 321
    //   315: iconst_1
    //   316: istore #13
    //   318: goto -> 324
    //   321: iconst_0
    //   322: istore #13
    //   324: aload_1
    //   325: iload_3
    //   326: iload #13
    //   328: bastore
    //   329: iinc #6, -1
    //   332: iinc #3, 1
    //   335: goto -> 297
    //   338: iload #12
    //   340: iconst_1
    //   341: if_icmple -> 350
    //   344: iconst_1
    //   345: istore #13
    //   347: goto -> 353
    //   350: iconst_0
    //   351: istore #13
    //   353: aload_1
    //   354: iload_3
    //   355: iload_3
    //   356: iload_2
    //   357: iadd
    //   358: iconst_1
    //   359: isub
    //   360: iload #13
    //   362: invokestatic fill : ([ZIIZ)V
    //   365: iload_3
    //   366: iload_2
    //   367: iconst_1
    //   368: isub
    //   369: iadd
    //   370: istore #4
    //   372: iinc #5, 1
    //   375: iload #4
    //   377: istore_3
    //   378: goto -> 260
    //   381: new com/google/zxing/aztec/decoder/Decoder$CorrectedBitsResult
    //   384: dup
    //   385: aload_1
    //   386: iload #11
    //   388: iload #9
    //   390: bipush #100
    //   392: imul
    //   393: iload #7
    //   395: idiv
    //   396: invokespecial <init> : ([ZII)V
    //   399: areturn
    //   400: astore_1
    //   401: aload_1
    //   402: invokestatic getFormatInstance : (Ljava/lang/Throwable;)Lcom/google/zxing/FormatException;
    //   405: athrow
    //   406: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   409: athrow
    // Exception table:
    //   from	to	target	type
    //   143	153	400	com/google/zxing/common/reedsolomon/ReedSolomonException
    //   160	170	400	com/google/zxing/common/reedsolomon/ReedSolomonException
  }
  
  private boolean[] extractBits(BitMatrix paramBitMatrix) {
    boolean bool = this.ddata.isCompact();
    int j = this.ddata.getNbLayers();
    if (bool) {
      i = 11;
    } else {
      i = 14;
    } 
    int k = i + j * 4;
    int[] arrayOfInt = new int[k];
    boolean[] arrayOfBoolean = new boolean[totalBitsInLayer(j, bool)];
    if (bool) {
      for (i = 0; i < k; i++)
        arrayOfInt[i] = i; 
    } else {
      int m = k / 2;
      int n = (k + 1 + (m - 1) / 15 * 2) / 2;
      for (i = 0; i < m; i++) {
        int i1 = i / 15 + i;
        arrayOfInt[m - i - 1] = n - i1 - 1;
        arrayOfInt[m + i] = i1 + n + 1;
      } 
    } 
    byte b = 0;
    int i = 0;
    while (b < j) {
      if (bool) {
        b1 = 9;
      } else {
        b1 = 12;
      } 
      int n = (j - b) * 4 + b1;
      int i1 = b * 2;
      int m = k - 1 - i1;
      for (byte b1 = 0; b1 < n; b1++) {
        int i2 = b1 * 2;
        for (byte b2 = 0; b2 < 2; b2++) {
          int i3 = i1 + b2;
          int i4 = arrayOfInt[i3];
          int i5 = i1 + b1;
          arrayOfBoolean[i + i2 + b2] = paramBitMatrix.get(i4, arrayOfInt[i5]);
          i4 = arrayOfInt[i5];
          i5 = m - b2;
          arrayOfBoolean[n * 2 + i + i2 + b2] = paramBitMatrix.get(i4, arrayOfInt[i5]);
          i5 = arrayOfInt[i5];
          i4 = m - b1;
          arrayOfBoolean[n * 4 + i + i2 + b2] = paramBitMatrix.get(i5, arrayOfInt[i4]);
          arrayOfBoolean[n * 6 + i + i2 + b2] = paramBitMatrix.get(arrayOfInt[i4], arrayOfInt[i3]);
        } 
      } 
      i += n * 8;
      b++;
    } 
    return arrayOfBoolean;
  }
  
  private static String getCharacter(Table paramTable, int paramInt) {
    int i = null.$SwitchMap$com$google$zxing$aztec$decoder$Decoder$Table[paramTable.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i != 4) {
            if (i == 5)
              return DIGIT_TABLE[paramInt]; 
            throw new IllegalStateException("Bad table");
          } 
          return PUNCT_TABLE[paramInt];
        } 
        return MIXED_TABLE[paramInt];
      } 
      return LOWER_TABLE[paramInt];
    } 
    return UPPER_TABLE[paramInt];
  }
  
  private static String getEncodedData(boolean[] paramArrayOfboolean) throws FormatException {
    int j = paramArrayOfboolean.length;
    Table table2 = Table.UPPER;
    Table table1 = Table.UPPER;
    StringBuilder stringBuilder = new StringBuilder((paramArrayOfboolean.length - 5) / 4);
    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
    Charset charset = DEFAULT_ENCODING;
    int i = 0;
    while (true) {
      if (i < j) {
        if (table1 == Table.BINARY) {
          if (j - i < 5)
            break; 
          int n = readCode(paramArrayOfboolean, i, 5);
          int i1 = i + 5;
          int m = n;
          int k = i1;
          if (n == 0) {
            if (j - i1 < 11)
              break; 
            m = readCode(paramArrayOfboolean, i1, 11) + 31;
            k = i + 16;
          } 
          i = 0;
          while (true) {
            if (i < m) {
              if (j - k < 8) {
                i = j;
                break;
              } 
              byteArrayOutputStream.write((byte)readCode(paramArrayOfboolean, k, 8));
              k += 8;
              i++;
              continue;
            } 
            i = k;
            break;
          } 
        } else {
          int k;
          Table table;
          if (table1 == Table.DIGIT) {
            k = 4;
          } else {
            k = 5;
          } 
          if (j - i < k)
            break; 
          int m = readCode(paramArrayOfboolean, i, k);
          i += k;
          String str = getCharacter(table1, m);
          if ("FLG(n)".equals(str)) {
            if (j - i < 3)
              break; 
            k = readCode(paramArrayOfboolean, i, 3);
            i += 3;
            try {
              stringBuilder.append(byteArrayOutputStream.toString(charset.name()));
              byteArrayOutputStream.reset();
              if (k != 0) {
                if (k != 7) {
                  if (j - i >= k * 4) {
                    m = 0;
                    while (k > 0) {
                      int n = readCode(paramArrayOfboolean, i, 4);
                      i += 4;
                      if (n >= 2 && n <= 11) {
                        m = m * 10 + n - 2;
                        k--;
                        continue;
                      } 
                      throw FormatException.getFormatInstance();
                    } 
                    CharacterSetECI characterSetECI = CharacterSetECI.getCharacterSetECIByValue(m);
                    if (characterSetECI != null) {
                      charset = characterSetECI.getCharset();
                    } else {
                      throw FormatException.getFormatInstance();
                    } 
                  } 
                } else {
                  throw FormatException.getFormatInstance();
                } 
              } else {
                stringBuilder.append('\035');
              } 
              table1 = table2;
            } catch (UnsupportedEncodingException unsupportedEncodingException) {
              throw new IllegalStateException(unsupportedEncodingException);
            } 
            continue;
          } 
          if (str.startsWith("CTRL_")) {
            table2 = getTable(str.charAt(5));
            if (str.charAt(6) != 'L') {
              table = table2;
              table2 = table1;
              table1 = table;
              continue;
            } 
          } else {
            byte[] arrayOfByte = table.getBytes(StandardCharsets.US_ASCII);
            byteArrayOutputStream.write(arrayOfByte, 0, arrayOfByte.length);
          } 
        } 
      } else {
        break;
      } 
      table1 = table2;
    } 
    try {
      stringBuilder.append(byteArrayOutputStream.toString(charset.name()));
      return stringBuilder.toString();
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new IllegalStateException(unsupportedEncodingException);
    } 
  }
  
  private static Table getTable(char paramChar) {
    return (paramChar != 'B') ? ((paramChar != 'D') ? ((paramChar != 'P') ? ((paramChar != 'L') ? ((paramChar != 'M') ? Table.UPPER : Table.MIXED) : Table.LOWER) : Table.PUNCT) : Table.DIGIT) : Table.BINARY;
  }
  
  public static String highLevelDecode(boolean[] paramArrayOfboolean) throws FormatException {
    return getEncodedData(paramArrayOfboolean);
  }
  
  private static byte readByte(boolean[] paramArrayOfboolean, int paramInt) {
    int i = paramArrayOfboolean.length - paramInt;
    if (i >= 8) {
      paramInt = readCode(paramArrayOfboolean, paramInt, 8);
      return (byte)paramInt;
    } 
    paramInt = readCode(paramArrayOfboolean, paramInt, i) << 8 - i;
    return (byte)paramInt;
  }
  
  private static int readCode(boolean[] paramArrayOfboolean, int paramInt1, int paramInt2) {
    int i = 0;
    for (int j = paramInt1; j < paramInt1 + paramInt2; j++) {
      int k = i << 1;
      i = k;
      if (paramArrayOfboolean[j])
        i = k | 0x1; 
    } 
    return i;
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
  
  public DecoderResult decode(AztecDetectorResult paramAztecDetectorResult) throws FormatException {
    this.ddata = paramAztecDetectorResult;
    CorrectedBitsResult correctedBitsResult = correctBits(extractBits(paramAztecDetectorResult.getBits()));
    DecoderResult decoderResult = new DecoderResult(convertBoolArrayToByteArray(correctedBitsResult.correctBits), getEncodedData(correctedBitsResult.correctBits), null, String.format("%d%%", new Object[] { Integer.valueOf(CorrectedBitsResult.access$100(correctedBitsResult)) }));
    decoderResult.setNumBits(correctedBitsResult.correctBits.length);
    decoderResult.setErrorsCorrected(Integer.valueOf(correctedBitsResult.errorsCorrected));
    return decoderResult;
  }
  
  static final class CorrectedBitsResult {
    private final boolean[] correctBits;
    
    private final int ecLevel;
    
    private final int errorsCorrected;
    
    CorrectedBitsResult(boolean[] param1ArrayOfboolean, int param1Int1, int param1Int2) {
      this.correctBits = param1ArrayOfboolean;
      this.errorsCorrected = param1Int1;
      this.ecLevel = param1Int2;
    }
  }
  
  private enum Table {
    BINARY, DIGIT, LOWER, MIXED, PUNCT, UPPER;
    
    private static final Table[] $VALUES;
    
    static {
      Table table2 = new Table("UPPER", 0);
      UPPER = table2;
      Table table3 = new Table("LOWER", 1);
      LOWER = table3;
      Table table6 = new Table("MIXED", 2);
      MIXED = table6;
      Table table4 = new Table("DIGIT", 3);
      DIGIT = table4;
      Table table1 = new Table("PUNCT", 4);
      PUNCT = table1;
      Table table5 = new Table("BINARY", 5);
      BINARY = table5;
      $VALUES = new Table[] { table2, table3, table6, table4, table1, table5 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\aztec\decoder\Decoder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */