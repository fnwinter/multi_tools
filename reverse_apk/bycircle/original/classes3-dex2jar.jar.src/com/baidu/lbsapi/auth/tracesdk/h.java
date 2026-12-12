package com.baidu.lbsapi.auth.tracesdk;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.net.NetworkInfo;
import android.os.Build;
import java.io.UnsupportedEncodingException;
import java.net.InetSocketAddress;
import java.net.MalformedURLException;
import java.net.Proxy;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import javax.net.ssl.HttpsURLConnection;

public class h {
  private Context a;
  
  private String b = null;
  
  private HashMap c = null;
  
  private String d = null;
  
  public h(Context paramContext) {
    this.a = paramContext;
  }
  
  private String a(Context paramContext) {
    String str = "cmwap";
    try {
      String str1;
      NetworkCapabilities networkCapabilities;
      ConnectivityManager connectivityManager = (ConnectivityManager)paramContext.getSystemService("connectivity");
      if (connectivityManager == null)
        return null; 
      int i = Build.VERSION.SDK_INT;
      String str2 = "wifi";
      if (i >= 29) {
        networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
        str1 = str2;
        if (networkCapabilities != null) {
          boolean bool6 = networkCapabilities.hasTransport(1);
          boolean bool3 = networkCapabilities.hasTransport(0);
          boolean bool2 = networkCapabilities.hasTransport(3);
          boolean bool1 = networkCapabilities.hasTransport(6);
          boolean bool5 = networkCapabilities.hasTransport(4);
          boolean bool4 = networkCapabilities.hasTransport(5);
          if (bool6) {
            str1 = "WIFI";
          } else if (bool3) {
            str1 = "CELLULAR";
          } else if (bool2) {
            str1 = "ETHERNET";
          } else if (bool1) {
            str1 = "LoWPAN";
          } else if (bool5) {
            str1 = "VPN";
          } else {
            str1 = str2;
            if (bool4)
              str1 = "WifiAware"; 
          } 
        } 
        return str1;
      } 
      NetworkInfo networkInfo = str1.getActiveNetworkInfo();
      if (networkInfo == null || !networkInfo.isAvailable())
        return null; 
      null = networkInfo.getExtraInfo();
      if (null != null) {
        boolean bool = null.trim().toLowerCase().equals("cmwap");
        str2 = "ctwap";
        if (bool || null.trim().toLowerCase().equals("uniwap") || null.trim().toLowerCase().equals("3gwap") || null.trim().toLowerCase().equals("ctwap")) {
          String str3;
          bool = null.trim().toLowerCase().equals("ctwap");
          NetworkCapabilities networkCapabilities1 = networkCapabilities;
          if (bool)
            str3 = str2; 
          return str3;
        } 
      } 
      return "wifi";
    } catch (Exception exception) {
      if (a.a)
        exception.printStackTrace(); 
      return null;
    } 
  }
  
  private void a(HttpsURLConnection paramHttpsURLConnection) {
    // Byte code:
    //   0: new java/lang/StringBuilder
    //   3: dup
    //   4: ldc 'https Post start,url:'
    //   6: invokespecial <init> : (Ljava/lang/String;)V
    //   9: aload_0
    //   10: getfield b : Ljava/lang/String;
    //   13: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   16: invokevirtual toString : ()Ljava/lang/String;
    //   19: invokestatic a : (Ljava/lang/String;)V
    //   22: aload_0
    //   23: getfield c : Ljava/util/HashMap;
    //   26: ifnonnull -> 39
    //   29: aload_0
    //   30: ldc 'httpsPost request paramters is null.'
    //   32: invokestatic a : (Ljava/lang/String;)Ljava/lang/String;
    //   35: putfield d : Ljava/lang/String;
    //   38: return
    //   39: aconst_null
    //   40: astore #14
    //   42: aconst_null
    //   43: astore #12
    //   45: aconst_null
    //   46: astore #9
    //   48: aconst_null
    //   49: astore #13
    //   51: aconst_null
    //   52: astore #16
    //   54: aconst_null
    //   55: astore #15
    //   57: aconst_null
    //   58: astore #11
    //   60: iconst_0
    //   61: istore #6
    //   63: iconst_0
    //   64: istore #7
    //   66: iconst_0
    //   67: istore #8
    //   69: aload_1
    //   70: invokevirtual getOutputStream : ()Ljava/io/OutputStream;
    //   73: astore #10
    //   75: new java/io/BufferedWriter
    //   78: astore #9
    //   80: new java/io/OutputStreamWriter
    //   83: astore #13
    //   85: aload #13
    //   87: aload #10
    //   89: ldc 'UTF-8'
    //   91: invokespecial <init> : (Ljava/io/OutputStream;Ljava/lang/String;)V
    //   94: aload #9
    //   96: aload #13
    //   98: invokespecial <init> : (Ljava/io/Writer;)V
    //   101: aload #9
    //   103: aload_0
    //   104: getfield c : Ljava/util/HashMap;
    //   107: invokestatic b : (Ljava/util/HashMap;)Ljava/lang/String;
    //   110: invokevirtual write : (Ljava/lang/String;)V
    //   113: aload_0
    //   114: getfield c : Ljava/util/HashMap;
    //   117: invokestatic b : (Ljava/util/HashMap;)Ljava/lang/String;
    //   120: invokestatic a : (Ljava/lang/String;)V
    //   123: aload #9
    //   125: invokevirtual flush : ()V
    //   128: aload #9
    //   130: invokevirtual close : ()V
    //   133: aload_1
    //   134: invokevirtual connect : ()V
    //   137: aload_1
    //   138: invokevirtual getInputStream : ()Ljava/io/InputStream;
    //   141: astore #13
    //   143: aload_1
    //   144: invokevirtual getResponseCode : ()I
    //   147: istore_2
    //   148: aload #11
    //   150: astore #9
    //   152: sipush #200
    //   155: iload_2
    //   156: if_icmpne -> 253
    //   159: new java/io/BufferedReader
    //   162: astore #9
    //   164: new java/io/InputStreamReader
    //   167: astore #11
    //   169: aload #11
    //   171: aload #13
    //   173: ldc 'UTF-8'
    //   175: invokespecial <init> : (Ljava/io/InputStream;Ljava/lang/String;)V
    //   178: aload #9
    //   180: aload #11
    //   182: invokespecial <init> : (Ljava/io/Reader;)V
    //   185: new java/lang/StringBuffer
    //   188: astore #11
    //   190: aload #11
    //   192: invokespecial <init> : ()V
    //   195: aload #9
    //   197: invokevirtual read : ()I
    //   200: istore_3
    //   201: iload_3
    //   202: iconst_m1
    //   203: if_icmpeq -> 217
    //   206: aload #11
    //   208: iload_3
    //   209: i2c
    //   210: invokevirtual append : (C)Ljava/lang/StringBuffer;
    //   213: pop
    //   214: goto -> 195
    //   217: aload_0
    //   218: aload #11
    //   220: invokevirtual toString : ()Ljava/lang/String;
    //   223: putfield d : Ljava/lang/String;
    //   226: goto -> 253
    //   229: astore #11
    //   231: goto -> 320
    //   234: astore #12
    //   236: aload #9
    //   238: astore #11
    //   240: goto -> 338
    //   243: astore #11
    //   245: goto -> 317
    //   248: astore #12
    //   250: goto -> 335
    //   253: aload #13
    //   255: ifnull -> 289
    //   258: aload #9
    //   260: ifnull -> 289
    //   263: iload_2
    //   264: istore_3
    //   265: iload_2
    //   266: istore #5
    //   268: iload_2
    //   269: istore #4
    //   271: aload #9
    //   273: invokevirtual close : ()V
    //   276: iload_2
    //   277: istore_3
    //   278: iload_2
    //   279: istore #5
    //   281: iload_2
    //   282: istore #4
    //   284: aload #13
    //   286: invokevirtual close : ()V
    //   289: aload_1
    //   290: ifnull -> 305
    //   293: iload_2
    //   294: istore_3
    //   295: iload_2
    //   296: istore #5
    //   298: iload_2
    //   299: istore #4
    //   301: aload_1
    //   302: invokevirtual disconnect : ()V
    //   305: iconst_1
    //   306: istore_3
    //   307: iload_2
    //   308: istore #4
    //   310: goto -> 503
    //   313: astore #11
    //   315: iconst_m1
    //   316: istore_2
    //   317: aconst_null
    //   318: astore #9
    //   320: aload #13
    //   322: astore #12
    //   324: aload #9
    //   326: astore #13
    //   328: goto -> 568
    //   331: astore #12
    //   333: iconst_m1
    //   334: istore_2
    //   335: aconst_null
    //   336: astore #11
    //   338: aload #13
    //   340: astore #9
    //   342: goto -> 366
    //   345: astore #11
    //   347: iconst_m1
    //   348: istore_2
    //   349: aconst_null
    //   350: astore #13
    //   352: goto -> 568
    //   355: astore #12
    //   357: iconst_m1
    //   358: istore_2
    //   359: aconst_null
    //   360: astore #11
    //   362: aload #14
    //   364: astore #9
    //   366: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   369: ifeq -> 405
    //   372: aload #12
    //   374: invokevirtual printStackTrace : ()V
    //   377: new java/lang/StringBuilder
    //   380: astore #13
    //   382: aload #13
    //   384: ldc 'httpsPost parse failed;'
    //   386: invokespecial <init> : (Ljava/lang/String;)V
    //   389: aload #13
    //   391: aload #12
    //   393: invokevirtual getMessage : ()Ljava/lang/String;
    //   396: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   399: invokevirtual toString : ()Ljava/lang/String;
    //   402: invokestatic a : (Ljava/lang/String;)V
    //   405: new java/lang/StringBuilder
    //   408: astore #13
    //   410: aload #13
    //   412: ldc 'httpsPost failed,IOException:'
    //   414: invokespecial <init> : (Ljava/lang/String;)V
    //   417: aload_0
    //   418: bipush #-11
    //   420: aload #13
    //   422: aload #12
    //   424: invokevirtual getMessage : ()Ljava/lang/String;
    //   427: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   430: invokevirtual toString : ()Ljava/lang/String;
    //   433: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   436: putfield d : Ljava/lang/String;
    //   439: aload #9
    //   441: ifnull -> 475
    //   444: aload #11
    //   446: ifnull -> 475
    //   449: iload_2
    //   450: istore_3
    //   451: iload_2
    //   452: istore #5
    //   454: iload_2
    //   455: istore #4
    //   457: aload #11
    //   459: invokevirtual close : ()V
    //   462: iload_2
    //   463: istore_3
    //   464: iload_2
    //   465: istore #5
    //   467: iload_2
    //   468: istore #4
    //   470: aload #9
    //   472: invokevirtual close : ()V
    //   475: iload #8
    //   477: istore_3
    //   478: iload_2
    //   479: istore #4
    //   481: aload_1
    //   482: ifnull -> 503
    //   485: iload_2
    //   486: istore_3
    //   487: iload_2
    //   488: istore #5
    //   490: iload_2
    //   491: istore #4
    //   493: aload_1
    //   494: invokevirtual disconnect : ()V
    //   497: iload_2
    //   498: istore #4
    //   500: iload #8
    //   502: istore_3
    //   503: iload_3
    //   504: istore #5
    //   506: iload #4
    //   508: istore_2
    //   509: aload #10
    //   511: ifnull -> 1042
    //   514: aload #10
    //   516: invokevirtual close : ()V
    //   519: iload_3
    //   520: istore #5
    //   522: iload #4
    //   524: istore_2
    //   525: goto -> 1042
    //   528: astore_1
    //   529: iload_3
    //   530: istore #5
    //   532: iload #4
    //   534: istore_2
    //   535: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   538: ifeq -> 1042
    //   541: iload #4
    //   543: istore_2
    //   544: iload_3
    //   545: istore #5
    //   547: aload_1
    //   548: invokevirtual printStackTrace : ()V
    //   551: goto -> 1042
    //   554: astore #14
    //   556: aload #11
    //   558: astore #13
    //   560: aload #9
    //   562: astore #12
    //   564: aload #14
    //   566: astore #11
    //   568: aload #12
    //   570: ifnull -> 604
    //   573: aload #13
    //   575: ifnull -> 604
    //   578: iload_2
    //   579: istore_3
    //   580: iload_2
    //   581: istore #5
    //   583: iload_2
    //   584: istore #4
    //   586: aload #13
    //   588: invokevirtual close : ()V
    //   591: iload_2
    //   592: istore_3
    //   593: iload_2
    //   594: istore #5
    //   596: iload_2
    //   597: istore #4
    //   599: aload #12
    //   601: invokevirtual close : ()V
    //   604: aload_1
    //   605: ifnull -> 620
    //   608: iload_2
    //   609: istore_3
    //   610: iload_2
    //   611: istore #5
    //   613: iload_2
    //   614: istore #4
    //   616: aload_1
    //   617: invokevirtual disconnect : ()V
    //   620: iload_2
    //   621: istore_3
    //   622: iload_2
    //   623: istore #5
    //   625: iload_2
    //   626: istore #4
    //   628: aload #11
    //   630: athrow
    //   631: astore #9
    //   633: goto -> 664
    //   636: astore #9
    //   638: iload #5
    //   640: istore_3
    //   641: goto -> 678
    //   644: astore #9
    //   646: iload #4
    //   648: istore_3
    //   649: goto -> 692
    //   652: astore_1
    //   653: aload #10
    //   655: astore #9
    //   657: goto -> 1145
    //   660: astore #9
    //   662: iconst_m1
    //   663: istore_3
    //   664: aload #10
    //   666: astore_1
    //   667: aload #9
    //   669: astore #10
    //   671: goto -> 713
    //   674: astore #9
    //   676: iconst_m1
    //   677: istore_3
    //   678: aload #10
    //   680: astore_1
    //   681: aload #9
    //   683: astore #10
    //   685: goto -> 825
    //   688: astore #9
    //   690: iconst_m1
    //   691: istore_3
    //   692: aload #10
    //   694: astore_1
    //   695: aload #9
    //   697: astore #10
    //   699: goto -> 937
    //   702: astore_1
    //   703: goto -> 1145
    //   706: astore #10
    //   708: iconst_m1
    //   709: istore_3
    //   710: aload #13
    //   712: astore_1
    //   713: aload_1
    //   714: astore #9
    //   716: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   719: ifeq -> 730
    //   722: aload_1
    //   723: astore #9
    //   725: aload #10
    //   727: invokevirtual printStackTrace : ()V
    //   730: aload_1
    //   731: astore #9
    //   733: new java/lang/StringBuilder
    //   736: astore #11
    //   738: aload_1
    //   739: astore #9
    //   741: aload #11
    //   743: ldc 'httpsPost failed,Exception:'
    //   745: invokespecial <init> : (Ljava/lang/String;)V
    //   748: aload_1
    //   749: astore #9
    //   751: aload_0
    //   752: bipush #-11
    //   754: aload #11
    //   756: aload #10
    //   758: invokevirtual getMessage : ()Ljava/lang/String;
    //   761: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   764: invokevirtual toString : ()Ljava/lang/String;
    //   767: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   770: putfield d : Ljava/lang/String;
    //   773: iload #7
    //   775: istore #5
    //   777: iload_3
    //   778: istore_2
    //   779: aload_1
    //   780: ifnull -> 1042
    //   783: aload_1
    //   784: invokevirtual close : ()V
    //   787: iload #7
    //   789: istore #5
    //   791: iload_3
    //   792: istore_2
    //   793: goto -> 1042
    //   796: astore_1
    //   797: iload #7
    //   799: istore #5
    //   801: iload_3
    //   802: istore_2
    //   803: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   806: ifeq -> 1042
    //   809: iload #6
    //   811: istore #5
    //   813: iload_3
    //   814: istore_2
    //   815: goto -> 547
    //   818: astore #10
    //   820: iconst_m1
    //   821: istore_3
    //   822: aload #16
    //   824: astore_1
    //   825: aload_1
    //   826: astore #9
    //   828: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   831: ifeq -> 842
    //   834: aload_1
    //   835: astore #9
    //   837: aload #10
    //   839: invokevirtual printStackTrace : ()V
    //   842: aload_1
    //   843: astore #9
    //   845: new java/lang/StringBuilder
    //   848: astore #11
    //   850: aload_1
    //   851: astore #9
    //   853: aload #11
    //   855: ldc 'httpsPost failed,IOException:'
    //   857: invokespecial <init> : (Ljava/lang/String;)V
    //   860: aload_1
    //   861: astore #9
    //   863: aload_0
    //   864: bipush #-11
    //   866: aload #11
    //   868: aload #10
    //   870: invokevirtual getMessage : ()Ljava/lang/String;
    //   873: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   876: invokevirtual toString : ()Ljava/lang/String;
    //   879: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   882: putfield d : Ljava/lang/String;
    //   885: iload #7
    //   887: istore #5
    //   889: iload_3
    //   890: istore_2
    //   891: aload_1
    //   892: ifnull -> 1042
    //   895: aload_1
    //   896: invokevirtual close : ()V
    //   899: iload #7
    //   901: istore #5
    //   903: iload_3
    //   904: istore_2
    //   905: goto -> 1042
    //   908: astore_1
    //   909: iload #7
    //   911: istore #5
    //   913: iload_3
    //   914: istore_2
    //   915: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   918: ifeq -> 1042
    //   921: iload #6
    //   923: istore #5
    //   925: iload_3
    //   926: istore_2
    //   927: goto -> 547
    //   930: astore #10
    //   932: iconst_m1
    //   933: istore_3
    //   934: aload #15
    //   936: astore_1
    //   937: aload_1
    //   938: astore #9
    //   940: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   943: ifeq -> 954
    //   946: aload_1
    //   947: astore #9
    //   949: aload #10
    //   951: invokevirtual printStackTrace : ()V
    //   954: aload_1
    //   955: astore #9
    //   957: new java/lang/StringBuilder
    //   960: astore #11
    //   962: aload_1
    //   963: astore #9
    //   965: aload #11
    //   967: ldc 'httpsPost failed,MalformedURLException:'
    //   969: invokespecial <init> : (Ljava/lang/String;)V
    //   972: aload_1
    //   973: astore #9
    //   975: aload_0
    //   976: bipush #-11
    //   978: aload #11
    //   980: aload #10
    //   982: invokevirtual getMessage : ()Ljava/lang/String;
    //   985: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   988: invokevirtual toString : ()Ljava/lang/String;
    //   991: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   994: putfield d : Ljava/lang/String;
    //   997: iload #7
    //   999: istore #5
    //   1001: iload_3
    //   1002: istore_2
    //   1003: aload_1
    //   1004: ifnull -> 1042
    //   1007: aload_1
    //   1008: invokevirtual close : ()V
    //   1011: iload #7
    //   1013: istore #5
    //   1015: iload_3
    //   1016: istore_2
    //   1017: goto -> 1042
    //   1020: astore_1
    //   1021: iload #7
    //   1023: istore #5
    //   1025: iload_3
    //   1026: istore_2
    //   1027: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   1030: ifeq -> 1042
    //   1033: iload #6
    //   1035: istore #5
    //   1037: iload_3
    //   1038: istore_2
    //   1039: goto -> 547
    //   1042: iload #5
    //   1044: ifeq -> 1099
    //   1047: sipush #200
    //   1050: iload_2
    //   1051: if_icmpeq -> 1099
    //   1054: new java/lang/StringBuilder
    //   1057: dup
    //   1058: ldc 'httpsPost failed,statusCode:'
    //   1060: invokespecial <init> : (Ljava/lang/String;)V
    //   1063: iload_2
    //   1064: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1067: invokevirtual toString : ()Ljava/lang/String;
    //   1070: invokestatic a : (Ljava/lang/String;)V
    //   1073: aload_0
    //   1074: bipush #-11
    //   1076: new java/lang/StringBuilder
    //   1079: dup
    //   1080: ldc 'httpsPost failed,statusCode:'
    //   1082: invokespecial <init> : (Ljava/lang/String;)V
    //   1085: iload_2
    //   1086: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   1089: invokevirtual toString : ()Ljava/lang/String;
    //   1092: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   1095: putfield d : Ljava/lang/String;
    //   1098: return
    //   1099: aload_0
    //   1100: getfield d : Ljava/lang/String;
    //   1103: ifnonnull -> 1122
    //   1106: ldc 'httpsPost failed,mResult is null'
    //   1108: invokestatic a : (Ljava/lang/String;)V
    //   1111: aload_0
    //   1112: iconst_m1
    //   1113: ldc 'httpsPost failed,internal error'
    //   1115: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   1118: putfield d : Ljava/lang/String;
    //   1121: return
    //   1122: new java/lang/StringBuilder
    //   1125: dup
    //   1126: ldc 'httpsPost success end,parse result = '
    //   1128: invokespecial <init> : (Ljava/lang/String;)V
    //   1131: aload_0
    //   1132: getfield d : Ljava/lang/String;
    //   1135: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   1138: invokevirtual toString : ()Ljava/lang/String;
    //   1141: invokestatic a : (Ljava/lang/String;)V
    //   1144: return
    //   1145: aload #9
    //   1147: ifnull -> 1171
    //   1150: aload #9
    //   1152: invokevirtual close : ()V
    //   1155: goto -> 1171
    //   1158: astore #9
    //   1160: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   1163: ifeq -> 1171
    //   1166: aload #9
    //   1168: invokevirtual printStackTrace : ()V
    //   1171: aload_1
    //   1172: athrow
    // Exception table:
    //   from	to	target	type
    //   69	75	930	java/net/MalformedURLException
    //   69	75	818	java/io/IOException
    //   69	75	706	java/lang/Exception
    //   69	75	702	finally
    //   75	137	688	java/net/MalformedURLException
    //   75	137	674	java/io/IOException
    //   75	137	660	java/lang/Exception
    //   75	137	652	finally
    //   137	143	355	java/io/IOException
    //   137	143	345	finally
    //   143	148	331	java/io/IOException
    //   143	148	313	finally
    //   159	185	248	java/io/IOException
    //   159	185	243	finally
    //   185	195	234	java/io/IOException
    //   185	195	229	finally
    //   195	201	234	java/io/IOException
    //   195	201	229	finally
    //   206	214	234	java/io/IOException
    //   206	214	229	finally
    //   217	226	234	java/io/IOException
    //   217	226	229	finally
    //   271	276	644	java/net/MalformedURLException
    //   271	276	636	java/io/IOException
    //   271	276	631	java/lang/Exception
    //   271	276	652	finally
    //   284	289	644	java/net/MalformedURLException
    //   284	289	636	java/io/IOException
    //   284	289	631	java/lang/Exception
    //   284	289	652	finally
    //   301	305	644	java/net/MalformedURLException
    //   301	305	636	java/io/IOException
    //   301	305	631	java/lang/Exception
    //   301	305	652	finally
    //   366	405	554	finally
    //   405	439	554	finally
    //   457	462	644	java/net/MalformedURLException
    //   457	462	636	java/io/IOException
    //   457	462	631	java/lang/Exception
    //   457	462	652	finally
    //   470	475	644	java/net/MalformedURLException
    //   470	475	636	java/io/IOException
    //   470	475	631	java/lang/Exception
    //   470	475	652	finally
    //   493	497	644	java/net/MalformedURLException
    //   493	497	636	java/io/IOException
    //   493	497	631	java/lang/Exception
    //   493	497	652	finally
    //   514	519	528	java/io/IOException
    //   586	591	644	java/net/MalformedURLException
    //   586	591	636	java/io/IOException
    //   586	591	631	java/lang/Exception
    //   586	591	652	finally
    //   599	604	644	java/net/MalformedURLException
    //   599	604	636	java/io/IOException
    //   599	604	631	java/lang/Exception
    //   599	604	652	finally
    //   616	620	644	java/net/MalformedURLException
    //   616	620	636	java/io/IOException
    //   616	620	631	java/lang/Exception
    //   616	620	652	finally
    //   628	631	644	java/net/MalformedURLException
    //   628	631	636	java/io/IOException
    //   628	631	631	java/lang/Exception
    //   628	631	652	finally
    //   716	722	702	finally
    //   725	730	702	finally
    //   733	738	702	finally
    //   741	748	702	finally
    //   751	773	702	finally
    //   783	787	796	java/io/IOException
    //   828	834	702	finally
    //   837	842	702	finally
    //   845	850	702	finally
    //   853	860	702	finally
    //   863	885	702	finally
    //   895	899	908	java/io/IOException
    //   940	946	702	finally
    //   949	954	702	finally
    //   957	962	702	finally
    //   965	972	702	finally
    //   975	997	702	finally
    //   1007	1011	1020	java/io/IOException
    //   1150	1155	1158	java/io/IOException
  }
  
  private static String b(HashMap paramHashMap) throws UnsupportedEncodingException {
    StringBuilder stringBuilder = new StringBuilder();
    Iterator<Map.Entry> iterator = paramHashMap.entrySet().iterator();
    boolean bool = true;
    while (iterator.hasNext()) {
      Map.Entry entry = iterator.next();
      if (bool) {
        bool = false;
      } else {
        stringBuilder.append("&");
      } 
      stringBuilder.append(URLEncoder.encode((String)entry.getKey(), "UTF-8"));
      stringBuilder.append("=");
      stringBuilder.append(URLEncoder.encode((String)entry.getValue(), "UTF-8"));
    } 
    return stringBuilder.toString();
  }
  
  private HttpsURLConnection b() {
    String str;
    try {
      URLConnection uRLConnection;
      Proxy proxy;
      URL uRL = new URL();
      this(this.b);
      StringBuilder stringBuilder = new StringBuilder();
      this("https URL: ");
      a.a(stringBuilder.append(this.b).toString());
      String str1 = a(this.a);
      if (str1 == null || str1.equals("")) {
        a.c("Current network is not available.");
        this.d = ErrorMessage.a(-10, "Current network is not available.");
        return null;
      } 
      stringBuilder = new StringBuilder();
      this("checkNetwork = ");
      a.a(stringBuilder.append(str1).toString());
      if (str1.equals("cmwap")) {
        proxy = new Proxy();
        Proxy.Type type = Proxy.Type.HTTP;
        InetSocketAddress inetSocketAddress = new InetSocketAddress();
        this("10.0.0.172", 80);
        this(type, inetSocketAddress);
        uRLConnection = uRL.openConnection(proxy);
      } else if (proxy.equals("ctwap")) {
        Proxy proxy1 = new Proxy();
        Proxy.Type type = Proxy.Type.HTTP;
        InetSocketAddress inetSocketAddress = new InetSocketAddress();
        this("10.0.0.200", 80);
        this(type, inetSocketAddress);
        uRLConnection = uRLConnection.openConnection(proxy1);
      } else {
        uRLConnection = uRLConnection.openConnection();
      } 
      HttpsURLConnection httpsURLConnection = (HttpsURLConnection)uRLConnection;
      i i = new i();
      this(this);
      httpsURLConnection.setHostnameVerifier(i);
      httpsURLConnection.setDoInput(true);
      httpsURLConnection.setDoOutput(true);
      httpsURLConnection.setRequestMethod("POST");
      httpsURLConnection.setConnectTimeout(50000);
      httpsURLConnection.setReadTimeout(50000);
      return httpsURLConnection;
    } catch (MalformedURLException malformedURLException) {
    
    } catch (Exception exception) {
      if (a.a) {
        exception.printStackTrace();
        a.a(exception.getMessage());
      } 
      str = "Init httpsurlconnection failed.";
    } 
    this.d = ErrorMessage.a(-11, str);
    return null;
  }
  
  private HashMap c(HashMap paramHashMap) {
    HashMap<Object, Object> hashMap = new HashMap<>();
    Iterator<String> iterator = paramHashMap.keySet().iterator();
    while (iterator.hasNext()) {
      String str = ((String)iterator.next()).toString();
      hashMap.put(str, paramHashMap.get(str));
    } 
    return hashMap;
  }
  
  protected String a(HashMap paramHashMap) {
    paramHashMap = c(paramHashMap);
    this.c = paramHashMap;
    this.b = (String)paramHashMap.get("url");
    HttpsURLConnection httpsURLConnection = b();
    if (httpsURLConnection == null) {
      a.c("syncConnect failed,httpsURLConnection is null");
      return this.d;
    } 
    a(httpsURLConnection);
    return this.d;
  }
  
  protected boolean a() {
    a.a("checkNetwork start");
    try {
      NetworkCapabilities networkCapabilities;
      ConnectivityManager connectivityManager = (ConnectivityManager)this.a.getSystemService("connectivity");
      if (connectivityManager == null)
        return false; 
      if (Build.VERSION.SDK_INT >= 29) {
        networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
        return (networkCapabilities != null && networkCapabilities.hasCapability(12) && networkCapabilities.hasCapability(16));
      } 
      NetworkInfo networkInfo = networkCapabilities.getActiveNetworkInfo();
      if (networkInfo != null) {
        boolean bool = networkInfo.isAvailable();
        if (bool) {
          a.a("checkNetwork end");
          return true;
        } 
      } 
      return false;
    } catch (Exception exception) {
      if (a.a)
        exception.printStackTrace(); 
      return false;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\h.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */