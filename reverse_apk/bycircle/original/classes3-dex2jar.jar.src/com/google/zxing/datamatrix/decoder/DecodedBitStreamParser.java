package com.google.zxing.datamatrix.decoder;

import com.google.zxing.FormatException;
import com.google.zxing.common.BitSource;
import com.google.zxing.common.DecoderResult;
import com.google.zxing.common.ECIStringBuilder;
import java.nio.charset.StandardCharsets;
import java.util.Collection;
import java.util.Set;

final class DecodedBitStreamParser {
  private static final char[] C40_BASIC_SET_CHARS = new char[] { 
      '*', '*', '*', ' ', '0', '1', '2', '3', '4', '5', 
      '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F', 
      'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 
      'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z' };
  
  private static final char[] C40_SHIFT2_SET_CHARS;
  
  private static final char[] TEXT_BASIC_SET_CHARS = new char[] { 
      '*', '*', '*', ' ', '0', '1', '2', '3', '4', '5', 
      '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f', 
      'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 
      'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z' };
  
  private static final char[] TEXT_SHIFT2_SET_CHARS;
  
  private static final char[] TEXT_SHIFT3_SET_CHARS = new char[] { 
      '`', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 
      'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 
      'T', 'U', 'V', 'W', 'X', 'Y', 'Z', '{', '|', '}', 
      '~', '' };
  
  static DecoderResult decode(byte[] paramArrayOfbyte) throws FormatException {
    // Byte code:
    //   0: new com/google/zxing/common/BitSource
    //   3: dup
    //   4: aload_0
    //   5: invokespecial <init> : ([B)V
    //   8: astore #9
    //   10: new com/google/zxing/common/ECIStringBuilder
    //   13: dup
    //   14: bipush #100
    //   16: invokespecial <init> : (I)V
    //   19: astore #6
    //   21: iconst_0
    //   22: istore_1
    //   23: iconst_0
    //   24: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   27: astore #11
    //   29: new java/lang/StringBuilder
    //   32: dup
    //   33: iconst_0
    //   34: invokespecial <init> : (I)V
    //   37: astore #8
    //   39: iconst_1
    //   40: istore_3
    //   41: iconst_1
    //   42: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   45: astore #7
    //   47: new java/util/ArrayList
    //   50: dup
    //   51: iconst_1
    //   52: invokespecial <init> : (I)V
    //   55: astore #5
    //   57: getstatic com/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode.ASCII_ENCODE : Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    //   60: astore #4
    //   62: new java/util/HashSet
    //   65: dup
    //   66: invokespecial <init> : ()V
    //   69: astore #10
    //   71: aload #4
    //   73: getstatic com/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode.ASCII_ENCODE : Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    //   76: if_acmpne -> 97
    //   79: aload #9
    //   81: aload #6
    //   83: aload #8
    //   85: aload #10
    //   87: invokestatic decodeAsciiSegment : (Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/lang/StringBuilder;Ljava/util/Set;)Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    //   90: astore #4
    //   92: iload_1
    //   93: istore_2
    //   94: goto -> 220
    //   97: getstatic com/google/zxing/datamatrix/decoder/DecodedBitStreamParser$1.$SwitchMap$com$google$zxing$datamatrix$decoder$DecodedBitStreamParser$Mode : [I
    //   100: aload #4
    //   102: invokevirtual ordinal : ()I
    //   105: iaload
    //   106: tableswitch default -> 144, 1 -> 204, 2 -> 192, 3 -> 182, 4 -> 172, 5 -> 160, 6 -> 148
    //   144: invokestatic getFormatInstance : ()Lcom/google/zxing/FormatException;
    //   147: athrow
    //   148: aload #9
    //   150: aload #6
    //   152: invokestatic decodeECISegment : (Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
    //   155: iconst_1
    //   156: istore_1
    //   157: goto -> 213
    //   160: aload #9
    //   162: aload #6
    //   164: aload #5
    //   166: invokestatic decodeBase256Segment : (Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Collection;)V
    //   169: goto -> 213
    //   172: aload #9
    //   174: aload #6
    //   176: invokestatic decodeEdifactSegment : (Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
    //   179: goto -> 213
    //   182: aload #9
    //   184: aload #6
    //   186: invokestatic decodeAnsiX12Segment : (Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
    //   189: goto -> 213
    //   192: aload #9
    //   194: aload #6
    //   196: aload #10
    //   198: invokestatic decodeTextSegment : (Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Set;)V
    //   201: goto -> 213
    //   204: aload #9
    //   206: aload #6
    //   208: aload #10
    //   210: invokestatic decodeC40Segment : (Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Set;)V
    //   213: getstatic com/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode.ASCII_ENCODE : Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    //   216: astore #4
    //   218: iload_1
    //   219: istore_2
    //   220: aload #4
    //   222: getstatic com/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode.PAD_ENCODE : Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    //   225: if_acmpeq -> 238
    //   228: iload_2
    //   229: istore_1
    //   230: aload #9
    //   232: invokevirtual available : ()I
    //   235: ifgt -> 71
    //   238: aload #8
    //   240: invokevirtual length : ()I
    //   243: ifle -> 253
    //   246: aload #6
    //   248: aload #8
    //   250: invokevirtual appendCharacters : (Ljava/lang/StringBuilder;)V
    //   253: iload_2
    //   254: ifeq -> 331
    //   257: aload #10
    //   259: aload #11
    //   261: invokeinterface contains : (Ljava/lang/Object;)Z
    //   266: ifne -> 326
    //   269: aload #10
    //   271: iconst_4
    //   272: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   275: invokeinterface contains : (Ljava/lang/Object;)Z
    //   280: ifeq -> 286
    //   283: goto -> 326
    //   286: aload #10
    //   288: aload #7
    //   290: invokeinterface contains : (Ljava/lang/Object;)Z
    //   295: ifne -> 320
    //   298: aload #10
    //   300: iconst_5
    //   301: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   304: invokeinterface contains : (Ljava/lang/Object;)Z
    //   309: ifeq -> 315
    //   312: goto -> 320
    //   315: iconst_4
    //   316: istore_1
    //   317: goto -> 395
    //   320: bipush #6
    //   322: istore_1
    //   323: goto -> 395
    //   326: iconst_5
    //   327: istore_1
    //   328: goto -> 395
    //   331: aload #10
    //   333: aload #11
    //   335: invokeinterface contains : (Ljava/lang/Object;)Z
    //   340: ifne -> 393
    //   343: aload #10
    //   345: iconst_4
    //   346: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   349: invokeinterface contains : (Ljava/lang/Object;)Z
    //   354: ifeq -> 360
    //   357: goto -> 393
    //   360: aload #10
    //   362: aload #7
    //   364: invokeinterface contains : (Ljava/lang/Object;)Z
    //   369: ifne -> 388
    //   372: iload_3
    //   373: istore_1
    //   374: aload #10
    //   376: iconst_5
    //   377: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   380: invokeinterface contains : (Ljava/lang/Object;)Z
    //   385: ifeq -> 395
    //   388: iconst_3
    //   389: istore_1
    //   390: goto -> 395
    //   393: iconst_2
    //   394: istore_1
    //   395: aload #6
    //   397: invokevirtual toString : ()Ljava/lang/String;
    //   400: astore #6
    //   402: aload #5
    //   404: astore #4
    //   406: aload #5
    //   408: invokeinterface isEmpty : ()Z
    //   413: ifeq -> 419
    //   416: aconst_null
    //   417: astore #4
    //   419: new com/google/zxing/common/DecoderResult
    //   422: dup
    //   423: aload_0
    //   424: aload #6
    //   426: aload #4
    //   428: aconst_null
    //   429: iload_1
    //   430: invokespecial <init> : ([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;I)V
    //   433: areturn
  }
  
  private static void decodeAnsiX12Segment(BitSource paramBitSource, ECIStringBuilder paramECIStringBuilder) throws FormatException {
    int[] arrayOfInt = new int[3];
    do {
      if (paramBitSource.available() == 8)
        return; 
      int i = paramBitSource.readBits(8);
      if (i == 254)
        return; 
      parseTwoBytes(i, paramBitSource.readBits(8), arrayOfInt);
      for (i = 0; i < 3; i++) {
        int j = arrayOfInt[i];
        if (j != 0) {
          if (j != 1) {
            if (j != 2) {
              if (j != 3) {
                if (j < 14) {
                  paramECIStringBuilder.append((char)(j + 44));
                } else if (j < 40) {
                  paramECIStringBuilder.append((char)(j + 51));
                } else {
                  throw FormatException.getFormatInstance();
                } 
              } else {
                paramECIStringBuilder.append(' ');
              } 
            } else {
              paramECIStringBuilder.append('>');
            } 
          } else {
            paramECIStringBuilder.append('*');
          } 
        } else {
          paramECIStringBuilder.append('\r');
        } 
      } 
    } while (paramBitSource.available() > 0);
  }
  
  private static Mode decodeAsciiSegment(BitSource paramBitSource, ECIStringBuilder paramECIStringBuilder, StringBuilder paramStringBuilder, Set<Integer> paramSet) throws FormatException {
    boolean bool = false;
    while (true) {
      int i = paramBitSource.readBits(8);
      if (i != 0) {
        boolean bool1;
        if (i <= 128) {
          bool1 = i;
          if (bool)
            bool1 = i + 128; 
          paramECIStringBuilder.append((char)(bool1 - 1));
          return Mode.ASCII_ENCODE;
        } 
        if (i == 129)
          return Mode.PAD_ENCODE; 
        if (i <= 229) {
          bool1 = i - 130;
          if (bool1 < 10)
            paramECIStringBuilder.append('0'); 
          paramECIStringBuilder.append(bool1);
          bool1 = bool;
        } else {
          bool1 = bool;
          switch (i) {
            default:
              if (i == 254) {
                if (paramBitSource.available() == 0) {
                  bool1 = bool;
                  break;
                } 
                continue;
              } 
              throw FormatException.getFormatInstance();
            case 241:
              return Mode.ECI_ENCODE;
            case 240:
              return Mode.EDIFACT_ENCODE;
            case 239:
              return Mode.TEXT_ENCODE;
            case 238:
              return Mode.ANSIX12_ENCODE;
            case 237:
              paramECIStringBuilder.append("[)>\03606\035");
              paramStringBuilder.insert(0, "\036\004");
              bool1 = bool;
              break;
            case 236:
              paramECIStringBuilder.append("[)>\03605\035");
              paramStringBuilder.insert(0, "\036\004");
              bool1 = bool;
              break;
            case 235:
              bool1 = true;
              break;
            case 232:
              paramSet.add(Integer.valueOf(paramECIStringBuilder.length()));
              paramECIStringBuilder.append('\035');
              bool1 = bool;
              break;
            case 231:
              return Mode.BASE256_ENCODE;
            case 230:
              return Mode.C40_ENCODE;
            case 233:
            case 234:
              break;
          } 
        } 
        bool = bool1;
        if (paramBitSource.available() <= 0)
          return Mode.ASCII_ENCODE; 
        continue;
      } 
      throw FormatException.getFormatInstance();
    } 
  }
  
  private static void decodeBase256Segment(BitSource paramBitSource, ECIStringBuilder paramECIStringBuilder, Collection<byte[]> paramCollection) throws FormatException {
    int k = paramBitSource.getByteOffset();
    int i = paramBitSource.readBits(8);
    int j = k + 2;
    i = unrandomize255State(i, k + 1);
    if (i == 0) {
      i = paramBitSource.available() / 8;
    } else if (i >= 250) {
      i = (i - 249) * 250 + unrandomize255State(paramBitSource.readBits(8), j);
      j = k + 3;
    } 
    if (i >= 0) {
      byte[] arrayOfByte = new byte[i];
      k = 0;
      while (k < i) {
        if (paramBitSource.available() >= 8) {
          arrayOfByte[k] = (byte)unrandomize255State(paramBitSource.readBits(8), j);
          k++;
          j++;
          continue;
        } 
        throw FormatException.getFormatInstance();
      } 
      paramCollection.add(arrayOfByte);
      paramECIStringBuilder.append(new String(arrayOfByte, StandardCharsets.ISO_8859_1));
      return;
    } 
    throw FormatException.getFormatInstance();
  }
  
  private static void decodeC40Segment(BitSource paramBitSource, ECIStringBuilder paramECIStringBuilder, Set<Integer> paramSet) throws FormatException {
    int[] arrayOfInt = new int[3];
    boolean bool = false;
    int i = 0;
    do {
      if (paramBitSource.available() == 8)
        return; 
      int j = paramBitSource.readBits(8);
      if (j == 254)
        return; 
      parseTwoBytes(j, paramBitSource.readBits(8), arrayOfInt);
      j = 0;
      while (true) {
        if (j < 3) {
          int k = arrayOfInt[j];
          if (i) {
            if (i != 1) {
              if (i != 2) {
                if (i == 3) {
                  if (bool) {
                    paramECIStringBuilder.append((char)(k + 224));
                  } else {
                    paramECIStringBuilder.append((char)(k + 96));
                    i = 0;
                  } 
                } else {
                  throw FormatException.getFormatInstance();
                } 
              } else {
                char[] arrayOfChar = C40_SHIFT2_SET_CHARS;
                if (k < arrayOfChar.length) {
                  char c = arrayOfChar[k];
                  if (bool) {
                    paramECIStringBuilder.append((char)(c + 128));
                  } else {
                    paramECIStringBuilder.append(c);
                    i = 0;
                  } 
                } else {
                  if (k != 27) {
                    if (k == 30) {
                      bool = true;
                    } else {
                      throw FormatException.getFormatInstance();
                    } 
                  } else {
                    paramSet.add(Integer.valueOf(paramECIStringBuilder.length()));
                    paramECIStringBuilder.append('\035');
                  } 
                  i = 0;
                } 
              } 
            } else if (bool) {
              paramECIStringBuilder.append((char)(k + 128));
            } else {
              paramECIStringBuilder.append((char)k);
              i = 0;
            } 
            bool = false;
          } else {
            if (k < 3) {
              i = k + 1;
            } else {
              char[] arrayOfChar = C40_BASIC_SET_CHARS;
              if (k < arrayOfChar.length) {
                char c = arrayOfChar[k];
                if (bool) {
                  paramECIStringBuilder.append((char)(c + 128));
                  bool = false;
                } else {
                  paramECIStringBuilder.append(c);
                } 
              } else {
                throw FormatException.getFormatInstance();
              } 
            } 
            j++;
          } 
        } else {
          break;
        } 
        i = 0;
      } 
    } while (paramBitSource.available() > 0);
  }
  
  private static void decodeECISegment(BitSource paramBitSource, ECIStringBuilder paramECIStringBuilder) throws FormatException {
    if (paramBitSource.available() >= 8) {
      int i = paramBitSource.readBits(8);
      if (i <= 127)
        paramECIStringBuilder.appendECI(i - 1); 
      return;
    } 
    throw FormatException.getFormatInstance();
  }
  
  private static void decodeEdifactSegment(BitSource paramBitSource, ECIStringBuilder paramECIStringBuilder) {
    do {
      if (paramBitSource.available() <= 16)
        return; 
      for (int i = 0; i < 4; i++) {
        int k = paramBitSource.readBits(6);
        if (k == 31) {
          i = 8 - paramBitSource.getBitOffset();
          if (i != 8)
            paramBitSource.readBits(i); 
          return;
        } 
        int j = k;
        if ((k & 0x20) == 0)
          j = k | 0x40; 
        paramECIStringBuilder.append((char)j);
      } 
    } while (paramBitSource.available() > 0);
  }
  
  private static void decodeTextSegment(BitSource paramBitSource, ECIStringBuilder paramECIStringBuilder, Set<Integer> paramSet) throws FormatException {
    int[] arrayOfInt = new int[3];
    boolean bool = false;
    int i = 0;
    do {
      if (paramBitSource.available() == 8)
        return; 
      int j = paramBitSource.readBits(8);
      if (j == 254)
        return; 
      parseTwoBytes(j, paramBitSource.readBits(8), arrayOfInt);
      j = 0;
      while (true) {
        if (j < 3) {
          int k = arrayOfInt[j];
          if (i) {
            if (i != 1) {
              if (i != 2) {
                if (i == 3) {
                  char[] arrayOfChar = TEXT_SHIFT3_SET_CHARS;
                  if (k < arrayOfChar.length) {
                    char c = arrayOfChar[k];
                    if (bool) {
                      paramECIStringBuilder.append((char)(c + 128));
                    } else {
                      paramECIStringBuilder.append(c);
                      i = 0;
                    } 
                  } else {
                    throw FormatException.getFormatInstance();
                  } 
                } else {
                  throw FormatException.getFormatInstance();
                } 
              } else {
                char[] arrayOfChar = TEXT_SHIFT2_SET_CHARS;
                if (k < arrayOfChar.length) {
                  char c = arrayOfChar[k];
                  if (bool) {
                    paramECIStringBuilder.append((char)(c + 128));
                  } else {
                    paramECIStringBuilder.append(c);
                    i = 0;
                  } 
                } else {
                  if (k != 27) {
                    if (k == 30) {
                      bool = true;
                    } else {
                      throw FormatException.getFormatInstance();
                    } 
                  } else {
                    paramSet.add(Integer.valueOf(paramECIStringBuilder.length()));
                    paramECIStringBuilder.append('\035');
                  } 
                  i = 0;
                } 
              } 
            } else if (bool) {
              paramECIStringBuilder.append((char)(k + 128));
            } else {
              paramECIStringBuilder.append((char)k);
              i = 0;
            } 
            bool = false;
          } else {
            if (k < 3) {
              i = k + 1;
            } else {
              char[] arrayOfChar = TEXT_BASIC_SET_CHARS;
              if (k < arrayOfChar.length) {
                char c = arrayOfChar[k];
                if (bool) {
                  paramECIStringBuilder.append((char)(c + 128));
                  bool = false;
                } else {
                  paramECIStringBuilder.append(c);
                } 
              } else {
                throw FormatException.getFormatInstance();
              } 
            } 
            j++;
          } 
        } else {
          break;
        } 
        i = 0;
      } 
    } while (paramBitSource.available() > 0);
  }
  
  private static void parseTwoBytes(int paramInt1, int paramInt2, int[] paramArrayOfint) {
    paramInt1 = (paramInt1 << 8) + paramInt2 - 1;
    paramInt2 = paramInt1 / 1600;
    paramArrayOfint[0] = paramInt2;
    paramInt1 -= paramInt2 * 1600;
    paramInt2 = paramInt1 / 40;
    paramArrayOfint[1] = paramInt2;
    paramArrayOfint[2] = paramInt1 - paramInt2 * 40;
  }
  
  private static int unrandomize255State(int paramInt1, int paramInt2) {
    paramInt1 -= paramInt2 * 149 % 255 + 1;
    if (paramInt1 < 0)
      paramInt1 += 256; 
    return paramInt1;
  }
  
  static {
    char[] arrayOfChar = new char[27];
    arrayOfChar[0] = '!';
    arrayOfChar[1] = '"';
    arrayOfChar[2] = '#';
    arrayOfChar[3] = '$';
    arrayOfChar[4] = '%';
    arrayOfChar[5] = '&';
    arrayOfChar[6] = '\'';
    arrayOfChar[7] = '(';
    arrayOfChar[8] = ')';
    arrayOfChar[9] = '*';
    arrayOfChar[10] = '+';
    arrayOfChar[11] = ',';
    arrayOfChar[12] = '-';
    arrayOfChar[13] = '.';
    arrayOfChar[14] = '/';
    arrayOfChar[15] = ':';
    arrayOfChar[16] = ';';
    arrayOfChar[17] = '<';
    arrayOfChar[18] = '=';
    arrayOfChar[19] = '>';
    arrayOfChar[20] = '?';
    arrayOfChar[21] = '@';
    arrayOfChar[22] = '[';
    arrayOfChar[23] = '\\';
    arrayOfChar[24] = ']';
    arrayOfChar[25] = '^';
    arrayOfChar[26] = '_';
    C40_SHIFT2_SET_CHARS = arrayOfChar;
  }
  
  static {
    TEXT_SHIFT2_SET_CHARS = arrayOfChar;
  }
  
  private enum Mode {
    ANSIX12_ENCODE, ASCII_ENCODE, BASE256_ENCODE, C40_ENCODE, ECI_ENCODE, EDIFACT_ENCODE, PAD_ENCODE, TEXT_ENCODE;
    
    private static final Mode[] $VALUES;
    
    static {
      Mode mode3 = new Mode("PAD_ENCODE", 0);
      PAD_ENCODE = mode3;
      Mode mode2 = new Mode("ASCII_ENCODE", 1);
      ASCII_ENCODE = mode2;
      Mode mode1 = new Mode("C40_ENCODE", 2);
      C40_ENCODE = mode1;
      Mode mode8 = new Mode("TEXT_ENCODE", 3);
      TEXT_ENCODE = mode8;
      Mode mode6 = new Mode("ANSIX12_ENCODE", 4);
      ANSIX12_ENCODE = mode6;
      Mode mode7 = new Mode("EDIFACT_ENCODE", 5);
      EDIFACT_ENCODE = mode7;
      Mode mode5 = new Mode("BASE256_ENCODE", 6);
      BASE256_ENCODE = mode5;
      Mode mode4 = new Mode("ECI_ENCODE", 7);
      ECI_ENCODE = mode4;
      $VALUES = new Mode[] { mode3, mode2, mode1, mode8, mode6, mode7, mode5, mode4 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\datamatrix\decoder\DecodedBitStreamParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */