package com.google.gson.internal.bind.util;

import java.text.ParseException;
import java.text.ParsePosition;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.Locale;
import java.util.TimeZone;

public class ISO8601Utils {
  private static final TimeZone TIMEZONE_UTC = TimeZone.getTimeZone("UTC");
  
  private static final String UTC_ID = "UTC";
  
  private static boolean checkOffset(String paramString, int paramInt, char paramChar) {
    boolean bool;
    if (paramInt < paramString.length() && paramString.charAt(paramInt) == paramChar) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static String format(Date paramDate) {
    return format(paramDate, false, TIMEZONE_UTC);
  }
  
  public static String format(Date paramDate, boolean paramBoolean) {
    return format(paramDate, paramBoolean, TIMEZONE_UTC);
  }
  
  public static String format(Date paramDate, boolean paramBoolean, TimeZone paramTimeZone) {
    String str;
    int i;
    GregorianCalendar gregorianCalendar = new GregorianCalendar(paramTimeZone, Locale.US);
    gregorianCalendar.setTime(paramDate);
    int j = "yyyy-MM-ddThh:mm:ss".length();
    if (paramBoolean) {
      i = ".sss".length();
    } else {
      i = 0;
    } 
    if (paramTimeZone.getRawOffset() == 0) {
      str = "Z";
    } else {
      str = "+hh:mm";
    } 
    StringBuilder stringBuilder = new StringBuilder(j + i + str.length());
    padInt(stringBuilder, gregorianCalendar.get(1), "yyyy".length());
    byte b = 45;
    stringBuilder.append('-');
    padInt(stringBuilder, gregorianCalendar.get(2) + 1, "MM".length());
    stringBuilder.append('-');
    padInt(stringBuilder, gregorianCalendar.get(5), "dd".length());
    stringBuilder.append('T');
    padInt(stringBuilder, gregorianCalendar.get(11), "hh".length());
    stringBuilder.append(':');
    padInt(stringBuilder, gregorianCalendar.get(12), "mm".length());
    stringBuilder.append(':');
    padInt(stringBuilder, gregorianCalendar.get(13), "ss".length());
    if (paramBoolean) {
      stringBuilder.append('.');
      padInt(stringBuilder, gregorianCalendar.get(14), "sss".length());
    } 
    j = paramTimeZone.getOffset(gregorianCalendar.getTimeInMillis());
    if (j != 0) {
      int k = j / 60000;
      i = Math.abs(k / 60);
      k = Math.abs(k % 60);
      if (j >= 0)
        b = 43; 
      stringBuilder.append(b);
      padInt(stringBuilder, i, "hh".length());
      stringBuilder.append(':');
      padInt(stringBuilder, k, "mm".length());
    } else {
      stringBuilder.append('Z');
    } 
    return stringBuilder.toString();
  }
  
  private static int indexOfNonDigit(String paramString, int paramInt) {
    while (paramInt < paramString.length()) {
      char c = paramString.charAt(paramInt);
      if (c < '0' || c > '9')
        return paramInt; 
      paramInt++;
    } 
    return paramString.length();
  }
  
  private static void padInt(StringBuilder paramStringBuilder, int paramInt1, int paramInt2) {
    String str = Integer.toString(paramInt1);
    for (paramInt1 = paramInt2 - str.length(); paramInt1 > 0; paramInt1--)
      paramStringBuilder.append('0'); 
    paramStringBuilder.append(str);
  }
  
  public static Date parse(String paramString, ParsePosition paramParsePosition) throws ParseException {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getIndex : ()I
    //   4: istore #5
    //   6: iload #5
    //   8: iconst_4
    //   9: iadd
    //   10: istore_3
    //   11: aload_0
    //   12: iload #5
    //   14: iload_3
    //   15: invokestatic parseInt : (Ljava/lang/String;II)I
    //   18: istore #10
    //   20: iload_3
    //   21: istore #4
    //   23: aload_0
    //   24: iload_3
    //   25: bipush #45
    //   27: invokestatic checkOffset : (Ljava/lang/String;IC)Z
    //   30: ifeq -> 39
    //   33: iload #5
    //   35: iconst_5
    //   36: iadd
    //   37: istore #4
    //   39: iload #4
    //   41: iconst_2
    //   42: iadd
    //   43: istore #5
    //   45: aload_0
    //   46: iload #4
    //   48: iload #5
    //   50: invokestatic parseInt : (Ljava/lang/String;II)I
    //   53: istore #11
    //   55: iload #5
    //   57: istore_3
    //   58: aload_0
    //   59: iload #5
    //   61: bipush #45
    //   63: invokestatic checkOffset : (Ljava/lang/String;IC)Z
    //   66: ifeq -> 74
    //   69: iload #4
    //   71: iconst_3
    //   72: iadd
    //   73: istore_3
    //   74: iload_3
    //   75: iconst_2
    //   76: iadd
    //   77: istore #5
    //   79: aload_0
    //   80: iload_3
    //   81: iload #5
    //   83: invokestatic parseInt : (Ljava/lang/String;II)I
    //   86: istore #12
    //   88: aload_0
    //   89: iload #5
    //   91: bipush #84
    //   93: invokestatic checkOffset : (Ljava/lang/String;IC)Z
    //   96: istore #13
    //   98: iload #13
    //   100: ifne -> 148
    //   103: aload_0
    //   104: invokevirtual length : ()I
    //   107: iload #5
    //   109: if_icmpgt -> 148
    //   112: new java/util/GregorianCalendar
    //   115: astore #14
    //   117: aload #14
    //   119: iload #10
    //   121: iload #11
    //   123: iconst_1
    //   124: isub
    //   125: iload #12
    //   127: invokespecial <init> : (III)V
    //   130: aload #14
    //   132: iconst_0
    //   133: invokevirtual setLenient : (Z)V
    //   136: aload_1
    //   137: iload #5
    //   139: invokevirtual setIndex : (I)V
    //   142: aload #14
    //   144: invokevirtual getTime : ()Ljava/util/Date;
    //   147: areturn
    //   148: iload #13
    //   150: ifeq -> 462
    //   153: iload_3
    //   154: iconst_5
    //   155: iadd
    //   156: istore #5
    //   158: aload_0
    //   159: iload_3
    //   160: iconst_3
    //   161: iadd
    //   162: iload #5
    //   164: invokestatic parseInt : (Ljava/lang/String;II)I
    //   167: istore #4
    //   169: iload #5
    //   171: istore #6
    //   173: aload_0
    //   174: iload #5
    //   176: bipush #58
    //   178: invokestatic checkOffset : (Ljava/lang/String;IC)Z
    //   181: ifeq -> 190
    //   184: iload_3
    //   185: bipush #6
    //   187: iadd
    //   188: istore #6
    //   190: iload #6
    //   192: iconst_2
    //   193: iadd
    //   194: istore #7
    //   196: aload_0
    //   197: iload #6
    //   199: iload #7
    //   201: invokestatic parseInt : (Ljava/lang/String;II)I
    //   204: istore #5
    //   206: iload #7
    //   208: istore_3
    //   209: aload_0
    //   210: iload #7
    //   212: bipush #58
    //   214: invokestatic checkOffset : (Ljava/lang/String;IC)Z
    //   217: ifeq -> 225
    //   220: iload #6
    //   222: iconst_3
    //   223: iadd
    //   224: istore_3
    //   225: aload_0
    //   226: invokevirtual length : ()I
    //   229: iload_3
    //   230: if_icmple -> 435
    //   233: aload_0
    //   234: iload_3
    //   235: invokevirtual charAt : (I)C
    //   238: istore #6
    //   240: iload #6
    //   242: bipush #90
    //   244: if_icmpeq -> 435
    //   247: iload #6
    //   249: bipush #43
    //   251: if_icmpeq -> 435
    //   254: iload #6
    //   256: bipush #45
    //   258: if_icmpeq -> 435
    //   261: iload_3
    //   262: iconst_2
    //   263: iadd
    //   264: istore #6
    //   266: aload_0
    //   267: iload_3
    //   268: iload #6
    //   270: invokestatic parseInt : (Ljava/lang/String;II)I
    //   273: istore #8
    //   275: iload #8
    //   277: istore #7
    //   279: iload #8
    //   281: bipush #59
    //   283: if_icmple -> 301
    //   286: iload #8
    //   288: istore #7
    //   290: iload #8
    //   292: bipush #63
    //   294: if_icmpge -> 301
    //   297: bipush #59
    //   299: istore #7
    //   301: aload_0
    //   302: iload #6
    //   304: bipush #46
    //   306: invokestatic checkOffset : (Ljava/lang/String;IC)Z
    //   309: ifeq -> 406
    //   312: iload_3
    //   313: iconst_3
    //   314: iadd
    //   315: istore #8
    //   317: aload_0
    //   318: iload_3
    //   319: iconst_4
    //   320: iadd
    //   321: invokestatic indexOfNonDigit : (Ljava/lang/String;I)I
    //   324: istore #6
    //   326: iload #6
    //   328: iload_3
    //   329: bipush #6
    //   331: iadd
    //   332: invokestatic min : (II)I
    //   335: istore #9
    //   337: aload_0
    //   338: iload #8
    //   340: iload #9
    //   342: invokestatic parseInt : (Ljava/lang/String;II)I
    //   345: istore_3
    //   346: iload #9
    //   348: iload #8
    //   350: isub
    //   351: istore #8
    //   353: iload #8
    //   355: iconst_1
    //   356: if_icmpeq -> 376
    //   359: iload #8
    //   361: iconst_2
    //   362: if_icmpeq -> 368
    //   365: goto -> 381
    //   368: iload_3
    //   369: bipush #10
    //   371: imul
    //   372: istore_3
    //   373: goto -> 381
    //   376: iload_3
    //   377: bipush #100
    //   379: imul
    //   380: istore_3
    //   381: iload #4
    //   383: istore #8
    //   385: iload #5
    //   387: istore #4
    //   389: iload_3
    //   390: istore #9
    //   392: iload #8
    //   394: istore_3
    //   395: iload #6
    //   397: istore #5
    //   399: iload #9
    //   401: istore #6
    //   403: goto -> 473
    //   406: iload #4
    //   408: istore_3
    //   409: iload #6
    //   411: istore #4
    //   413: iload #5
    //   415: istore #6
    //   417: iconst_0
    //   418: istore #8
    //   420: iload #4
    //   422: istore #5
    //   424: iload #6
    //   426: istore #4
    //   428: iload #8
    //   430: istore #6
    //   432: goto -> 473
    //   435: iload #5
    //   437: istore #6
    //   439: iconst_0
    //   440: istore #8
    //   442: iconst_0
    //   443: istore #7
    //   445: iload_3
    //   446: istore #5
    //   448: iload #4
    //   450: istore_3
    //   451: iload #6
    //   453: istore #4
    //   455: iload #8
    //   457: istore #6
    //   459: goto -> 473
    //   462: iconst_0
    //   463: istore_3
    //   464: iconst_0
    //   465: istore #4
    //   467: iconst_0
    //   468: istore #6
    //   470: iconst_0
    //   471: istore #7
    //   473: aload_0
    //   474: invokevirtual length : ()I
    //   477: iload #5
    //   479: if_icmple -> 855
    //   482: aload_0
    //   483: iload #5
    //   485: invokevirtual charAt : (I)C
    //   488: istore_2
    //   489: iload_2
    //   490: bipush #90
    //   492: if_icmpne -> 506
    //   495: getstatic com/google/gson/internal/bind/util/ISO8601Utils.TIMEZONE_UTC : Ljava/util/TimeZone;
    //   498: astore #14
    //   500: iinc #5, 1
    //   503: goto -> 764
    //   506: iload_2
    //   507: bipush #43
    //   509: if_icmpeq -> 560
    //   512: iload_2
    //   513: bipush #45
    //   515: if_icmpne -> 521
    //   518: goto -> 560
    //   521: new java/lang/IndexOutOfBoundsException
    //   524: astore #14
    //   526: new java/lang/StringBuilder
    //   529: astore #15
    //   531: aload #15
    //   533: ldc 'Invalid time zone indicator ''
    //   535: invokespecial <init> : (Ljava/lang/String;)V
    //   538: aload #14
    //   540: aload #15
    //   542: iload_2
    //   543: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   546: ldc '''
    //   548: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   551: invokevirtual toString : ()Ljava/lang/String;
    //   554: invokespecial <init> : (Ljava/lang/String;)V
    //   557: aload #14
    //   559: athrow
    //   560: aload_0
    //   561: iload #5
    //   563: invokevirtual substring : (I)Ljava/lang/String;
    //   566: astore #14
    //   568: aload #14
    //   570: invokevirtual length : ()I
    //   573: iconst_5
    //   574: if_icmplt -> 580
    //   577: goto -> 607
    //   580: new java/lang/StringBuilder
    //   583: astore #15
    //   585: aload #15
    //   587: invokespecial <init> : ()V
    //   590: aload #15
    //   592: aload #14
    //   594: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   597: ldc '00'
    //   599: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   602: invokevirtual toString : ()Ljava/lang/String;
    //   605: astore #14
    //   607: iload #5
    //   609: aload #14
    //   611: invokevirtual length : ()I
    //   614: iadd
    //   615: istore #5
    //   617: aload #14
    //   619: ldc '+0000'
    //   621: invokevirtual equals : (Ljava/lang/Object;)Z
    //   624: ifne -> 759
    //   627: aload #14
    //   629: ldc '+00:00'
    //   631: invokevirtual equals : (Ljava/lang/Object;)Z
    //   634: ifeq -> 640
    //   637: goto -> 759
    //   640: new java/lang/StringBuilder
    //   643: astore #15
    //   645: aload #15
    //   647: ldc 'GMT'
    //   649: invokespecial <init> : (Ljava/lang/String;)V
    //   652: aload #15
    //   654: aload #14
    //   656: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   659: invokevirtual toString : ()Ljava/lang/String;
    //   662: astore #15
    //   664: aload #15
    //   666: invokestatic getTimeZone : (Ljava/lang/String;)Ljava/util/TimeZone;
    //   669: astore #14
    //   671: aload #14
    //   673: invokevirtual getID : ()Ljava/lang/String;
    //   676: astore #16
    //   678: aload #16
    //   680: aload #15
    //   682: invokevirtual equals : (Ljava/lang/Object;)Z
    //   685: ifne -> 756
    //   688: aload #16
    //   690: ldc ':'
    //   692: ldc ''
    //   694: invokevirtual replace : (Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    //   697: aload #15
    //   699: invokevirtual equals : (Ljava/lang/Object;)Z
    //   702: ifeq -> 708
    //   705: goto -> 756
    //   708: new java/lang/IndexOutOfBoundsException
    //   711: astore #17
    //   713: new java/lang/StringBuilder
    //   716: astore #16
    //   718: aload #16
    //   720: ldc 'Mismatching time zone indicator: '
    //   722: invokespecial <init> : (Ljava/lang/String;)V
    //   725: aload #17
    //   727: aload #16
    //   729: aload #15
    //   731: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   734: ldc ' given, resolves to '
    //   736: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   739: aload #14
    //   741: invokevirtual getID : ()Ljava/lang/String;
    //   744: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   747: invokevirtual toString : ()Ljava/lang/String;
    //   750: invokespecial <init> : (Ljava/lang/String;)V
    //   753: aload #17
    //   755: athrow
    //   756: goto -> 764
    //   759: getstatic com/google/gson/internal/bind/util/ISO8601Utils.TIMEZONE_UTC : Ljava/util/TimeZone;
    //   762: astore #14
    //   764: new java/util/GregorianCalendar
    //   767: astore #15
    //   769: aload #15
    //   771: aload #14
    //   773: invokespecial <init> : (Ljava/util/TimeZone;)V
    //   776: aload #15
    //   778: iconst_0
    //   779: invokevirtual setLenient : (Z)V
    //   782: aload #15
    //   784: iconst_1
    //   785: iload #10
    //   787: invokevirtual set : (II)V
    //   790: aload #15
    //   792: iconst_2
    //   793: iload #11
    //   795: iconst_1
    //   796: isub
    //   797: invokevirtual set : (II)V
    //   800: aload #15
    //   802: iconst_5
    //   803: iload #12
    //   805: invokevirtual set : (II)V
    //   808: aload #15
    //   810: bipush #11
    //   812: iload_3
    //   813: invokevirtual set : (II)V
    //   816: aload #15
    //   818: bipush #12
    //   820: iload #4
    //   822: invokevirtual set : (II)V
    //   825: aload #15
    //   827: bipush #13
    //   829: iload #7
    //   831: invokevirtual set : (II)V
    //   834: aload #15
    //   836: bipush #14
    //   838: iload #6
    //   840: invokevirtual set : (II)V
    //   843: aload_1
    //   844: iload #5
    //   846: invokevirtual setIndex : (I)V
    //   849: aload #15
    //   851: invokevirtual getTime : ()Ljava/util/Date;
    //   854: areturn
    //   855: new java/lang/IllegalArgumentException
    //   858: astore #14
    //   860: aload #14
    //   862: ldc 'No time zone indicator'
    //   864: invokespecial <init> : (Ljava/lang/String;)V
    //   867: aload #14
    //   869: athrow
    //   870: astore #14
    //   872: goto -> 877
    //   875: astore #14
    //   877: aload_0
    //   878: ifnonnull -> 886
    //   881: aconst_null
    //   882: astore_0
    //   883: goto -> 908
    //   886: new java/lang/StringBuilder
    //   889: dup
    //   890: ldc '"'
    //   892: invokespecial <init> : (Ljava/lang/String;)V
    //   895: aload_0
    //   896: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   899: bipush #34
    //   901: invokevirtual append : (C)Ljava/lang/StringBuilder;
    //   904: invokevirtual toString : ()Ljava/lang/String;
    //   907: astore_0
    //   908: aload #14
    //   910: invokevirtual getMessage : ()Ljava/lang/String;
    //   913: astore #16
    //   915: aload #16
    //   917: ifnull -> 932
    //   920: aload #16
    //   922: astore #15
    //   924: aload #16
    //   926: invokevirtual isEmpty : ()Z
    //   929: ifeq -> 962
    //   932: new java/lang/StringBuilder
    //   935: dup
    //   936: ldc '('
    //   938: invokespecial <init> : (Ljava/lang/String;)V
    //   941: aload #14
    //   943: invokevirtual getClass : ()Ljava/lang/Class;
    //   946: invokevirtual getName : ()Ljava/lang/String;
    //   949: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   952: ldc ')'
    //   954: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   957: invokevirtual toString : ()Ljava/lang/String;
    //   960: astore #15
    //   962: new java/text/ParseException
    //   965: dup
    //   966: new java/lang/StringBuilder
    //   969: dup
    //   970: ldc 'Failed to parse date ['
    //   972: invokespecial <init> : (Ljava/lang/String;)V
    //   975: aload_0
    //   976: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   979: ldc ']: '
    //   981: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   984: aload #15
    //   986: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   989: invokevirtual toString : ()Ljava/lang/String;
    //   992: aload_1
    //   993: invokevirtual getIndex : ()I
    //   996: invokespecial <init> : (Ljava/lang/String;I)V
    //   999: astore_0
    //   1000: aload_0
    //   1001: aload #14
    //   1003: invokevirtual initCause : (Ljava/lang/Throwable;)Ljava/lang/Throwable;
    //   1006: pop
    //   1007: aload_0
    //   1008: athrow
    // Exception table:
    //   from	to	target	type
    //   0	6	875	java/lang/IndexOutOfBoundsException
    //   0	6	870	java/lang/IllegalArgumentException
    //   11	20	875	java/lang/IndexOutOfBoundsException
    //   11	20	870	java/lang/IllegalArgumentException
    //   23	33	875	java/lang/IndexOutOfBoundsException
    //   23	33	870	java/lang/IllegalArgumentException
    //   45	55	875	java/lang/IndexOutOfBoundsException
    //   45	55	870	java/lang/IllegalArgumentException
    //   58	69	875	java/lang/IndexOutOfBoundsException
    //   58	69	870	java/lang/IllegalArgumentException
    //   79	98	875	java/lang/IndexOutOfBoundsException
    //   79	98	870	java/lang/IllegalArgumentException
    //   103	148	875	java/lang/IndexOutOfBoundsException
    //   103	148	870	java/lang/IllegalArgumentException
    //   158	169	875	java/lang/IndexOutOfBoundsException
    //   158	169	870	java/lang/IllegalArgumentException
    //   173	184	875	java/lang/IndexOutOfBoundsException
    //   173	184	870	java/lang/IllegalArgumentException
    //   196	206	875	java/lang/IndexOutOfBoundsException
    //   196	206	870	java/lang/IllegalArgumentException
    //   209	220	875	java/lang/IndexOutOfBoundsException
    //   209	220	870	java/lang/IllegalArgumentException
    //   225	240	875	java/lang/IndexOutOfBoundsException
    //   225	240	870	java/lang/IllegalArgumentException
    //   266	275	875	java/lang/IndexOutOfBoundsException
    //   266	275	870	java/lang/IllegalArgumentException
    //   301	312	875	java/lang/IndexOutOfBoundsException
    //   301	312	870	java/lang/IllegalArgumentException
    //   317	346	875	java/lang/IndexOutOfBoundsException
    //   317	346	870	java/lang/IllegalArgumentException
    //   473	489	875	java/lang/IndexOutOfBoundsException
    //   473	489	870	java/lang/IllegalArgumentException
    //   495	500	875	java/lang/IndexOutOfBoundsException
    //   495	500	870	java/lang/IllegalArgumentException
    //   521	560	875	java/lang/IndexOutOfBoundsException
    //   521	560	870	java/lang/IllegalArgumentException
    //   560	577	875	java/lang/IndexOutOfBoundsException
    //   560	577	870	java/lang/IllegalArgumentException
    //   580	607	875	java/lang/IndexOutOfBoundsException
    //   580	607	870	java/lang/IllegalArgumentException
    //   607	637	875	java/lang/IndexOutOfBoundsException
    //   607	637	870	java/lang/IllegalArgumentException
    //   640	705	875	java/lang/IndexOutOfBoundsException
    //   640	705	870	java/lang/IllegalArgumentException
    //   708	756	875	java/lang/IndexOutOfBoundsException
    //   708	756	870	java/lang/IllegalArgumentException
    //   759	764	875	java/lang/IndexOutOfBoundsException
    //   759	764	870	java/lang/IllegalArgumentException
    //   764	855	875	java/lang/IndexOutOfBoundsException
    //   764	855	870	java/lang/IllegalArgumentException
    //   855	870	875	java/lang/IndexOutOfBoundsException
    //   855	870	870	java/lang/IllegalArgumentException
  }
  
  private static int parseInt(String paramString, int paramInt1, int paramInt2) throws NumberFormatException {
    if (paramInt1 >= 0 && paramInt2 <= paramString.length() && paramInt1 <= paramInt2) {
      int i;
      int j;
      if (paramInt1 < paramInt2) {
        i = paramInt1 + 1;
        j = Character.digit(paramString.charAt(paramInt1), 10);
        if (j >= 0) {
          j = -j;
        } else {
          throw new NumberFormatException("Invalid number: " + paramString.substring(paramInt1, paramInt2));
        } 
      } else {
        j = 0;
        i = paramInt1;
      } 
      while (i < paramInt2) {
        int k = Character.digit(paramString.charAt(i), 10);
        if (k >= 0) {
          j = j * 10 - k;
          i++;
          continue;
        } 
        throw new NumberFormatException("Invalid number: " + paramString.substring(paramInt1, paramInt2));
      } 
      return -j;
    } 
    throw new NumberFormatException(paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\gson\internal\bin\\util\ISO8601Utils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */