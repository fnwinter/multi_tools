package com.baidu.trace;

import android.content.Context;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiInfo;
import android.net.wifi.WifiManager;
import android.telephony.CellInfo;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import java.lang.reflect.Method;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Random;

public final class f {
  private static Method d;
  
  private static Method e;
  
  private static Method f;
  
  private static Class<?> g;
  
  private static char[] m = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.".toCharArray();
  
  private Context a = null;
  
  private TelephonyManager b = null;
  
  private a c = new a(this);
  
  private WifiManager h = null;
  
  private b i = null;
  
  private String j = null;
  
  private int k = 0;
  
  private String l = null;
  
  public f(Context paramContext) {
    paramContext = paramContext.getApplicationContext();
    this.a = paramContext;
    String str = paramContext.getPackageName();
    try {
      this.b = (TelephonyManager)this.a.getSystemService("phone");
    } catch (Exception exception) {}
    this.l = "&" + str + "&null";
    this.h = (WifiManager)this.a.getSystemService("wifi");
  }
  
  private a a(CellInfo paramCellInfo) {
    // Byte code:
    //   0: new com/baidu/trace/f$a
    //   3: dup
    //   4: aload_0
    //   5: invokespecial <init> : (Lcom/baidu/trace/f;)V
    //   8: astore #7
    //   10: aload_1
    //   11: instanceof android/telephony/CellInfoGsm
    //   14: istore #5
    //   16: iconst_1
    //   17: istore #4
    //   19: iload #5
    //   21: ifeq -> 122
    //   24: aload_1
    //   25: checkcast android/telephony/CellInfoGsm
    //   28: astore #8
    //   30: aload #8
    //   32: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityGsm;
    //   35: astore #6
    //   37: aload #7
    //   39: aload #6
    //   41: invokevirtual getMcc : ()I
    //   44: invokestatic b : (I)I
    //   47: putfield c : I
    //   50: aload #7
    //   52: aload #6
    //   54: invokevirtual getMnc : ()I
    //   57: invokestatic b : (I)I
    //   60: putfield d : I
    //   63: aload #7
    //   65: aload #6
    //   67: invokevirtual getLac : ()I
    //   70: invokestatic b : (I)I
    //   73: putfield a : I
    //   76: aload #7
    //   78: aload #6
    //   80: invokevirtual getCid : ()I
    //   83: invokestatic b : (I)I
    //   86: i2l
    //   87: putfield b : J
    //   90: aload #7
    //   92: bipush #103
    //   94: putfield f : C
    //   97: aload #7
    //   99: aload #8
    //   101: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthGsm;
    //   104: invokevirtual getAsuLevel : ()I
    //   107: putfield e : I
    //   110: aload #7
    //   112: iconst_2
    //   113: putfield h : I
    //   116: iload #4
    //   118: istore_3
    //   119: goto -> 438
    //   122: aload_1
    //   123: instanceof android/telephony/CellInfoCdma
    //   126: ifeq -> 331
    //   129: aload_1
    //   130: checkcast android/telephony/CellInfoCdma
    //   133: astore #6
    //   135: aload #6
    //   137: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityCdma;
    //   140: astore #8
    //   142: aload #8
    //   144: invokevirtual getLatitude : ()I
    //   147: pop
    //   148: aload #8
    //   150: invokevirtual getLongitude : ()I
    //   153: pop
    //   154: aload #7
    //   156: aload #8
    //   158: invokevirtual getSystemId : ()I
    //   161: invokestatic b : (I)I
    //   164: putfield d : I
    //   167: aload #7
    //   169: aload #8
    //   171: invokevirtual getNetworkId : ()I
    //   174: invokestatic b : (I)I
    //   177: putfield a : I
    //   180: aload #7
    //   182: aload #8
    //   184: invokevirtual getBasestationId : ()I
    //   187: invokestatic b : (I)I
    //   190: i2l
    //   191: putfield b : J
    //   194: aload #7
    //   196: bipush #99
    //   198: putfield f : C
    //   201: aload #7
    //   203: aload #6
    //   205: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthCdma;
    //   208: invokevirtual getCdmaDbm : ()I
    //   211: putfield e : I
    //   214: aload #7
    //   216: iconst_1
    //   217: putfield h : I
    //   220: aload_0
    //   221: getfield c : Lcom/baidu/trace/f$a;
    //   224: astore #6
    //   226: aload #6
    //   228: ifnull -> 259
    //   231: aload #6
    //   233: getfield c : I
    //   236: ifle -> 259
    //   239: aload_0
    //   240: getfield c : Lcom/baidu/trace/f$a;
    //   243: getfield c : I
    //   246: istore_2
    //   247: aload #7
    //   249: iload_2
    //   250: putfield c : I
    //   253: iload #4
    //   255: istore_3
    //   256: goto -> 438
    //   259: iconst_m1
    //   260: istore_3
    //   261: aload_0
    //   262: getfield b : Landroid/telephony/TelephonyManager;
    //   265: invokevirtual getNetworkOperator : ()Ljava/lang/String;
    //   268: astore #6
    //   270: iload_3
    //   271: istore_2
    //   272: aload #6
    //   274: ifnull -> 321
    //   277: iload_3
    //   278: istore_2
    //   279: aload #6
    //   281: invokevirtual length : ()I
    //   284: ifle -> 321
    //   287: iload_3
    //   288: istore_2
    //   289: aload #6
    //   291: invokevirtual length : ()I
    //   294: iconst_3
    //   295: if_icmplt -> 321
    //   298: aload #6
    //   300: iconst_0
    //   301: iconst_3
    //   302: invokevirtual substring : (II)Ljava/lang/String;
    //   305: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   308: invokevirtual intValue : ()I
    //   311: istore_2
    //   312: iload_2
    //   313: ifge -> 321
    //   316: iload_3
    //   317: istore_2
    //   318: goto -> 321
    //   321: iload #4
    //   323: istore_3
    //   324: iload_2
    //   325: ifle -> 438
    //   328: goto -> 247
    //   331: aload_1
    //   332: instanceof android/telephony/CellInfoLte
    //   335: ifeq -> 436
    //   338: aload_1
    //   339: checkcast android/telephony/CellInfoLte
    //   342: astore #8
    //   344: aload #8
    //   346: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityLte;
    //   349: astore #6
    //   351: aload #7
    //   353: aload #6
    //   355: invokevirtual getMcc : ()I
    //   358: invokestatic b : (I)I
    //   361: putfield c : I
    //   364: aload #7
    //   366: aload #6
    //   368: invokevirtual getMnc : ()I
    //   371: invokestatic b : (I)I
    //   374: putfield d : I
    //   377: aload #7
    //   379: aload #6
    //   381: invokevirtual getTac : ()I
    //   384: invokestatic b : (I)I
    //   387: putfield a : I
    //   390: aload #7
    //   392: aload #6
    //   394: invokevirtual getCi : ()I
    //   397: invokestatic b : (I)I
    //   400: i2l
    //   401: putfield b : J
    //   404: aload #7
    //   406: bipush #103
    //   408: putfield f : C
    //   411: aload #7
    //   413: aload #8
    //   415: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthLte;
    //   418: invokevirtual getAsuLevel : ()I
    //   421: putfield e : I
    //   424: aload #7
    //   426: iconst_3
    //   427: putfield h : I
    //   430: iload #4
    //   432: istore_3
    //   433: goto -> 438
    //   436: iconst_0
    //   437: istore_3
    //   438: iload_3
    //   439: ifne -> 991
    //   442: aload_1
    //   443: instanceof android/telephony/CellInfoWcdma
    //   446: ifeq -> 542
    //   449: aload_1
    //   450: checkcast android/telephony/CellInfoWcdma
    //   453: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityWcdma;
    //   456: astore #6
    //   458: aload #7
    //   460: aload #6
    //   462: invokevirtual getMcc : ()I
    //   465: invokestatic b : (I)I
    //   468: putfield c : I
    //   471: aload #7
    //   473: aload #6
    //   475: invokevirtual getMnc : ()I
    //   478: invokestatic b : (I)I
    //   481: putfield d : I
    //   484: aload #7
    //   486: aload #6
    //   488: invokevirtual getLac : ()I
    //   491: invokestatic b : (I)I
    //   494: putfield a : I
    //   497: aload #7
    //   499: aload #6
    //   501: invokevirtual getCid : ()I
    //   504: invokestatic b : (I)I
    //   507: i2l
    //   508: putfield b : J
    //   511: aload #7
    //   513: bipush #103
    //   515: putfield f : C
    //   518: aload #7
    //   520: aload_1
    //   521: checkcast android/telephony/CellInfoWcdma
    //   524: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthWcdma;
    //   527: invokevirtual getAsuLevel : ()I
    //   530: putfield e : I
    //   533: aload #7
    //   535: iconst_4
    //   536: putfield h : I
    //   539: goto -> 991
    //   542: getstatic android/os/Build$VERSION.SDK_INT : I
    //   545: bipush #29
    //   547: if_icmplt -> 991
    //   550: aload_1
    //   551: instanceof android/telephony/CellInfoTdscdma
    //   554: ifeq -> 697
    //   557: aload_1
    //   558: checkcast android/telephony/CellInfoTdscdma
    //   561: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityTdscdma;
    //   564: astore #6
    //   566: aload #6
    //   568: invokevirtual getMccString : ()Ljava/lang/String;
    //   571: astore #8
    //   573: aload #8
    //   575: ifnull -> 594
    //   578: aload #7
    //   580: aload #6
    //   582: invokevirtual getMccString : ()Ljava/lang/String;
    //   585: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   588: invokevirtual intValue : ()I
    //   591: putfield c : I
    //   594: aload #6
    //   596: invokevirtual getMncString : ()Ljava/lang/String;
    //   599: astore #8
    //   601: aload #8
    //   603: ifnull -> 622
    //   606: aload #7
    //   608: aload #6
    //   610: invokevirtual getMncString : ()Ljava/lang/String;
    //   613: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   616: invokevirtual intValue : ()I
    //   619: putfield d : I
    //   622: aload #7
    //   624: aload #6
    //   626: invokevirtual getLac : ()I
    //   629: invokestatic b : (I)I
    //   632: putfield a : I
    //   635: aload #7
    //   637: aload #6
    //   639: invokevirtual getCid : ()I
    //   642: invokestatic b : (I)I
    //   645: i2l
    //   646: putfield b : J
    //   649: aload #7
    //   651: bipush #103
    //   653: putfield f : C
    //   656: aload #7
    //   658: aload_1
    //   659: checkcast android/telephony/CellInfoTdscdma
    //   662: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthTdscdma;
    //   665: invokevirtual getAsuLevel : ()I
    //   668: putfield e : I
    //   671: aload #7
    //   673: iconst_5
    //   674: putfield h : I
    //   677: getstatic android/os/Build$VERSION.SDK_INT : I
    //   680: bipush #28
    //   682: if_icmplt -> 991
    //   685: aload #7
    //   687: aload_1
    //   688: invokevirtual getCellConnectionStatus : ()I
    //   691: putfield g : I
    //   694: goto -> 991
    //   697: aload_1
    //   698: instanceof android/telephony/CellInfoNr
    //   701: istore #5
    //   703: iload #5
    //   705: ifeq -> 991
    //   708: aload_1
    //   709: checkcast android/telephony/CellInfoNr
    //   712: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentity;
    //   715: checkcast android/telephony/CellIdentityNr
    //   718: astore #6
    //   720: goto -> 733
    //   723: astore #6
    //   725: aload #6
    //   727: invokevirtual printStackTrace : ()V
    //   730: aconst_null
    //   731: astore #6
    //   733: aload #6
    //   735: ifnull -> 991
    //   738: aload #6
    //   740: invokevirtual getMccString : ()Ljava/lang/String;
    //   743: astore #8
    //   745: aload #8
    //   747: ifnull -> 766
    //   750: aload #7
    //   752: aload #6
    //   754: invokevirtual getMccString : ()Ljava/lang/String;
    //   757: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   760: invokevirtual intValue : ()I
    //   763: putfield c : I
    //   766: aload #6
    //   768: invokevirtual getMncString : ()Ljava/lang/String;
    //   771: astore #8
    //   773: aload #8
    //   775: ifnull -> 794
    //   778: aload #7
    //   780: aload #6
    //   782: invokevirtual getMncString : ()Ljava/lang/String;
    //   785: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   788: invokevirtual intValue : ()I
    //   791: putfield d : I
    //   794: aload #7
    //   796: aload #6
    //   798: invokevirtual getTac : ()I
    //   801: invokestatic b : (I)I
    //   804: putfield a : I
    //   807: aload #6
    //   809: invokevirtual getNci : ()J
    //   812: ldc2_w 9223372036854775807
    //   815: lcmp
    //   816: ifeq -> 829
    //   819: aload #7
    //   821: aload #6
    //   823: invokevirtual getNci : ()J
    //   826: putfield b : J
    //   829: aload #7
    //   831: bipush #103
    //   833: putfield f : C
    //   836: aload #7
    //   838: bipush #6
    //   840: putfield h : I
    //   843: getstatic android/os/Build$VERSION.SDK_INT : I
    //   846: bipush #28
    //   848: if_icmplt -> 860
    //   851: aload #7
    //   853: aload_1
    //   854: invokevirtual getCellConnectionStatus : ()I
    //   857: putfield g : I
    //   860: aload_1
    //   861: checkcast android/telephony/CellInfoNr
    //   864: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrength;
    //   867: checkcast android/telephony/CellSignalStrengthNr
    //   870: astore #6
    //   872: aload #7
    //   874: aload #6
    //   876: invokevirtual getAsuLevel : ()I
    //   879: putfield e : I
    //   882: aload #7
    //   884: getstatic java/util/Locale.US : Ljava/util/Locale;
    //   887: ldc_w '%d|%d|%d|%d|%d|%d|%d|%d'
    //   890: bipush #8
    //   892: anewarray java/lang/Object
    //   895: dup
    //   896: iconst_0
    //   897: aload #6
    //   899: invokevirtual getCsiRsrp : ()I
    //   902: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   905: aastore
    //   906: dup
    //   907: iconst_1
    //   908: aload #6
    //   910: invokevirtual getCsiRsrq : ()I
    //   913: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   916: aastore
    //   917: dup
    //   918: iconst_2
    //   919: aload #6
    //   921: invokevirtual getCsiSinr : ()I
    //   924: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   927: aastore
    //   928: dup
    //   929: iconst_3
    //   930: aload #6
    //   932: invokevirtual getDbm : ()I
    //   935: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   938: aastore
    //   939: dup
    //   940: iconst_4
    //   941: aload #6
    //   943: invokevirtual getLevel : ()I
    //   946: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   949: aastore
    //   950: dup
    //   951: iconst_5
    //   952: aload #6
    //   954: invokevirtual getSsRsrp : ()I
    //   957: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   960: aastore
    //   961: dup
    //   962: bipush #6
    //   964: aload #6
    //   966: invokevirtual getSsRsrq : ()I
    //   969: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   972: aastore
    //   973: dup
    //   974: bipush #7
    //   976: aload #6
    //   978: invokevirtual getSsSinr : ()I
    //   981: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   984: aastore
    //   985: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   988: putfield i : Ljava/lang/String;
    //   991: invokestatic elapsedRealtimeNanos : ()J
    //   994: pop2
    //   995: aload_1
    //   996: invokevirtual getTimeStamp : ()J
    //   999: pop2
    //   1000: invokestatic currentTimeMillis : ()J
    //   1003: pop2
    //   1004: goto -> 1012
    //   1007: astore_1
    //   1008: invokestatic currentTimeMillis : ()J
    //   1011: pop2
    //   1012: aload #7
    //   1014: areturn
    //   1015: astore #6
    //   1017: iload_3
    //   1018: istore_2
    //   1019: goto -> 321
    //   1022: astore #6
    //   1024: goto -> 991
    //   1027: astore #8
    //   1029: goto -> 594
    //   1032: astore #8
    //   1034: goto -> 622
    //   1037: astore #8
    //   1039: goto -> 766
    //   1042: astore #8
    //   1044: goto -> 794
    // Exception table:
    //   from	to	target	type
    //   261	270	1015	java/lang/Exception
    //   279	287	1015	java/lang/Exception
    //   289	312	1015	java/lang/Exception
    //   442	539	1022	java/lang/Exception
    //   542	573	1022	java/lang/Exception
    //   578	594	1027	finally
    //   594	601	1022	java/lang/Exception
    //   606	622	1032	finally
    //   622	694	1022	java/lang/Exception
    //   697	703	1022	java/lang/Exception
    //   708	720	723	finally
    //   725	730	1022	java/lang/Exception
    //   738	745	1022	java/lang/Exception
    //   750	766	1037	finally
    //   766	773	1022	java/lang/Exception
    //   778	794	1042	finally
    //   794	829	1022	java/lang/Exception
    //   829	860	1022	java/lang/Exception
    //   860	991	1022	java/lang/Exception
    //   991	1004	1007	java/lang/Error
  }
  
  private String a(int paramInt) {
    // Byte code:
    //   0: aload_0
    //   1: invokespecial b : ()Lcom/baidu/trace/f$a;
    //   4: astore #6
    //   6: aload #6
    //   8: ifnull -> 31
    //   11: aload #6
    //   13: invokevirtual a : ()Z
    //   16: ifne -> 22
    //   19: goto -> 31
    //   22: aload_0
    //   23: aload #6
    //   25: putfield c : Lcom/baidu/trace/f$a;
    //   28: goto -> 484
    //   31: aload_0
    //   32: getfield b : Landroid/telephony/TelephonyManager;
    //   35: invokevirtual getCellLocation : ()Landroid/telephony/CellLocation;
    //   38: astore #7
    //   40: aload #7
    //   42: ifnull -> 484
    //   45: aload_0
    //   46: getfield b : Landroid/telephony/TelephonyManager;
    //   49: ifnonnull -> 55
    //   52: goto -> 484
    //   55: new com/baidu/trace/f$a
    //   58: astore #6
    //   60: aload #6
    //   62: aload_0
    //   63: invokespecial <init> : (Lcom/baidu/trace/f;)V
    //   66: aload_0
    //   67: getfield b : Landroid/telephony/TelephonyManager;
    //   70: invokevirtual getNetworkOperator : ()Ljava/lang/String;
    //   73: astore #8
    //   75: aload #8
    //   77: ifnull -> 218
    //   80: aload #8
    //   82: invokevirtual length : ()I
    //   85: istore_1
    //   86: iload_1
    //   87: ifle -> 218
    //   90: aload #8
    //   92: invokevirtual length : ()I
    //   95: iconst_3
    //   96: if_icmplt -> 133
    //   99: aload #8
    //   101: iconst_0
    //   102: iconst_3
    //   103: invokevirtual substring : (II)Ljava/lang/String;
    //   106: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   109: invokevirtual intValue : ()I
    //   112: istore_2
    //   113: iload_2
    //   114: istore_1
    //   115: iload_2
    //   116: ifge -> 127
    //   119: aload_0
    //   120: getfield c : Lcom/baidu/trace/f$a;
    //   123: getfield c : I
    //   126: istore_1
    //   127: aload #6
    //   129: iload_1
    //   130: putfield c : I
    //   133: aload #8
    //   135: iconst_3
    //   136: invokevirtual substring : (I)Ljava/lang/String;
    //   139: astore #9
    //   141: aload #9
    //   143: ifnull -> 182
    //   146: aload #9
    //   148: invokevirtual toCharArray : ()[C
    //   151: astore #8
    //   153: iconst_0
    //   154: istore_1
    //   155: iload_1
    //   156: istore_2
    //   157: iload_1
    //   158: aload #8
    //   160: arraylength
    //   161: if_icmpge -> 184
    //   164: iload_1
    //   165: istore_2
    //   166: aload #8
    //   168: iload_1
    //   169: caload
    //   170: invokestatic isDigit : (C)Z
    //   173: ifeq -> 184
    //   176: iinc #1, 1
    //   179: goto -> 155
    //   182: iconst_0
    //   183: istore_2
    //   184: aload #9
    //   186: iconst_0
    //   187: iload_2
    //   188: invokevirtual substring : (II)Ljava/lang/String;
    //   191: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   194: invokevirtual intValue : ()I
    //   197: istore_2
    //   198: iload_2
    //   199: istore_1
    //   200: iload_2
    //   201: ifge -> 212
    //   204: aload_0
    //   205: getfield c : Lcom/baidu/trace/f$a;
    //   208: getfield d : I
    //   211: istore_1
    //   212: aload #6
    //   214: iload_1
    //   215: putfield d : I
    //   218: aload #7
    //   220: instanceof android/telephony/gsm/GsmCellLocation
    //   223: ifeq -> 263
    //   226: aload #6
    //   228: aload #7
    //   230: checkcast android/telephony/gsm/GsmCellLocation
    //   233: invokevirtual getLac : ()I
    //   236: putfield a : I
    //   239: aload #6
    //   241: aload #7
    //   243: checkcast android/telephony/gsm/GsmCellLocation
    //   246: invokevirtual getCid : ()I
    //   249: i2l
    //   250: putfield b : J
    //   253: aload #6
    //   255: bipush #103
    //   257: putfield f : C
    //   260: goto -> 470
    //   263: aload #7
    //   265: instanceof android/telephony/cdma/CdmaCellLocation
    //   268: ifeq -> 470
    //   271: aload #6
    //   273: bipush #119
    //   275: putfield f : C
    //   278: getstatic com/baidu/trace/f.g : Ljava/lang/Class;
    //   281: astore #8
    //   283: aload #8
    //   285: ifnonnull -> 360
    //   288: ldc_w 'android.telephony.cdma.CdmaCellLocation'
    //   291: invokestatic forName : (Ljava/lang/String;)Ljava/lang/Class;
    //   294: astore #8
    //   296: aload #8
    //   298: putstatic com/baidu/trace/f.g : Ljava/lang/Class;
    //   301: aload #8
    //   303: ldc_w 'getBaseStationId'
    //   306: iconst_0
    //   307: anewarray java/lang/Class
    //   310: invokevirtual getMethod : (Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    //   313: putstatic com/baidu/trace/f.d : Ljava/lang/reflect/Method;
    //   316: getstatic com/baidu/trace/f.g : Ljava/lang/Class;
    //   319: ldc_w 'getNetworkId'
    //   322: iconst_0
    //   323: anewarray java/lang/Class
    //   326: invokevirtual getMethod : (Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    //   329: putstatic com/baidu/trace/f.e : Ljava/lang/reflect/Method;
    //   332: getstatic com/baidu/trace/f.g : Ljava/lang/Class;
    //   335: ldc_w 'getSystemId'
    //   338: iconst_0
    //   339: anewarray java/lang/Class
    //   342: invokevirtual getMethod : (Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    //   345: putstatic com/baidu/trace/f.f : Ljava/lang/reflect/Method;
    //   348: goto -> 360
    //   351: astore #6
    //   353: aconst_null
    //   354: putstatic com/baidu/trace/f.g : Ljava/lang/Class;
    //   357: goto -> 484
    //   360: getstatic com/baidu/trace/f.g : Ljava/lang/Class;
    //   363: astore #8
    //   365: aload #8
    //   367: ifnull -> 470
    //   370: aload #8
    //   372: aload #7
    //   374: invokevirtual isInstance : (Ljava/lang/Object;)Z
    //   377: istore #5
    //   379: iload #5
    //   381: ifeq -> 470
    //   384: getstatic com/baidu/trace/f.f : Ljava/lang/reflect/Method;
    //   387: aload #7
    //   389: iconst_0
    //   390: anewarray java/lang/Object
    //   393: invokevirtual invoke : (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    //   396: checkcast java/lang/Integer
    //   399: invokevirtual intValue : ()I
    //   402: istore_2
    //   403: iload_2
    //   404: istore_1
    //   405: iload_2
    //   406: ifge -> 417
    //   409: aload_0
    //   410: getfield c : Lcom/baidu/trace/f$a;
    //   413: getfield d : I
    //   416: istore_1
    //   417: aload #6
    //   419: iload_1
    //   420: putfield d : I
    //   423: aload #6
    //   425: getstatic com/baidu/trace/f.d : Ljava/lang/reflect/Method;
    //   428: aload #7
    //   430: iconst_0
    //   431: anewarray java/lang/Object
    //   434: invokevirtual invoke : (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    //   437: checkcast java/lang/Integer
    //   440: invokevirtual intValue : ()I
    //   443: i2l
    //   444: putfield b : J
    //   447: aload #6
    //   449: getstatic com/baidu/trace/f.e : Ljava/lang/reflect/Method;
    //   452: aload #7
    //   454: iconst_0
    //   455: anewarray java/lang/Object
    //   458: invokevirtual invoke : (Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    //   461: checkcast java/lang/Integer
    //   464: invokevirtual intValue : ()I
    //   467: putfield a : I
    //   470: aload #6
    //   472: invokevirtual a : ()Z
    //   475: ifeq -> 484
    //   478: aload_0
    //   479: aload #6
    //   481: putfield c : Lcom/baidu/trace/f$a;
    //   484: aload_0
    //   485: getfield c : Lcom/baidu/trace/f$a;
    //   488: astore #6
    //   490: aload #6
    //   492: invokevirtual a : ()Z
    //   495: ifne -> 501
    //   498: goto -> 618
    //   501: new java/lang/StringBuffer
    //   504: astore #7
    //   506: aload #7
    //   508: sipush #128
    //   511: invokespecial <init> : (I)V
    //   514: aload #7
    //   516: aload #6
    //   518: getfield f : C
    //   521: invokevirtual append : (C)Ljava/lang/StringBuffer;
    //   524: pop
    //   525: aload #7
    //   527: ldc_w 'h'
    //   530: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   533: pop
    //   534: aload #6
    //   536: getfield c : I
    //   539: sipush #460
    //   542: if_icmpeq -> 556
    //   545: aload #7
    //   547: aload #6
    //   549: getfield c : I
    //   552: invokevirtual append : (I)Ljava/lang/StringBuffer;
    //   555: pop
    //   556: aload #7
    //   558: getstatic java/util/Locale.CHINA : Ljava/util/Locale;
    //   561: ldc_w 'h%xh%xh%x'
    //   564: iconst_3
    //   565: anewarray java/lang/Object
    //   568: dup
    //   569: iconst_0
    //   570: aload #6
    //   572: getfield d : I
    //   575: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   578: aastore
    //   579: dup
    //   580: iconst_1
    //   581: aload #6
    //   583: getfield a : I
    //   586: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   589: aastore
    //   590: dup
    //   591: iconst_2
    //   592: aload #6
    //   594: getfield b : J
    //   597: invokestatic valueOf : (J)Ljava/lang/Long;
    //   600: aastore
    //   601: invokestatic format : (Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    //   604: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   607: pop
    //   608: aload #7
    //   610: invokevirtual toString : ()Ljava/lang/String;
    //   613: astore #7
    //   615: goto -> 621
    //   618: aconst_null
    //   619: astore #7
    //   621: aload #7
    //   623: astore #6
    //   625: aload #7
    //   627: ifnonnull -> 635
    //   630: ldc_w 'Z'
    //   633: astore #6
    //   635: aload_0
    //   636: getfield i : Lcom/baidu/trace/f$b;
    //   639: astore #7
    //   641: aload #7
    //   643: ifnull -> 654
    //   646: aload #7
    //   648: invokestatic -$$Nest$mc : (Lcom/baidu/trace/f$b;)Z
    //   651: ifeq -> 678
    //   654: new com/baidu/trace/f$b
    //   657: astore #7
    //   659: aload #7
    //   661: aload_0
    //   662: aload_0
    //   663: getfield h : Landroid/net/wifi/WifiManager;
    //   666: invokevirtual getScanResults : ()Ljava/util/List;
    //   669: invokespecial <init> : (Lcom/baidu/trace/f;Ljava/util/List;)V
    //   672: aload_0
    //   673: aload #7
    //   675: putfield i : Lcom/baidu/trace/f$b;
    //   678: aload_0
    //   679: getfield i : Lcom/baidu/trace/f$b;
    //   682: bipush #15
    //   684: invokevirtual a : (I)Ljava/lang/String;
    //   687: astore #7
    //   689: aload_0
    //   690: getfield i : Lcom/baidu/trace/f$b;
    //   693: getfield a : Ljava/lang/String;
    //   696: astore #8
    //   698: goto -> 709
    //   701: astore #7
    //   703: aconst_null
    //   704: astore #7
    //   706: aconst_null
    //   707: astore #8
    //   709: aload #6
    //   711: astore #9
    //   713: aload #7
    //   715: ifnull -> 740
    //   718: new java/lang/StringBuilder
    //   721: dup
    //   722: invokespecial <init> : ()V
    //   725: aload #6
    //   727: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   730: aload #7
    //   732: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   735: invokevirtual toString : ()Ljava/lang/String;
    //   738: astore #9
    //   740: aload #9
    //   742: ldc_w 'Z'
    //   745: invokevirtual equals : (Ljava/lang/Object;)Z
    //   748: ifeq -> 753
    //   751: aconst_null
    //   752: areturn
    //   753: invokestatic currentTimeMillis : ()J
    //   756: lstore_3
    //   757: aload_0
    //   758: getfield l : Ljava/lang/String;
    //   761: astore #6
    //   763: new java/lang/StringBuilder
    //   766: dup
    //   767: invokespecial <init> : ()V
    //   770: aload #9
    //   772: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   775: ldc_w 't'
    //   778: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   781: lload_3
    //   782: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   785: aload #6
    //   787: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   790: ldc '&'
    //   792: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   795: aload #8
    //   797: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   800: invokevirtual toString : ()Ljava/lang/String;
    //   803: invokestatic a : (Ljava/lang/String;)Ljava/lang/String;
    //   806: areturn
    //   807: astore #6
    //   809: goto -> 618
    //   812: astore #8
    //   814: goto -> 218
    //   817: astore #6
    //   819: goto -> 484
    //   822: astore #8
    //   824: goto -> 706
    // Exception table:
    //   from	to	target	type
    //   0	6	807	java/lang/Exception
    //   11	19	807	java/lang/Exception
    //   22	28	807	java/lang/Exception
    //   31	40	807	java/lang/Exception
    //   45	52	807	java/lang/Exception
    //   55	75	807	java/lang/Exception
    //   80	86	807	java/lang/Exception
    //   90	113	812	java/lang/Exception
    //   119	127	812	java/lang/Exception
    //   127	133	812	java/lang/Exception
    //   133	141	812	java/lang/Exception
    //   146	153	812	java/lang/Exception
    //   157	164	812	java/lang/Exception
    //   166	176	812	java/lang/Exception
    //   184	198	812	java/lang/Exception
    //   204	212	812	java/lang/Exception
    //   212	218	812	java/lang/Exception
    //   218	260	807	java/lang/Exception
    //   263	283	807	java/lang/Exception
    //   288	348	351	java/lang/Exception
    //   353	357	807	java/lang/Exception
    //   360	365	807	java/lang/Exception
    //   370	379	807	java/lang/Exception
    //   384	403	817	java/lang/Exception
    //   409	417	817	java/lang/Exception
    //   417	470	817	java/lang/Exception
    //   470	484	807	java/lang/Exception
    //   484	498	807	java/lang/Exception
    //   501	556	807	java/lang/Exception
    //   556	615	807	java/lang/Exception
    //   635	641	701	java/lang/Exception
    //   646	654	701	java/lang/Exception
    //   654	678	701	java/lang/Exception
    //   678	689	701	java/lang/Exception
    //   689	698	822	java/lang/Exception
  }
  
  private static String a(String paramString) {
    if (paramString == null)
      return null; 
    byte[] arrayOfByte1 = paramString.getBytes();
    byte b1 = (byte)(new Random()).nextInt(255);
    byte b2 = (byte)(new Random()).nextInt(255);
    byte[] arrayOfByte2 = new byte[arrayOfByte1.length + 2];
    int i = arrayOfByte1.length;
    byte b4 = 0;
    byte b3;
    for (b3 = 0; b4 < i; b3++) {
      arrayOfByte2[b3] = (byte)(arrayOfByte1[b4] ^ b1);
      b4++;
    } 
    arrayOfByte2[b3] = b1;
    arrayOfByte2[b3 + 1] = b2;
    return a(arrayOfByte2);
  }
  
  private static String a(byte[] paramArrayOfbyte) {
    char[] arrayOfChar = new char[(paramArrayOfbyte.length + 2) / 3 << 2];
    byte b2 = 0;
    for (byte b1 = 0; b2 < paramArrayOfbyte.length; b1 += 4) {
      int j = (paramArrayOfbyte[b2] & 0xFF) << 8;
      int i = b2 + 1;
      int m = paramArrayOfbyte.length;
      int k = 1;
      if (i < m) {
        j |= paramArrayOfbyte[i] & 0xFF;
        i = 1;
      } else {
        i = 0;
      } 
      j <<= 8;
      m = b2 + 2;
      if (m < paramArrayOfbyte.length) {
        j |= paramArrayOfbyte[m] & 0xFF;
      } else {
        k = 0;
      } 
      char[] arrayOfChar1 = m;
      m = 64;
      if (k) {
        k = 63 - (j & 0x3F);
      } else {
        k = 64;
      } 
      arrayOfChar[b1 + 3] = arrayOfChar1[k];
      k = m;
      if (i != 0)
        k = 63 - (j >> 6 & 0x3F); 
      arrayOfChar[b1 + 2] = arrayOfChar1[k];
      arrayOfChar[b1 + 1] = arrayOfChar1[63 - (j >> 12 & 0x3F)];
      arrayOfChar[b1] = arrayOfChar1[63 - (j >> 18 & 0x3F)];
      b2 += 3;
    } 
    return new String(arrayOfChar);
  }
  
  private static int b(int paramInt) {
    int i = paramInt;
    if (paramInt == Integer.MAX_VALUE)
      i = -1; 
    return i;
  }
  
  private a b() {
    a a1;
    a a2 = null;
    try {
      List list = this.b.getAllCellInfo();
      a1 = a2;
      if (list != null) {
        a1 = a2;
        if (list.size() > 0) {
          Iterator<CellInfo> iterator = list.iterator();
          a1 = null;
          try {
            while (iterator.hasNext()) {
              CellInfo cellInfo = iterator.next();
              if (cellInfo.isRegistered()) {
                boolean bool;
                if (a1 != null) {
                  bool = true;
                } else {
                  bool = false;
                } 
                a a3 = a(cellInfo);
                if (a3 != null) {
                  String str;
                  if (!a3.a()) {
                    cellInfo = null;
                  } else {
                    a a4 = a3;
                    if (bool) {
                      a4 = a3;
                      if (a1 != null) {
                        StringBuffer stringBuffer = new StringBuffer();
                        this(128);
                        stringBuffer.append("&nw2=");
                        stringBuffer.append(a3.f);
                        stringBuffer.append(String.format(Locale.CHINA, "&cl2=%d|%d|%d|%d&cl_s2=%d&clp2=%d", new Object[] { Integer.valueOf(a3.c), Integer.valueOf(a3.d), Integer.valueOf(a3.a), Long.valueOf(a3.b), Integer.valueOf(a3.e), Integer.valueOf(a3.h) }));
                        if (a3.g != Integer.MAX_VALUE) {
                          stringBuffer.append("&cl_cs2=");
                          stringBuffer.append(a3.g);
                        } 
                        if (a3.i != null) {
                          stringBuffer.append("&clnrs2=");
                          str = a3.i;
                        } 
                        return a1;
                      } 
                    } 
                  } 
                  if (a1 == null)
                    String str1 = str; 
                } 
              } 
            } 
          } catch (Exception exception) {}
        } 
      } 
    } catch (Exception|NoSuchMethodError exception) {
      a1 = a2;
    } 
    return a1;
  }
  
  private boolean c() {
    this.j = null;
    boolean bool = false;
    this.k = 0;
    WifiInfo wifiInfo = this.h.getConnectionInfo();
    if (wifiInfo == null)
      return false; 
    try {
      String str2 = wifiInfo.getBSSID();
      String str1 = "";
      if (str2 != null)
        str1 = str2.replace(":", ""); 
      if (str1.length() != 12)
        return false; 
      str2 = new String();
      this(str1);
      this.j = str2;
      bool = true;
    } catch (Exception exception) {}
    return bool;
  }
  
  public final String a() {
    try {
      return a(15);
    } catch (Exception exception) {
      return null;
    } 
  }
  
  final class a {
    public int a = -1;
    
    public long b = -1L;
    
    public int c = -1;
    
    public int d = -1;
    
    public int e = -1;
    
    public char f = '0';
    
    public int g = Integer.MAX_VALUE;
    
    public int h = 0;
    
    public String i = null;
    
    public a(f this$0) {
      System.currentTimeMillis();
    }
    
    public final boolean a() {
      return (this.a >= 0 && this.b > 0L);
    }
  }
  
  public final class b {
    public String a = null;
    
    private List<ScanResult> b;
    
    private long c = 0L;
    
    private String d = null;
    
    private f e;
    
    public b(f this$0, List<ScanResult> param1List) {
      this.b = param1List;
      this.c = System.currentTimeMillis();
      b();
    }
    
    private int a() {
      List<ScanResult> list = this.b;
      return (list == null) ? 0 : list.size();
    }
    
    private void b() {
      if (a() <= 0)
        return; 
      int i = this.b.size() - 1;
      boolean bool = true;
      while (i > 0 && bool) {
        int j = 0;
        bool = false;
        while (j < i) {
          int m = ((ScanResult)this.b.get(j)).level;
          List<ScanResult> list = this.b;
          int k = j + 1;
          if (m < ((ScanResult)list.get(k)).level) {
            ScanResult scanResult = this.b.get(k);
            list = this.b;
            list.set(k, list.get(j));
            this.b.set(j, scanResult);
            bool = true;
          } 
          j = k;
        } 
        i--;
      } 
    }
    
    private boolean c() {
      long l = System.currentTimeMillis() - this.c;
      return (l < 0L || l > 500L);
    }
    
    public final String a(int param1Int) {
      int j;
      int k;
      int i1;
      String str;
      if (a() <= 0)
        return null; 
      boolean bool = f.-$$Nest$mc(this.e);
      if (bool) {
        k = param1Int - 1;
        j = 0;
      } else {
        j = 1;
        k = param1Int;
      } 
      StringBuffer stringBuffer2 = new StringBuffer(512);
      StringBuffer stringBuffer1 = new StringBuffer(512);
      int m = this.b.size();
      byte b1 = 0;
      int i = 0;
      param1Int = 1;
      int n = j;
      while (true) {
        i1 = param1Int;
        if (b1 < m) {
          int i2;
          if (((ScanResult)this.b.get(b1)).level != 0) {
            String str1 = ((ScanResult)this.b.get(b1)).BSSID;
            i1 = ((ScanResult)this.b.get(b1)).level;
            String str2 = ((ScanResult)this.b.get(b1)).SSID;
            boolean bool1 = TextUtils.isEmpty(str2);
            str = ";";
            if (!bool1) {
              str = str2.replace("&", " ").replace(";", " ");
              str = str + ";";
            } 
            str1 = str1.replace(":", "");
            if (f.-$$Nest$fgetj(this.e) != null && str1.equals(f.-$$Nest$fgetj(this.e))) {
              f.-$$Nest$fputk(this.e, StrictMath.abs(i1));
              this.d = str;
              i1 = 1;
              i2 = param1Int;
            } else {
              j = i;
              if (i < k) {
                stringBuffer2.append("h");
                stringBuffer2.append(str1);
                stringBuffer2.append("m");
                stringBuffer2.append(StrictMath.abs(i1));
                stringBuffer1.append(str);
                j = i + 1;
                param1Int = 0;
              } 
              i1 = n;
              i = j;
              i2 = param1Int;
              if (j > k) {
                i1 = param1Int;
                if (n == 0) {
                  i1 = n;
                  i = j;
                  i2 = param1Int;
                } else {
                  break;
                } 
              } 
            } 
          } else {
            i2 = param1Int;
            i1 = n;
          } 
          b1++;
          n = i1;
          param1Int = i2;
          continue;
        } 
        break;
      } 
      if (bool) {
        this.a = this.d;
        str = f.-$$Nest$fgetj(this.e);
        param1Int = f.-$$Nest$fgetk(this.e);
        str = "h" + str + "km" + param1Int;
      } else {
        str = null;
      } 
      if (i1 == 0) {
        String str2 = this.a;
        if (str2 == null) {
          str1 = stringBuffer1.toString();
        } else {
          str1 = str1.toString();
          str1 = str2 + str1;
        } 
        this.a = str1;
        String str1 = stringBuffer2.toString();
        return str + str1;
      } 
      return str;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\f.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */