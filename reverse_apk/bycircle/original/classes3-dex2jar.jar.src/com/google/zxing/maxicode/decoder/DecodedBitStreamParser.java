package com.google.zxing.maxicode.decoder;

import com.google.zxing.FormatException;
import com.google.zxing.common.DecoderResult;
import java.text.DecimalFormat;

final class DecodedBitStreamParser {
  private static final byte[] COUNTRY_BYTES = new byte[] { 53, 54, 43, 44, 45, 46, 47, 48, 37, 38 };
  
  private static final char ECI = '￺';
  
  private static final char FS = '\034';
  
  private static final char GS = '\035';
  
  private static final char LATCHA = '￷';
  
  private static final char LATCHB = '￸';
  
  private static final char LOCK = '￹';
  
  private static final char NS = '￻';
  
  private static final char PAD = '￼';
  
  private static final byte[] POSTCODE_2_BYTES;
  
  private static final byte[] POSTCODE_2_LENGTH_BYTES;
  
  private static final byte[][] POSTCODE_3_BYTES;
  
  private static final char RS = '\036';
  
  private static final byte[] SERVICE_CLASS_BYTES = new byte[] { 55, 56, 57, 58, 59, 60, 49, 50, 51, 52 };
  
  private static final String[] SETS;
  
  private static final char SHIFTA = '￰';
  
  private static final char SHIFTB = '￱';
  
  private static final char SHIFTC = '￲';
  
  private static final char SHIFTD = '￳';
  
  private static final char SHIFTE = '￴';
  
  private static final char THREESHIFTA = '￶';
  
  private static final char TWOSHIFTA = '￵';
  
  static {
    POSTCODE_2_LENGTH_BYTES = new byte[] { 39, 40, 41, 42, 31, 32 };
    POSTCODE_2_BYTES = new byte[] { 
        33, 34, 35, 36, 25, 26, 27, 28, 29, 30, 
        19, 20, 21, 22, 23, 24, 13, 14, 15, 16, 
        17, 18, 7, 8, 9, 10, 11, 12, 1, 2 };
    POSTCODE_3_BYTES = new byte[][] { { 39, 40, 41, 42, 31, 32 }, { 33, 34, 35, 36, 25, 26 }, { 27, 28, 29, 30, 19, 20 }, { 21, 22, 23, 24, 13, 14 }, { 15, 16, 17, 18, 7, 8 }, { 9, 10, 11, 12, 1, 2 } };
    SETS = new String[] { "\rABCDEFGHIJKLMNOPQRSTUVWXYZ￺\034\035\036￻ ￼\"#$%&'()*+,-./0123456789:￱￲￳￴￸", "`abcdefghijklmnopqrstuvwxyz￺\034\035\036￻{￼}~;<=>?[\\]^_ ,./:@!|￼￵￶￼￰￲￳￴￷", "ÀÁÂÃÄÅÆÇÈÉÊËÌÍÎÏÐÑÒÓÔÕÖ×ØÙÚ￺\034\035\036￻ÛÜÝÞßª¬±²³µ¹º¼½¾￷ ￹￳￴￸", "àáâãäåæçèéêëìíîïðñòóôõö÷øùú￺\034\035\036￻ûüýþÿ¡¨«¯°´·¸»¿￷ ￲￹￴￸", "\000\001\002\003\004\005\006\007\b\t\n\013\f\r\016\017\020\021\022\023\024\025\026\027\030\031\032￺￼￼\033￻\034\035\036\037 ¢£¤¥¦§©­®¶￷ ￲￳￹￸" };
  }
  
  static DecoderResult decode(byte[] paramArrayOfbyte, int paramInt) throws FormatException {
    StringBuilder stringBuilder = new StringBuilder(144);
    if (paramInt != 2 && paramInt != 3) {
      if (paramInt != 4) {
        if (paramInt == 5)
          stringBuilder.append(getMessage(paramArrayOfbyte, 1, 77)); 
      } else {
        stringBuilder.append(getMessage(paramArrayOfbyte, 1, 93));
      } 
    } else {
      String str1;
      if (paramInt == 2) {
        int i = getPostCode2(paramArrayOfbyte);
        int j = getPostCode2Length(paramArrayOfbyte);
        if (j <= 10) {
          str1 = (new DecimalFormat("0000000000".substring(0, j))).format(i);
        } else {
          throw FormatException.getFormatInstance();
        } 
      } else {
        str1 = getPostCode3(paramArrayOfbyte);
      } 
      DecimalFormat decimalFormat = new DecimalFormat("000");
      String str2 = decimalFormat.format(getCountry(paramArrayOfbyte));
      String str3 = decimalFormat.format(getServiceClass(paramArrayOfbyte));
      stringBuilder.append(getMessage(paramArrayOfbyte, 10, 84));
      if (stringBuilder.toString().startsWith("[)>\03601\035")) {
        stringBuilder.insert(9, str1 + '\035' + str2 + '\035' + str3 + '\035');
      } else {
        stringBuilder.insert(0, str1 + '\035' + str2 + '\035' + str3 + '\035');
      } 
    } 
    return new DecoderResult(paramArrayOfbyte, stringBuilder.toString(), null, String.valueOf(paramInt));
  }
  
  private static int getBit(int paramInt, byte[] paramArrayOfbyte) {
    int i = paramInt - 1;
    byte b = paramArrayOfbyte[i / 6];
    paramInt = 1;
    if ((1 << 5 - i % 6 & b) == 0)
      paramInt = 0; 
    return paramInt;
  }
  
  private static int getCountry(byte[] paramArrayOfbyte) {
    return getInt(paramArrayOfbyte, COUNTRY_BYTES);
  }
  
  private static int getInt(byte[] paramArrayOfbyte1, byte[] paramArrayOfbyte2) {
    byte b = 0;
    int i = 0;
    while (b < paramArrayOfbyte2.length) {
      i += getBit(paramArrayOfbyte2[b], paramArrayOfbyte1) << paramArrayOfbyte2.length - b - 1;
      b++;
    } 
    return i;
  }
  
  private static String getMessage(byte[] paramArrayOfbyte, int paramInt1, int paramInt2) {
    // Byte code:
    //   0: new java/lang/StringBuilder
    //   3: dup
    //   4: invokespecial <init> : ()V
    //   7: astore #13
    //   9: iload_1
    //   10: istore #7
    //   12: iconst_m1
    //   13: istore #5
    //   15: iconst_0
    //   16: istore #4
    //   18: iconst_0
    //   19: istore #6
    //   21: iload #7
    //   23: iload_1
    //   24: iload_2
    //   25: iadd
    //   26: if_icmpge -> 282
    //   29: getstatic com/google/zxing/maxicode/decoder/DecodedBitStreamParser.SETS : [Ljava/lang/String;
    //   32: iload #4
    //   34: aaload
    //   35: aload_0
    //   36: iload #7
    //   38: baload
    //   39: invokevirtual charAt : (I)C
    //   42: istore_3
    //   43: iload_3
    //   44: tableswitch default -> 108, 65520 -> 247, 65521 -> 247, 65522 -> 247, 65523 -> 247, 65524 -> 247, 65525 -> 234, 65526 -> 228, 65527 -> 222, 65528 -> 213, 65529 -> 207, 65530 -> 108, 65531 -> 118
    //   108: aload #13
    //   110: iload_3
    //   111: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   114: pop
    //   115: goto -> 264
    //   118: aload_0
    //   119: iload #7
    //   121: iconst_1
    //   122: iadd
    //   123: baload
    //   124: istore #9
    //   126: aload_0
    //   127: iload #7
    //   129: iconst_2
    //   130: iadd
    //   131: baload
    //   132: istore #8
    //   134: aload_0
    //   135: iload #7
    //   137: iconst_3
    //   138: iadd
    //   139: baload
    //   140: istore #10
    //   142: aload_0
    //   143: iload #7
    //   145: iconst_4
    //   146: iadd
    //   147: baload
    //   148: istore #11
    //   150: iinc #7, 5
    //   153: aload_0
    //   154: iload #7
    //   156: baload
    //   157: istore #12
    //   159: aload #13
    //   161: new java/text/DecimalFormat
    //   164: dup
    //   165: ldc '000000000'
    //   167: invokespecial <init> : (Ljava/lang/String;)V
    //   170: iload #9
    //   172: bipush #24
    //   174: ishl
    //   175: iload #8
    //   177: bipush #18
    //   179: ishl
    //   180: iadd
    //   181: iload #10
    //   183: bipush #12
    //   185: ishl
    //   186: iadd
    //   187: iload #11
    //   189: bipush #6
    //   191: ishl
    //   192: iadd
    //   193: iload #12
    //   195: iadd
    //   196: i2l
    //   197: invokevirtual format : (J)Ljava/lang/String;
    //   200: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   203: pop
    //   204: goto -> 264
    //   207: iconst_m1
    //   208: istore #5
    //   210: goto -> 264
    //   213: iconst_m1
    //   214: istore #5
    //   216: iconst_1
    //   217: istore #4
    //   219: goto -> 264
    //   222: iconst_m1
    //   223: istore #5
    //   225: goto -> 241
    //   228: iconst_3
    //   229: istore #5
    //   231: goto -> 237
    //   234: iconst_2
    //   235: istore #5
    //   237: iload #4
    //   239: istore #6
    //   241: iconst_0
    //   242: istore #4
    //   244: goto -> 264
    //   247: iload_3
    //   248: ldc 65520
    //   250: isub
    //   251: istore #8
    //   253: iconst_1
    //   254: istore #5
    //   256: iload #4
    //   258: istore #6
    //   260: iload #8
    //   262: istore #4
    //   264: iload #5
    //   266: ifne -> 273
    //   269: iload #6
    //   271: istore #4
    //   273: iinc #7, 1
    //   276: iinc #5, -1
    //   279: goto -> 21
    //   282: aload #13
    //   284: invokevirtual length : ()I
    //   287: ifle -> 322
    //   290: aload #13
    //   292: aload #13
    //   294: invokevirtual length : ()I
    //   297: iconst_1
    //   298: isub
    //   299: invokevirtual charAt : (I)C
    //   302: ldc 65532
    //   304: if_icmpne -> 322
    //   307: aload #13
    //   309: aload #13
    //   311: invokevirtual length : ()I
    //   314: iconst_1
    //   315: isub
    //   316: invokevirtual setLength : (I)V
    //   319: goto -> 282
    //   322: aload #13
    //   324: invokevirtual toString : ()Ljava/lang/String;
    //   327: areturn
  }
  
  private static int getPostCode2(byte[] paramArrayOfbyte) {
    return getInt(paramArrayOfbyte, POSTCODE_2_BYTES);
  }
  
  private static int getPostCode2Length(byte[] paramArrayOfbyte) {
    return getInt(paramArrayOfbyte, POSTCODE_2_LENGTH_BYTES);
  }
  
  private static String getPostCode3(byte[] paramArrayOfbyte) {
    byte[][] arrayOfByte = POSTCODE_3_BYTES;
    StringBuilder stringBuilder = new StringBuilder(arrayOfByte.length);
    int i = arrayOfByte.length;
    for (byte b = 0; b < i; b++) {
      byte[] arrayOfByte1 = arrayOfByte[b];
      stringBuilder.append(SETS[0].charAt(getInt(paramArrayOfbyte, arrayOfByte1)));
    } 
    return stringBuilder.toString();
  }
  
  private static int getServiceClass(byte[] paramArrayOfbyte) {
    return getInt(paramArrayOfbyte, SERVICE_CLASS_BYTES);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\maxicode\decoder\DecodedBitStreamParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */