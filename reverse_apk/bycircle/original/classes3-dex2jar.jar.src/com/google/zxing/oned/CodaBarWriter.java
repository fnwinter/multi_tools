package com.google.zxing.oned;

import com.google.zxing.BarcodeFormat;
import java.util.Collection;
import java.util.Collections;

public final class CodaBarWriter extends OneDimensionalCodeWriter {
  private static final char[] ALT_START_END_CHARS;
  
  private static final char[] CHARS_WHICH_ARE_TEN_LENGTH_EACH_AFTER_DECODED;
  
  private static final char DEFAULT_GUARD;
  
  private static final char[] START_END_CHARS;
  
  static {
    char[] arrayOfChar = new char[4];
    arrayOfChar[0] = 'A';
    arrayOfChar[1] = 'B';
    arrayOfChar[2] = 'C';
    arrayOfChar[3] = 'D';
    START_END_CHARS = arrayOfChar;
    ALT_START_END_CHARS = new char[] { 'T', 'N', '*', 'E' };
    CHARS_WHICH_ARE_TEN_LENGTH_EACH_AFTER_DECODED = new char[] { '/', ':', '+', '.' };
    DEFAULT_GUARD = arrayOfChar[0];
  }
  
  public boolean[] encode(String paramString) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual length : ()I
    //   4: iconst_2
    //   5: if_icmpge -> 42
    //   8: new java/lang/StringBuilder
    //   11: dup
    //   12: invokespecial <init> : ()V
    //   15: astore #13
    //   17: getstatic com/google/zxing/oned/CodaBarWriter.DEFAULT_GUARD : C
    //   20: istore_2
    //   21: aload #13
    //   23: iload_2
    //   24: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   27: aload_1
    //   28: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   31: iload_2
    //   32: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   35: invokevirtual toString : ()Ljava/lang/String;
    //   38: astore_1
    //   39: goto -> 222
    //   42: aload_1
    //   43: iconst_0
    //   44: invokevirtual charAt : (I)C
    //   47: invokestatic toUpperCase : (C)C
    //   50: istore_3
    //   51: aload_1
    //   52: aload_1
    //   53: invokevirtual length : ()I
    //   56: iconst_1
    //   57: isub
    //   58: invokevirtual charAt : (I)C
    //   61: invokestatic toUpperCase : (C)C
    //   64: istore_2
    //   65: getstatic com/google/zxing/oned/CodaBarWriter.START_END_CHARS : [C
    //   68: astore #13
    //   70: aload #13
    //   72: iload_3
    //   73: invokestatic arrayContains : ([CC)Z
    //   76: istore #12
    //   78: aload #13
    //   80: iload_2
    //   81: invokestatic arrayContains : ([CC)Z
    //   84: istore #11
    //   86: getstatic com/google/zxing/oned/CodaBarWriter.ALT_START_END_CHARS : [C
    //   89: astore #13
    //   91: aload #13
    //   93: iload_3
    //   94: invokestatic arrayContains : ([CC)Z
    //   97: istore #10
    //   99: aload #13
    //   101: iload_2
    //   102: invokestatic arrayContains : ([CC)Z
    //   105: istore #9
    //   107: iload #12
    //   109: ifeq -> 144
    //   112: iload #11
    //   114: ifeq -> 120
    //   117: goto -> 222
    //   120: new java/lang/IllegalArgumentException
    //   123: dup
    //   124: new java/lang/StringBuilder
    //   127: dup
    //   128: ldc 'Invalid start/end guards: '
    //   130: invokespecial <init> : (Ljava/lang/String;)V
    //   133: aload_1
    //   134: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   137: invokevirtual toString : ()Ljava/lang/String;
    //   140: invokespecial <init> : (Ljava/lang/String;)V
    //   143: athrow
    //   144: iload #10
    //   146: ifeq -> 181
    //   149: iload #9
    //   151: ifeq -> 157
    //   154: goto -> 222
    //   157: new java/lang/IllegalArgumentException
    //   160: dup
    //   161: new java/lang/StringBuilder
    //   164: dup
    //   165: ldc 'Invalid start/end guards: '
    //   167: invokespecial <init> : (Ljava/lang/String;)V
    //   170: aload_1
    //   171: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   174: invokevirtual toString : ()Ljava/lang/String;
    //   177: invokespecial <init> : (Ljava/lang/String;)V
    //   180: athrow
    //   181: iload #11
    //   183: ifne -> 612
    //   186: iload #9
    //   188: ifne -> 612
    //   191: new java/lang/StringBuilder
    //   194: dup
    //   195: invokespecial <init> : ()V
    //   198: astore #13
    //   200: getstatic com/google/zxing/oned/CodaBarWriter.DEFAULT_GUARD : C
    //   203: istore_2
    //   204: aload #13
    //   206: iload_2
    //   207: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   210: aload_1
    //   211: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   214: iload_2
    //   215: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   218: invokevirtual toString : ()Ljava/lang/String;
    //   221: astore_1
    //   222: bipush #20
    //   224: istore #4
    //   226: iconst_1
    //   227: istore #5
    //   229: iload #5
    //   231: aload_1
    //   232: invokevirtual length : ()I
    //   235: iconst_1
    //   236: isub
    //   237: if_icmpge -> 341
    //   240: aload_1
    //   241: iload #5
    //   243: invokevirtual charAt : (I)C
    //   246: invokestatic isDigit : (C)Z
    //   249: ifne -> 332
    //   252: aload_1
    //   253: iload #5
    //   255: invokevirtual charAt : (I)C
    //   258: bipush #45
    //   260: if_icmpeq -> 332
    //   263: aload_1
    //   264: iload #5
    //   266: invokevirtual charAt : (I)C
    //   269: bipush #36
    //   271: if_icmpne -> 277
    //   274: goto -> 332
    //   277: getstatic com/google/zxing/oned/CodaBarWriter.CHARS_WHICH_ARE_TEN_LENGTH_EACH_AFTER_DECODED : [C
    //   280: aload_1
    //   281: iload #5
    //   283: invokevirtual charAt : (I)C
    //   286: invokestatic arrayContains : ([CC)Z
    //   289: ifeq -> 298
    //   292: iinc #4, 10
    //   295: goto -> 335
    //   298: new java/lang/IllegalArgumentException
    //   301: dup
    //   302: new java/lang/StringBuilder
    //   305: dup
    //   306: ldc 'Cannot encode : ''
    //   308: invokespecial <init> : (Ljava/lang/String;)V
    //   311: aload_1
    //   312: iload #5
    //   314: invokevirtual charAt : (I)C
    //   317: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   320: bipush #39
    //   322: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   325: invokevirtual toString : ()Ljava/lang/String;
    //   328: invokespecial <init> : (Ljava/lang/String;)V
    //   331: athrow
    //   332: iinc #4, 9
    //   335: iinc #5, 1
    //   338: goto -> 229
    //   341: iload #4
    //   343: aload_1
    //   344: invokevirtual length : ()I
    //   347: iconst_1
    //   348: isub
    //   349: iadd
    //   350: newarray boolean
    //   352: astore #13
    //   354: iconst_0
    //   355: istore #6
    //   357: iconst_0
    //   358: istore #5
    //   360: iload #6
    //   362: aload_1
    //   363: invokevirtual length : ()I
    //   366: if_icmpge -> 609
    //   369: aload_1
    //   370: iload #6
    //   372: invokevirtual charAt : (I)C
    //   375: invokestatic toUpperCase : (C)C
    //   378: istore #7
    //   380: iload #6
    //   382: ifeq -> 400
    //   385: iload #7
    //   387: istore #4
    //   389: iload #6
    //   391: aload_1
    //   392: invokevirtual length : ()I
    //   395: iconst_1
    //   396: isub
    //   397: if_icmpne -> 460
    //   400: iload #7
    //   402: bipush #42
    //   404: if_icmpeq -> 456
    //   407: iload #7
    //   409: bipush #69
    //   411: if_icmpeq -> 449
    //   414: iload #7
    //   416: bipush #78
    //   418: if_icmpeq -> 442
    //   421: iload #7
    //   423: bipush #84
    //   425: if_icmpeq -> 435
    //   428: iload #7
    //   430: istore #4
    //   432: goto -> 460
    //   435: bipush #65
    //   437: istore #4
    //   439: goto -> 460
    //   442: bipush #66
    //   444: istore #4
    //   446: goto -> 460
    //   449: bipush #68
    //   451: istore #4
    //   453: goto -> 460
    //   456: bipush #67
    //   458: istore #4
    //   460: iconst_0
    //   461: istore #7
    //   463: iload #7
    //   465: getstatic com/google/zxing/oned/CodaBarReader.ALPHABET : [C
    //   468: arraylength
    //   469: if_icmpge -> 500
    //   472: iload #4
    //   474: getstatic com/google/zxing/oned/CodaBarReader.ALPHABET : [C
    //   477: iload #7
    //   479: caload
    //   480: if_icmpne -> 494
    //   483: getstatic com/google/zxing/oned/CodaBarReader.CHARACTER_ENCODINGS : [I
    //   486: iload #7
    //   488: iaload
    //   489: istore #7
    //   491: goto -> 503
    //   494: iinc #7, 1
    //   497: goto -> 463
    //   500: iconst_0
    //   501: istore #7
    //   503: iconst_0
    //   504: istore #8
    //   506: iconst_0
    //   507: istore #4
    //   509: iconst_1
    //   510: istore #9
    //   512: iload #8
    //   514: bipush #7
    //   516: if_icmpge -> 572
    //   519: aload #13
    //   521: iload #5
    //   523: iload #9
    //   525: bastore
    //   526: iinc #5, 1
    //   529: iload #7
    //   531: bipush #6
    //   533: iload #8
    //   535: isub
    //   536: ishr
    //   537: iconst_1
    //   538: iand
    //   539: ifeq -> 557
    //   542: iload #4
    //   544: iconst_1
    //   545: if_icmpne -> 551
    //   548: goto -> 557
    //   551: iinc #4, 1
    //   554: goto -> 512
    //   557: iload #9
    //   559: iconst_1
    //   560: ixor
    //   561: istore #9
    //   563: iinc #8, 1
    //   566: iconst_0
    //   567: istore #4
    //   569: goto -> 512
    //   572: iload #5
    //   574: istore #4
    //   576: iload #6
    //   578: aload_1
    //   579: invokevirtual length : ()I
    //   582: iconst_1
    //   583: isub
    //   584: if_icmpge -> 599
    //   587: aload #13
    //   589: iload #5
    //   591: iconst_0
    //   592: bastore
    //   593: iload #5
    //   595: iconst_1
    //   596: iadd
    //   597: istore #4
    //   599: iinc #6, 1
    //   602: iload #4
    //   604: istore #5
    //   606: goto -> 360
    //   609: aload #13
    //   611: areturn
    //   612: new java/lang/IllegalArgumentException
    //   615: dup
    //   616: new java/lang/StringBuilder
    //   619: dup
    //   620: ldc 'Invalid start/end guards: '
    //   622: invokespecial <init> : (Ljava/lang/String;)V
    //   625: aload_1
    //   626: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   629: invokevirtual toString : ()Ljava/lang/String;
    //   632: invokespecial <init> : (Ljava/lang/String;)V
    //   635: athrow
  }
  
  protected Collection<BarcodeFormat> getSupportedWriteFormats() {
    return Collections.singleton(BarcodeFormat.CODABAR);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\oned\CodaBarWriter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */