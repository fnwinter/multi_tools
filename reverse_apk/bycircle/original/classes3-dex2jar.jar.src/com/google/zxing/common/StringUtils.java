package com.google.zxing.common;

import com.google.zxing.DecodeHintType;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.nio.charset.UnsupportedCharsetException;
import java.util.Map;

public final class StringUtils {
  static {
    UnsupportedCharsetException unsupportedCharsetException2 = null;
    try {
      Charset charset1 = Charset.forName("SJIS");
    } catch (UnsupportedCharsetException null) {
      unsupportedCharsetException1 = null;
    } 
    SHIFT_JIS_CHARSET = (Charset)unsupportedCharsetException1;
    try {
      Charset charset1 = Charset.forName("GB2312");
    } catch (UnsupportedCharsetException null) {
      unsupportedCharsetException1 = null;
    } 
    GB2312_CHARSET = (Charset)unsupportedCharsetException1;
    try {
      Charset charset1 = Charset.forName("EUC_JP");
    } catch (UnsupportedCharsetException unsupportedCharsetException1) {
      unsupportedCharsetException1 = unsupportedCharsetException2;
    } 
    EUC_JP = (Charset)unsupportedCharsetException1;
    Charset charset = SHIFT_JIS_CHARSET;
    if ((charset != null && charset.equals(PLATFORM_DEFAULT_ENCODING)) || (unsupportedCharsetException1 != null && unsupportedCharsetException1.equals(PLATFORM_DEFAULT_ENCODING))) {
      bool = true;
    } else {
      bool = false;
    } 
    ASSUME_SHIFT_JIS = bool;
  }
  
  public static Charset guessCharset(byte[] paramArrayOfbyte, Map<DecodeHintType, ?> paramMap) {
    // Byte code:
    //   0: aload_1
    //   1: ifnull -> 32
    //   4: aload_1
    //   5: getstatic com/google/zxing/DecodeHintType.CHARACTER_SET : Lcom/google/zxing/DecodeHintType;
    //   8: invokeinterface containsKey : (Ljava/lang/Object;)Z
    //   13: ifeq -> 32
    //   16: aload_1
    //   17: getstatic com/google/zxing/DecodeHintType.CHARACTER_SET : Lcom/google/zxing/DecodeHintType;
    //   20: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   25: invokevirtual toString : ()Ljava/lang/String;
    //   28: invokestatic forName : (Ljava/lang/String;)Ljava/nio/charset/Charset;
    //   31: areturn
    //   32: aload_0
    //   33: arraylength
    //   34: istore_2
    //   35: iconst_1
    //   36: istore #25
    //   38: iconst_0
    //   39: istore #11
    //   41: iload_2
    //   42: iconst_2
    //   43: if_icmple -> 80
    //   46: aload_0
    //   47: iconst_0
    //   48: baload
    //   49: istore_2
    //   50: iload_2
    //   51: bipush #-2
    //   53: if_icmpne -> 63
    //   56: aload_0
    //   57: iconst_1
    //   58: baload
    //   59: iconst_m1
    //   60: if_icmpeq -> 76
    //   63: iload_2
    //   64: iconst_m1
    //   65: if_icmpne -> 80
    //   68: aload_0
    //   69: iconst_1
    //   70: baload
    //   71: bipush #-2
    //   73: if_icmpne -> 80
    //   76: getstatic java/nio/charset/StandardCharsets.UTF_16 : Ljava/nio/charset/Charset;
    //   79: areturn
    //   80: aload_0
    //   81: arraylength
    //   82: istore #15
    //   84: getstatic com/google/zxing/common/StringUtils.SHIFT_JIS_CHARSET : Ljava/nio/charset/Charset;
    //   87: ifnull -> 96
    //   90: iconst_1
    //   91: istore #10
    //   93: goto -> 99
    //   96: iconst_0
    //   97: istore #10
    //   99: aload_0
    //   100: arraylength
    //   101: iconst_3
    //   102: if_icmple -> 135
    //   105: aload_0
    //   106: iconst_0
    //   107: baload
    //   108: bipush #-17
    //   110: if_icmpne -> 135
    //   113: aload_0
    //   114: iconst_1
    //   115: baload
    //   116: bipush #-69
    //   118: if_icmpne -> 135
    //   121: aload_0
    //   122: iconst_2
    //   123: baload
    //   124: bipush #-65
    //   126: if_icmpne -> 135
    //   129: iconst_1
    //   130: istore #13
    //   132: goto -> 138
    //   135: iconst_0
    //   136: istore #13
    //   138: iconst_0
    //   139: istore #16
    //   141: iconst_0
    //   142: istore #14
    //   144: iload #14
    //   146: istore_3
    //   147: iload_3
    //   148: istore #7
    //   150: iload #7
    //   152: istore #8
    //   154: iload #8
    //   156: istore #9
    //   158: iload #9
    //   160: istore_2
    //   161: iload_2
    //   162: istore #4
    //   164: iload #4
    //   166: istore #5
    //   168: iload #5
    //   170: istore #6
    //   172: iload #6
    //   174: istore #17
    //   176: iconst_1
    //   177: istore #12
    //   179: iload #6
    //   181: istore #18
    //   183: iload #5
    //   185: istore #19
    //   187: iload_2
    //   188: istore #22
    //   190: iload #10
    //   192: istore #5
    //   194: iload #12
    //   196: istore #10
    //   198: iload #11
    //   200: istore #6
    //   202: iload #14
    //   204: iload #15
    //   206: if_icmpge -> 860
    //   209: iload #25
    //   211: ifne -> 224
    //   214: iload #5
    //   216: ifne -> 224
    //   219: iload #10
    //   221: ifeq -> 860
    //   224: aload_0
    //   225: iload #14
    //   227: baload
    //   228: istore #11
    //   230: iload #11
    //   232: sipush #255
    //   235: iand
    //   236: istore #28
    //   238: iload_3
    //   239: istore_2
    //   240: iload #10
    //   242: ifeq -> 282
    //   245: iload_3
    //   246: ifle -> 301
    //   249: iload #11
    //   251: sipush #128
    //   254: iand
    //   255: ifne -> 278
    //   258: iload_3
    //   259: istore_2
    //   260: iconst_0
    //   261: istore #20
    //   263: iload #8
    //   265: istore #21
    //   267: iload #9
    //   269: istore #23
    //   271: iload #22
    //   273: istore #24
    //   275: goto -> 426
    //   278: iload_3
    //   279: iconst_1
    //   280: isub
    //   281: istore_2
    //   282: iload #10
    //   284: istore #20
    //   286: iload #8
    //   288: istore #21
    //   290: iload #9
    //   292: istore #23
    //   294: iload #22
    //   296: istore #24
    //   298: goto -> 426
    //   301: iload #10
    //   303: istore #20
    //   305: iload_3
    //   306: istore_2
    //   307: iload #8
    //   309: istore #21
    //   311: iload #9
    //   313: istore #23
    //   315: iload #22
    //   317: istore #24
    //   319: iload #11
    //   321: sipush #128
    //   324: iand
    //   325: ifeq -> 426
    //   328: iload #11
    //   330: bipush #64
    //   332: iand
    //   333: ifne -> 341
    //   336: iload_3
    //   337: istore_2
    //   338: goto -> 260
    //   341: iload_3
    //   342: iconst_1
    //   343: iadd
    //   344: istore_2
    //   345: iload #11
    //   347: bipush #32
    //   349: iand
    //   350: ifne -> 375
    //   353: iinc #8, 1
    //   356: iload #10
    //   358: istore #20
    //   360: iload #8
    //   362: istore #21
    //   364: iload #9
    //   366: istore #23
    //   368: iload #22
    //   370: istore #24
    //   372: goto -> 426
    //   375: iload_3
    //   376: iconst_2
    //   377: iadd
    //   378: istore_2
    //   379: iload #11
    //   381: bipush #16
    //   383: iand
    //   384: ifne -> 393
    //   387: iinc #9, 1
    //   390: goto -> 356
    //   393: iinc #3, 3
    //   396: iload_3
    //   397: istore_2
    //   398: iload #11
    //   400: bipush #8
    //   402: iand
    //   403: ifne -> 260
    //   406: iload #22
    //   408: iconst_1
    //   409: iadd
    //   410: istore #24
    //   412: iload #9
    //   414: istore #23
    //   416: iload #8
    //   418: istore #21
    //   420: iload_3
    //   421: istore_2
    //   422: iload #10
    //   424: istore #20
    //   426: iload #25
    //   428: istore #9
    //   430: iload #19
    //   432: istore #26
    //   434: iload #25
    //   436: ifeq -> 522
    //   439: iload #28
    //   441: bipush #127
    //   443: if_icmple -> 464
    //   446: iload #28
    //   448: sipush #160
    //   451: if_icmpge -> 464
    //   454: iconst_0
    //   455: istore #9
    //   457: iload #19
    //   459: istore #26
    //   461: goto -> 522
    //   464: iload #25
    //   466: istore #9
    //   468: iload #19
    //   470: istore #26
    //   472: iload #28
    //   474: sipush #159
    //   477: if_icmple -> 522
    //   480: iload #28
    //   482: sipush #192
    //   485: if_icmplt -> 512
    //   488: iload #28
    //   490: sipush #215
    //   493: if_icmpeq -> 512
    //   496: iload #25
    //   498: istore #9
    //   500: iload #19
    //   502: istore #26
    //   504: iload #28
    //   506: sipush #247
    //   509: if_icmpne -> 522
    //   512: iload #19
    //   514: iconst_1
    //   515: iadd
    //   516: istore #26
    //   518: iload #25
    //   520: istore #9
    //   522: iload #16
    //   524: istore #10
    //   526: iload #6
    //   528: istore #27
    //   530: iload #5
    //   532: istore #22
    //   534: iload #7
    //   536: istore #8
    //   538: iload #4
    //   540: istore #19
    //   542: iload #18
    //   544: istore #11
    //   546: iload #17
    //   548: istore #12
    //   550: iload #5
    //   552: ifeq -> 800
    //   555: iload #7
    //   557: ifle -> 618
    //   560: iload #28
    //   562: bipush #64
    //   564: if_icmplt -> 773
    //   567: iload #28
    //   569: bipush #127
    //   571: if_icmpeq -> 773
    //   574: iload #28
    //   576: sipush #252
    //   579: if_icmple -> 585
    //   582: goto -> 773
    //   585: iload #7
    //   587: iconst_1
    //   588: isub
    //   589: istore #8
    //   591: iload #16
    //   593: istore #10
    //   595: iload #6
    //   597: istore #27
    //   599: iload #5
    //   601: istore #22
    //   603: iload #4
    //   605: istore #19
    //   607: iload #18
    //   609: istore #11
    //   611: iload #17
    //   613: istore #12
    //   615: goto -> 800
    //   618: iload #28
    //   620: sipush #128
    //   623: if_icmpeq -> 773
    //   626: iload #28
    //   628: sipush #160
    //   631: if_icmpeq -> 773
    //   634: iload #28
    //   636: sipush #239
    //   639: if_icmple -> 645
    //   642: goto -> 773
    //   645: iload #28
    //   647: sipush #160
    //   650: if_icmple -> 709
    //   653: iload #28
    //   655: sipush #224
    //   658: if_icmpge -> 709
    //   661: iload #16
    //   663: iconst_1
    //   664: iadd
    //   665: istore #10
    //   667: iload #17
    //   669: iconst_1
    //   670: iadd
    //   671: istore #12
    //   673: iload #12
    //   675: iload #4
    //   677: if_icmple -> 687
    //   680: iload #12
    //   682: istore #4
    //   684: goto -> 687
    //   687: iconst_0
    //   688: istore #11
    //   690: iload #6
    //   692: istore #27
    //   694: iload #5
    //   696: istore #22
    //   698: iload #7
    //   700: istore #8
    //   702: iload #4
    //   704: istore #19
    //   706: goto -> 800
    //   709: iload #28
    //   711: bipush #127
    //   713: if_icmple -> 742
    //   716: iinc #7, 1
    //   719: iload #18
    //   721: iconst_1
    //   722: iadd
    //   723: istore_3
    //   724: iload_3
    //   725: iload #6
    //   727: if_icmple -> 739
    //   730: iload_3
    //   731: istore #6
    //   733: iload #6
    //   735: istore_3
    //   736: goto -> 744
    //   739: goto -> 744
    //   742: iconst_0
    //   743: istore_3
    //   744: iconst_0
    //   745: istore #12
    //   747: iload #16
    //   749: istore #10
    //   751: iload #6
    //   753: istore #27
    //   755: iload #5
    //   757: istore #22
    //   759: iload #7
    //   761: istore #8
    //   763: iload #4
    //   765: istore #19
    //   767: iload_3
    //   768: istore #11
    //   770: goto -> 800
    //   773: iconst_0
    //   774: istore #22
    //   776: iload #17
    //   778: istore #12
    //   780: iload #18
    //   782: istore #11
    //   784: iload #4
    //   786: istore #19
    //   788: iload #7
    //   790: istore #8
    //   792: iload #6
    //   794: istore #27
    //   796: iload #16
    //   798: istore #10
    //   800: iinc #14, 1
    //   803: iload #10
    //   805: istore #16
    //   807: iload #9
    //   809: istore #25
    //   811: iload #27
    //   813: istore #6
    //   815: iload #20
    //   817: istore #10
    //   819: iload #22
    //   821: istore #5
    //   823: iload_2
    //   824: istore_3
    //   825: iload #8
    //   827: istore #7
    //   829: iload #21
    //   831: istore #8
    //   833: iload #23
    //   835: istore #9
    //   837: iload #24
    //   839: istore #22
    //   841: iload #19
    //   843: istore #4
    //   845: iload #26
    //   847: istore #19
    //   849: iload #11
    //   851: istore #18
    //   853: iload #12
    //   855: istore #17
    //   857: goto -> 202
    //   860: iload #10
    //   862: istore_2
    //   863: iload #10
    //   865: ifeq -> 877
    //   868: iload #10
    //   870: istore_2
    //   871: iload_3
    //   872: ifle -> 877
    //   875: iconst_0
    //   876: istore_2
    //   877: iload #5
    //   879: istore_3
    //   880: iload #5
    //   882: ifeq -> 895
    //   885: iload #5
    //   887: istore_3
    //   888: iload #7
    //   890: ifle -> 895
    //   893: iconst_0
    //   894: istore_3
    //   895: iload_2
    //   896: ifeq -> 919
    //   899: iload #13
    //   901: ifne -> 915
    //   904: iload #8
    //   906: iload #9
    //   908: iadd
    //   909: iload #22
    //   911: iadd
    //   912: ifle -> 919
    //   915: getstatic java/nio/charset/StandardCharsets.UTF_8 : Ljava/nio/charset/Charset;
    //   918: areturn
    //   919: iload_3
    //   920: ifeq -> 945
    //   923: getstatic com/google/zxing/common/StringUtils.ASSUME_SHIFT_JIS : Z
    //   926: ifne -> 941
    //   929: iload #4
    //   931: iconst_3
    //   932: if_icmpge -> 941
    //   935: iload #6
    //   937: iconst_3
    //   938: if_icmplt -> 945
    //   941: getstatic com/google/zxing/common/StringUtils.SHIFT_JIS_CHARSET : Ljava/nio/charset/Charset;
    //   944: areturn
    //   945: iload #25
    //   947: ifeq -> 989
    //   950: iload_3
    //   951: ifeq -> 989
    //   954: iload #4
    //   956: iconst_2
    //   957: if_icmpne -> 966
    //   960: iload #16
    //   962: iconst_2
    //   963: if_icmpeq -> 976
    //   966: iload #19
    //   968: bipush #10
    //   970: imul
    //   971: iload #15
    //   973: if_icmplt -> 983
    //   976: getstatic com/google/zxing/common/StringUtils.SHIFT_JIS_CHARSET : Ljava/nio/charset/Charset;
    //   979: astore_0
    //   980: goto -> 987
    //   983: getstatic java/nio/charset/StandardCharsets.ISO_8859_1 : Ljava/nio/charset/Charset;
    //   986: astore_0
    //   987: aload_0
    //   988: areturn
    //   989: iload #25
    //   991: ifeq -> 998
    //   994: getstatic java/nio/charset/StandardCharsets.ISO_8859_1 : Ljava/nio/charset/Charset;
    //   997: areturn
    //   998: iload_3
    //   999: ifeq -> 1006
    //   1002: getstatic com/google/zxing/common/StringUtils.SHIFT_JIS_CHARSET : Ljava/nio/charset/Charset;
    //   1005: areturn
    //   1006: iload_2
    //   1007: ifeq -> 1014
    //   1010: getstatic java/nio/charset/StandardCharsets.UTF_8 : Ljava/nio/charset/Charset;
    //   1013: areturn
    //   1014: getstatic com/google/zxing/common/StringUtils.PLATFORM_DEFAULT_ENCODING : Ljava/nio/charset/Charset;
    //   1017: areturn
  }
  
  public static String guessEncoding(byte[] paramArrayOfbyte, Map<DecodeHintType, ?> paramMap) {
    Charset charset = guessCharset(paramArrayOfbyte, paramMap);
    return charset.equals(SHIFT_JIS_CHARSET) ? "SJIS" : (charset.equals(StandardCharsets.UTF_8) ? "UTF8" : (charset.equals(StandardCharsets.ISO_8859_1) ? "ISO8859_1" : charset.name()));
  }
  
  static {
    boolean bool;
  }
  
  private static final boolean ASSUME_SHIFT_JIS;
  
  private static final Charset EUC_JP;
  
  public static final String GB2312 = "GB2312";
  
  public static final Charset GB2312_CHARSET;
  
  private static final Charset PLATFORM_DEFAULT_ENCODING = Charset.defaultCharset();
  
  public static final String SHIFT_JIS = "SJIS";
  
  public static final Charset SHIFT_JIS_CHARSET;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\common\StringUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */