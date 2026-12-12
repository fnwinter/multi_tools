package com.baidu.trace;

import android.content.Context;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import java.util.ArrayList;
import java.util.List;

public final class aa {
  protected static int a = 16;
  
  private WifiManager b;
  
  private List<ScanResult> c;
  
  private List<ScanResult> d;
  
  private long e;
  
  protected aa(Context paramContext) {
    this.b = (WifiManager)paramContext.getSystemService("wifi");
  }
  
  protected final void a(ArrayList<bo> paramArrayList) {
    // Byte code:
    //   0: aload_0
    //   1: getfield b : Landroid/net/wifi/WifiManager;
    //   4: astore #9
    //   6: aload #9
    //   8: ifnull -> 28
    //   11: aload #9
    //   13: invokevirtual startScan : ()Z
    //   16: pop
    //   17: aload_0
    //   18: aload_0
    //   19: getfield b : Landroid/net/wifi/WifiManager;
    //   22: invokevirtual getScanResults : ()Ljava/util/List;
    //   25: putfield c : Ljava/util/List;
    //   28: aload_0
    //   29: getfield c : Ljava/util/List;
    //   32: astore #9
    //   34: aload #9
    //   36: ifnull -> 209
    //   39: aload #9
    //   41: invokeinterface size : ()I
    //   46: ifgt -> 52
    //   49: goto -> 209
    //   52: aload_0
    //   53: getfield c : Ljava/util/List;
    //   56: invokeinterface size : ()I
    //   61: iconst_1
    //   62: isub
    //   63: istore_3
    //   64: iconst_1
    //   65: istore_2
    //   66: iload_3
    //   67: ifle -> 209
    //   70: iload_2
    //   71: ifeq -> 209
    //   74: iconst_0
    //   75: istore_2
    //   76: iconst_0
    //   77: istore #4
    //   79: iload #4
    //   81: iload_3
    //   82: if_icmpge -> 203
    //   85: aload_0
    //   86: getfield c : Ljava/util/List;
    //   89: iload #4
    //   91: invokeinterface get : (I)Ljava/lang/Object;
    //   96: checkcast android/net/wifi/ScanResult
    //   99: getfield level : I
    //   102: istore #6
    //   104: aload_0
    //   105: getfield c : Ljava/util/List;
    //   108: astore #9
    //   110: iload #4
    //   112: iconst_1
    //   113: iadd
    //   114: istore #5
    //   116: iload #6
    //   118: aload #9
    //   120: iload #5
    //   122: invokeinterface get : (I)Ljava/lang/Object;
    //   127: checkcast android/net/wifi/ScanResult
    //   130: getfield level : I
    //   133: if_icmpge -> 196
    //   136: aload_0
    //   137: getfield c : Ljava/util/List;
    //   140: iload #5
    //   142: invokeinterface get : (I)Ljava/lang/Object;
    //   147: checkcast android/net/wifi/ScanResult
    //   150: astore #9
    //   152: aload_0
    //   153: getfield c : Ljava/util/List;
    //   156: astore #10
    //   158: aload #10
    //   160: iload #5
    //   162: aload #10
    //   164: iload #4
    //   166: invokeinterface get : (I)Ljava/lang/Object;
    //   171: checkcast android/net/wifi/ScanResult
    //   174: invokeinterface set : (ILjava/lang/Object;)Ljava/lang/Object;
    //   179: pop
    //   180: aload_0
    //   181: getfield c : Ljava/util/List;
    //   184: iload #4
    //   186: aload #9
    //   188: invokeinterface set : (ILjava/lang/Object;)Ljava/lang/Object;
    //   193: pop
    //   194: iconst_1
    //   195: istore_2
    //   196: iload #5
    //   198: istore #4
    //   200: goto -> 79
    //   203: iinc #3, -1
    //   206: goto -> 66
    //   209: aload_0
    //   210: getfield c : Ljava/util/List;
    //   213: aload_0
    //   214: getfield d : Ljava/util/List;
    //   217: invokestatic a : (Ljava/util/List;Ljava/util/List;)Z
    //   220: ifeq -> 286
    //   223: invokestatic b : ()J
    //   226: aload_0
    //   227: getfield e : J
    //   230: lsub
    //   231: lstore #7
    //   233: lload #7
    //   235: lconst_0
    //   236: lcmp
    //   237: iflt -> 286
    //   240: lload #7
    //   242: ldc2_w 30
    //   245: lcmp
    //   246: ifle -> 252
    //   249: goto -> 286
    //   252: aload_0
    //   253: getfield c : Ljava/util/List;
    //   256: astore #9
    //   258: aload #9
    //   260: ifnull -> 275
    //   263: aload #9
    //   265: invokeinterface clear : ()V
    //   270: aload_0
    //   271: aconst_null
    //   272: putfield c : Ljava/util/List;
    //   275: aload_0
    //   276: aload_0
    //   277: getfield d : Ljava/util/List;
    //   280: putfield c : Ljava/util/List;
    //   283: goto -> 324
    //   286: aload_0
    //   287: getfield d : Ljava/util/List;
    //   290: astore #9
    //   292: aload #9
    //   294: ifnull -> 309
    //   297: aload #9
    //   299: invokeinterface clear : ()V
    //   304: aload_0
    //   305: aconst_null
    //   306: putfield d : Ljava/util/List;
    //   309: aload_0
    //   310: aload_0
    //   311: getfield c : Ljava/util/List;
    //   314: putfield d : Ljava/util/List;
    //   317: aload_0
    //   318: invokestatic b : ()J
    //   321: putfield e : J
    //   324: aload_0
    //   325: getfield c : Ljava/util/List;
    //   328: astore #9
    //   330: aload #9
    //   332: ifnonnull -> 336
    //   335: return
    //   336: getstatic com/baidu/trace/aa.a : I
    //   339: ifeq -> 362
    //   342: aload #9
    //   344: invokeinterface size : ()I
    //   349: istore_3
    //   350: getstatic com/baidu/trace/aa.a : I
    //   353: istore_2
    //   354: iload_3
    //   355: iload_2
    //   356: if_icmple -> 362
    //   359: goto -> 372
    //   362: aload_0
    //   363: getfield c : Ljava/util/List;
    //   366: invokeinterface size : ()I
    //   371: istore_2
    //   372: iconst_0
    //   373: istore_3
    //   374: iload_3
    //   375: iload_2
    //   376: if_icmpge -> 708
    //   379: new com/baidu/trace/bo
    //   382: dup
    //   383: invokespecial <init> : ()V
    //   386: astore #11
    //   388: aload #11
    //   390: aload_0
    //   391: getfield c : Ljava/util/List;
    //   394: iload_3
    //   395: invokeinterface get : (I)Ljava/lang/Object;
    //   400: checkcast android/net/wifi/ScanResult
    //   403: getfield BSSID : Ljava/lang/String;
    //   406: invokestatic b : (Ljava/lang/String;)[B
    //   409: putfield a : [B
    //   412: aload #11
    //   414: aload_0
    //   415: getfield c : Ljava/util/List;
    //   418: iload_3
    //   419: invokeinterface get : (I)Ljava/lang/Object;
    //   424: checkcast android/net/wifi/ScanResult
    //   427: getfield level : I
    //   430: invokestatic valueOf : (I)Ljava/lang/Integer;
    //   433: invokevirtual byteValue : ()B
    //   436: putfield b : B
    //   439: aload #11
    //   441: aload_0
    //   442: getfield c : Ljava/util/List;
    //   445: iload_3
    //   446: invokeinterface get : (I)Ljava/lang/Object;
    //   451: checkcast android/net/wifi/ScanResult
    //   454: getfield SSID : Ljava/lang/String;
    //   457: invokestatic a : (Ljava/lang/String;)[B
    //   460: putfield c : [B
    //   463: aload_0
    //   464: getfield c : Ljava/util/List;
    //   467: iload_3
    //   468: invokeinterface get : (I)Ljava/lang/Object;
    //   473: checkcast android/net/wifi/ScanResult
    //   476: getfield capabilities : Ljava/lang/String;
    //   479: astore #9
    //   481: aload #9
    //   483: ifnull -> 535
    //   486: aload #9
    //   488: ldc 'WPA'
    //   490: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   493: ifne -> 526
    //   496: aload #9
    //   498: ldc 'wpa'
    //   500: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   503: ifne -> 526
    //   506: aload #9
    //   508: ldc 'WEP'
    //   510: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   513: ifne -> 526
    //   516: aload #9
    //   518: ldc 'wep'
    //   520: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   523: ifeq -> 535
    //   526: aload #11
    //   528: iconst_1
    //   529: putfield d : B
    //   532: goto -> 541
    //   535: aload #11
    //   537: iconst_0
    //   538: putfield d : B
    //   541: aload_0
    //   542: getfield e : J
    //   545: lconst_0
    //   546: lcmp
    //   547: ifeq -> 554
    //   550: invokestatic b : ()J
    //   553: pop2
    //   554: aload_0
    //   555: getfield b : Landroid/net/wifi/WifiManager;
    //   558: astore #9
    //   560: aload #9
    //   562: ifnull -> 641
    //   565: aload #9
    //   567: invokevirtual getConnectionInfo : ()Landroid/net/wifi/WifiInfo;
    //   570: astore #9
    //   572: aload #9
    //   574: ifnull -> 641
    //   577: aload #9
    //   579: invokevirtual getSSID : ()Ljava/lang/String;
    //   582: astore #10
    //   584: aload #10
    //   586: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   589: ifeq -> 595
    //   592: goto -> 641
    //   595: aload #10
    //   597: astore #9
    //   599: aload #10
    //   601: ldc '"'
    //   603: invokevirtual startsWith : (Ljava/lang/String;)Z
    //   606: ifeq -> 644
    //   609: aload #10
    //   611: astore #9
    //   613: aload #10
    //   615: ldc '"'
    //   617: invokevirtual endsWith : (Ljava/lang/String;)Z
    //   620: ifeq -> 644
    //   623: aload #10
    //   625: iconst_1
    //   626: aload #10
    //   628: invokevirtual length : ()I
    //   631: iconst_1
    //   632: isub
    //   633: invokevirtual substring : (II)Ljava/lang/String;
    //   636: astore #9
    //   638: goto -> 644
    //   641: aconst_null
    //   642: astore #9
    //   644: aload_0
    //   645: getfield c : Ljava/util/List;
    //   648: iload_3
    //   649: invokeinterface get : (I)Ljava/lang/Object;
    //   654: checkcast android/net/wifi/ScanResult
    //   657: getfield SSID : Ljava/lang/String;
    //   660: astore #10
    //   662: aload #9
    //   664: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   667: ifne -> 689
    //   670: aload #9
    //   672: aload #10
    //   674: invokevirtual equals : (Ljava/lang/Object;)Z
    //   677: ifeq -> 689
    //   680: aload #11
    //   682: iconst_1
    //   683: putfield e : B
    //   686: goto -> 695
    //   689: aload #11
    //   691: iconst_0
    //   692: putfield e : B
    //   695: aload_1
    //   696: aload #11
    //   698: invokevirtual add : (Ljava/lang/Object;)Z
    //   701: pop
    //   702: iinc #3, 1
    //   705: goto -> 374
    //   708: return
  }
  
  protected final boolean a() {
    WifiManager wifiManager = this.b;
    if (wifiManager == null)
      return false; 
    boolean bool = wifiManager.isWifiEnabled();
    return !bool ? (this.b.isScanAlwaysAvailable()) : bool;
  }
  
  protected final void b() {
    List<ScanResult> list = this.c;
    if (list != null) {
      list.clear();
      this.c = null;
    } 
    list = this.d;
    if (list != null) {
      list.clear();
      this.d = null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\aa.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */