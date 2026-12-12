package com.baidu.trace;

import android.content.Context;
import android.telephony.CellIdentityNr;
import android.telephony.CellInfo;
import android.telephony.PhoneStateListener;
import android.telephony.SignalStrength;
import android.telephony.TelephonyManager;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class r extends PhoneStateListener {
  public static int a;
  
  private static c h;
  
  private TelephonyManager b;
  
  private Context c;
  
  private List<Integer> d = new ArrayList<>();
  
  private List<Integer> e = new ArrayList<>();
  
  private int f = 0;
  
  private a g = null;
  
  private b i;
  
  private int j = 0;
  
  private int k = 0;
  
  private String l = "";
  
  private int m;
  
  private long n;
  
  private int o = Integer.MAX_VALUE;
  
  private long p = 0L;
  
  private int q = 0;
  
  private int r = 0;
  
  private long s = 0L;
  
  private byte t = 48;
  
  private CopyOnWriteArrayList<i> u = null;
  
  public r(Context paramContext) {
    this.c = paramContext;
    this.u = new CopyOnWriteArrayList<>();
    this.b = (TelephonyManager)paramContext.getSystemService("phone");
    this.g = new a(this);
    if (h == null)
      h = new c(null); 
    if (this.b == null)
      return; 
    try {
      this.b.listen(h, 1280);
    } catch (Exception exception) {}
  }
  
  private static int a(int paramInt) {
    int i = paramInt;
    if (paramInt == Integer.MAX_VALUE)
      i = 0; 
    return i;
  }
  
  private int a(CellIdentityNr paramCellIdentityNr) {
    byte b1;
    try {
      Method method = paramCellIdentityNr.getClass().getDeclaredMethod("getHwTac", new Class[0]);
      if (!method.isAccessible())
        method.setAccessible(true); 
    } finally {
      paramCellIdentityNr = null;
    } 
    return b1;
  }
  
  private static int a(String paramString) {
    byte b1 = -1;
    int i = b1;
    if (paramString != null) {
      i = b1;
      if (paramString.contains("mNrTac")) {
        paramString = paramString.replace(" ", "");
        Matcher matcher = Pattern.compile("mNrTac=(.+?)\\}").matcher(paramString);
        label18: while (true) {
          i = -1;
          while (true) {
            if (matcher.find()) {
              if (matcher.groupCount() > 0)
                String str = matcher.group(1); 
              continue;
            } 
            return i;
          } 
          break;
        } 
      } 
    } 
    return i;
  }
  
  private void a(CellInfo paramCellInfo) {
    // Byte code:
    //   0: aload_1
    //   1: instanceof android/telephony/CellInfoGsm
    //   4: istore #7
    //   6: iconst_1
    //   7: istore #4
    //   9: iload #7
    //   11: ifeq -> 123
    //   14: aload_1
    //   15: checkcast android/telephony/CellInfoGsm
    //   18: astore #9
    //   20: aload #9
    //   22: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityGsm;
    //   25: astore #8
    //   27: aload_0
    //   28: aload #8
    //   30: invokevirtual getMcc : ()I
    //   33: invokestatic a : (I)I
    //   36: putfield j : I
    //   39: aload_0
    //   40: aload #8
    //   42: invokevirtual getMnc : ()I
    //   45: invokestatic a : (I)I
    //   48: putfield k : I
    //   51: aload_0
    //   52: aload #8
    //   54: invokevirtual getLac : ()I
    //   57: invokestatic a : (I)I
    //   60: putfield m : I
    //   63: aload_0
    //   64: aload #8
    //   66: invokevirtual getCid : ()I
    //   69: invokestatic a : (I)I
    //   72: i2l
    //   73: putfield n : J
    //   76: aload_0
    //   77: bipush #103
    //   79: putfield t : B
    //   82: aload #9
    //   84: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthGsm;
    //   87: invokevirtual getAsuLevel : ()I
    //   90: putstatic com/baidu/trace/r.a : I
    //   93: aload_0
    //   94: iconst_2
    //   95: putfield f : I
    //   98: iload #4
    //   100: istore_3
    //   101: getstatic android/os/Build$VERSION.SDK_INT : I
    //   104: bipush #28
    //   106: if_icmplt -> 435
    //   109: aload_0
    //   110: aload_1
    //   111: invokevirtual getCellConnectionStatus : ()I
    //   114: putfield o : I
    //   117: iload #4
    //   119: istore_3
    //   120: goto -> 435
    //   123: aload_1
    //   124: instanceof android/telephony/CellInfoCdma
    //   127: istore #7
    //   129: iconst_0
    //   130: istore_3
    //   131: iload #7
    //   133: ifeq -> 328
    //   136: aload_1
    //   137: checkcast android/telephony/CellInfoCdma
    //   140: astore #9
    //   142: aload #9
    //   144: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityCdma;
    //   147: astore #8
    //   149: aload_0
    //   150: aload #8
    //   152: invokevirtual getLatitude : ()I
    //   155: sipush #10000
    //   158: idiv
    //   159: putfield q : I
    //   162: aload_0
    //   163: aload #8
    //   165: invokevirtual getLongitude : ()I
    //   168: sipush #10000
    //   171: idiv
    //   172: putfield r : I
    //   175: aload_0
    //   176: aload #8
    //   178: invokevirtual getSystemId : ()I
    //   181: invokestatic a : (I)I
    //   184: putfield k : I
    //   187: aload_0
    //   188: aload #8
    //   190: invokevirtual getNetworkId : ()I
    //   193: invokestatic a : (I)I
    //   196: putfield m : I
    //   199: aload_0
    //   200: aload #8
    //   202: invokevirtual getBasestationId : ()I
    //   205: invokestatic a : (I)I
    //   208: i2l
    //   209: putfield n : J
    //   212: aload_0
    //   213: bipush #99
    //   215: putfield t : B
    //   218: aload #9
    //   220: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthCdma;
    //   223: invokevirtual getCdmaDbm : ()I
    //   226: putstatic com/baidu/trace/r.a : I
    //   229: aload_0
    //   230: iconst_1
    //   231: putfield f : I
    //   234: getstatic android/os/Build$VERSION.SDK_INT : I
    //   237: bipush #28
    //   239: if_icmplt -> 250
    //   242: aload_0
    //   243: aload_1
    //   244: invokevirtual getCellConnectionStatus : ()I
    //   247: putfield o : I
    //   250: aload_0
    //   251: getfield b : Landroid/telephony/TelephonyManager;
    //   254: invokevirtual getNetworkOperator : ()Ljava/lang/String;
    //   257: astore #8
    //   259: iload_3
    //   260: istore_2
    //   261: aload #8
    //   263: ifnull -> 310
    //   266: iload_3
    //   267: istore_2
    //   268: aload #8
    //   270: invokevirtual length : ()I
    //   273: ifle -> 310
    //   276: iload_3
    //   277: istore_2
    //   278: aload #8
    //   280: invokevirtual length : ()I
    //   283: iconst_3
    //   284: if_icmplt -> 310
    //   287: aload #8
    //   289: iconst_0
    //   290: iconst_3
    //   291: invokevirtual substring : (II)Ljava/lang/String;
    //   294: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   297: invokevirtual intValue : ()I
    //   300: istore_2
    //   301: iload_2
    //   302: ifge -> 310
    //   305: iload_3
    //   306: istore_2
    //   307: goto -> 310
    //   310: iload #4
    //   312: istore_3
    //   313: iload_2
    //   314: ifle -> 435
    //   317: aload_0
    //   318: iload_2
    //   319: putfield j : I
    //   322: iload #4
    //   324: istore_3
    //   325: goto -> 435
    //   328: aload_1
    //   329: instanceof android/telephony/CellInfoLte
    //   332: ifeq -> 433
    //   335: aload_1
    //   336: checkcast android/telephony/CellInfoLte
    //   339: astore #9
    //   341: aload #9
    //   343: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityLte;
    //   346: astore #8
    //   348: aload_0
    //   349: aload #8
    //   351: invokevirtual getMcc : ()I
    //   354: invokestatic a : (I)I
    //   357: putfield j : I
    //   360: aload_0
    //   361: aload #8
    //   363: invokevirtual getMnc : ()I
    //   366: invokestatic a : (I)I
    //   369: putfield k : I
    //   372: aload_0
    //   373: aload #8
    //   375: invokevirtual getTac : ()I
    //   378: invokestatic a : (I)I
    //   381: putfield m : I
    //   384: aload_0
    //   385: aload #8
    //   387: invokevirtual getCi : ()I
    //   390: invokestatic a : (I)I
    //   393: i2l
    //   394: putfield n : J
    //   397: aload_0
    //   398: bipush #103
    //   400: putfield t : B
    //   403: aload #9
    //   405: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthLte;
    //   408: invokevirtual getAsuLevel : ()I
    //   411: putstatic com/baidu/trace/r.a : I
    //   414: aload_0
    //   415: iconst_3
    //   416: putfield f : I
    //   419: iload #4
    //   421: istore_3
    //   422: getstatic android/os/Build$VERSION.SDK_INT : I
    //   425: bipush #28
    //   427: if_icmplt -> 435
    //   430: goto -> 109
    //   433: iconst_0
    //   434: istore_3
    //   435: iload_3
    //   436: ifne -> 879
    //   439: aload_1
    //   440: instanceof android/telephony/CellInfoWcdma
    //   443: ifeq -> 547
    //   446: aload_1
    //   447: checkcast android/telephony/CellInfoWcdma
    //   450: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityWcdma;
    //   453: astore #8
    //   455: aload_0
    //   456: aload #8
    //   458: invokevirtual getMcc : ()I
    //   461: invokestatic a : (I)I
    //   464: putfield j : I
    //   467: aload_0
    //   468: aload #8
    //   470: invokevirtual getMnc : ()I
    //   473: invokestatic a : (I)I
    //   476: putfield k : I
    //   479: aload_0
    //   480: aload #8
    //   482: invokevirtual getLac : ()I
    //   485: invokestatic a : (I)I
    //   488: putfield m : I
    //   491: aload_0
    //   492: aload #8
    //   494: invokevirtual getCid : ()I
    //   497: invokestatic a : (I)I
    //   500: i2l
    //   501: putfield n : J
    //   504: aload_0
    //   505: bipush #103
    //   507: putfield t : B
    //   510: aload_1
    //   511: checkcast android/telephony/CellInfoWcdma
    //   514: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthWcdma;
    //   517: invokevirtual getAsuLevel : ()I
    //   520: putstatic com/baidu/trace/r.a : I
    //   523: aload_0
    //   524: iconst_4
    //   525: putfield f : I
    //   528: getstatic android/os/Build$VERSION.SDK_INT : I
    //   531: bipush #28
    //   533: if_icmplt -> 879
    //   536: aload_0
    //   537: aload_1
    //   538: invokevirtual getCellConnectionStatus : ()I
    //   541: putfield o : I
    //   544: goto -> 879
    //   547: getstatic android/os/Build$VERSION.SDK_INT : I
    //   550: bipush #29
    //   552: if_icmplt -> 879
    //   555: aload_1
    //   556: instanceof android/telephony/CellInfoTdscdma
    //   559: ifeq -> 677
    //   562: aload_1
    //   563: checkcast android/telephony/CellInfoTdscdma
    //   566: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentityTdscdma;
    //   569: astore #8
    //   571: aload #8
    //   573: invokevirtual getMccString : ()Ljava/lang/String;
    //   576: astore #9
    //   578: aload #9
    //   580: ifnull -> 598
    //   583: aload_0
    //   584: aload #8
    //   586: invokevirtual getMccString : ()Ljava/lang/String;
    //   589: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   592: invokevirtual intValue : ()I
    //   595: putfield j : I
    //   598: aload #8
    //   600: invokevirtual getMncString : ()Ljava/lang/String;
    //   603: astore #9
    //   605: aload #9
    //   607: ifnull -> 625
    //   610: aload_0
    //   611: aload #8
    //   613: invokevirtual getMncString : ()Ljava/lang/String;
    //   616: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   619: invokevirtual intValue : ()I
    //   622: putfield k : I
    //   625: aload_0
    //   626: aload #8
    //   628: invokevirtual getLac : ()I
    //   631: invokestatic a : (I)I
    //   634: putfield m : I
    //   637: aload_0
    //   638: aload #8
    //   640: invokevirtual getCid : ()I
    //   643: invokestatic a : (I)I
    //   646: i2l
    //   647: putfield n : J
    //   650: aload_0
    //   651: bipush #103
    //   653: putfield t : B
    //   656: aload_1
    //   657: checkcast android/telephony/CellInfoTdscdma
    //   660: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrengthTdscdma;
    //   663: invokevirtual getAsuLevel : ()I
    //   666: putstatic com/baidu/trace/r.a : I
    //   669: aload_0
    //   670: iconst_5
    //   671: putfield f : I
    //   674: goto -> 536
    //   677: aload_1
    //   678: instanceof android/telephony/CellInfoNr
    //   681: istore #7
    //   683: iload #7
    //   685: ifeq -> 879
    //   688: aload_1
    //   689: checkcast android/telephony/CellInfoNr
    //   692: invokevirtual getCellIdentity : ()Landroid/telephony/CellIdentity;
    //   695: checkcast android/telephony/CellIdentityNr
    //   698: astore #8
    //   700: goto -> 713
    //   703: astore #8
    //   705: aload #8
    //   707: invokevirtual printStackTrace : ()V
    //   710: aconst_null
    //   711: astore #8
    //   713: aload #8
    //   715: ifnull -> 879
    //   718: aload #8
    //   720: invokevirtual getMccString : ()Ljava/lang/String;
    //   723: astore #9
    //   725: aload #9
    //   727: ifnull -> 745
    //   730: aload_0
    //   731: aload #8
    //   733: invokevirtual getMccString : ()Ljava/lang/String;
    //   736: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   739: invokevirtual intValue : ()I
    //   742: putfield j : I
    //   745: aload #8
    //   747: invokevirtual getMncString : ()Ljava/lang/String;
    //   750: astore #9
    //   752: aload #9
    //   754: ifnull -> 772
    //   757: aload_0
    //   758: aload #8
    //   760: invokevirtual getMncString : ()Ljava/lang/String;
    //   763: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   766: invokevirtual intValue : ()I
    //   769: putfield k : I
    //   772: aload #8
    //   774: invokevirtual getTac : ()I
    //   777: ifle -> 789
    //   780: aload #8
    //   782: invokevirtual getTac : ()I
    //   785: istore_2
    //   786: goto -> 812
    //   789: aload_0
    //   790: aload #8
    //   792: invokespecial a : (Landroid/telephony/CellIdentityNr;)I
    //   795: istore_2
    //   796: iload_2
    //   797: ifle -> 803
    //   800: goto -> 812
    //   803: aload #8
    //   805: invokevirtual toString : ()Ljava/lang/String;
    //   808: invokestatic a : (Ljava/lang/String;)I
    //   811: istore_2
    //   812: aload_0
    //   813: iload_2
    //   814: invokestatic a : (I)I
    //   817: putfield m : I
    //   820: aload #8
    //   822: invokevirtual getNci : ()J
    //   825: ldc2_w 9223372036854775807
    //   828: lcmp
    //   829: ifeq -> 843
    //   832: aload_0
    //   833: aload #8
    //   835: invokevirtual getNci : ()J
    //   838: l2i
    //   839: i2l
    //   840: putfield n : J
    //   843: aload_0
    //   844: bipush #103
    //   846: putfield t : B
    //   849: aload_0
    //   850: bipush #6
    //   852: putfield f : I
    //   855: aload_0
    //   856: aload_1
    //   857: invokevirtual getCellConnectionStatus : ()I
    //   860: putfield o : I
    //   863: aload_1
    //   864: checkcast android/telephony/CellInfoNr
    //   867: invokevirtual getCellSignalStrength : ()Landroid/telephony/CellSignalStrength;
    //   870: checkcast android/telephony/CellSignalStrengthNr
    //   873: invokevirtual getAsuLevel : ()I
    //   876: putstatic com/baidu/trace/r.a : I
    //   879: invokestatic elapsedRealtimeNanos : ()J
    //   882: aload_1
    //   883: invokevirtual getTimeStamp : ()J
    //   886: lsub
    //   887: ldc2_w 1000000
    //   890: ldiv
    //   891: lstore #5
    //   893: aload_0
    //   894: invokestatic currentTimeMillis : ()J
    //   897: lload #5
    //   899: lsub
    //   900: putfield p : J
    //   903: goto -> 914
    //   906: astore_1
    //   907: aload_0
    //   908: invokestatic currentTimeMillis : ()J
    //   911: putfield p : J
    //   914: aload_0
    //   915: invokespecial g : ()V
    //   918: return
    //   919: astore #8
    //   921: iload_3
    //   922: istore_2
    //   923: goto -> 310
    //   926: astore #8
    //   928: goto -> 879
    //   931: astore #9
    //   933: goto -> 598
    //   936: astore #9
    //   938: goto -> 625
    //   941: astore #9
    //   943: goto -> 745
    //   946: astore #9
    //   948: goto -> 772
    // Exception table:
    //   from	to	target	type
    //   250	259	919	java/lang/Exception
    //   268	276	919	java/lang/Exception
    //   278	301	919	java/lang/Exception
    //   439	536	926	java/lang/Exception
    //   536	544	926	java/lang/Exception
    //   547	578	926	java/lang/Exception
    //   583	598	931	finally
    //   598	605	926	java/lang/Exception
    //   610	625	936	finally
    //   625	674	926	java/lang/Exception
    //   677	683	926	java/lang/Exception
    //   688	700	703	finally
    //   705	710	926	java/lang/Exception
    //   718	725	926	java/lang/Exception
    //   730	745	941	finally
    //   745	752	926	java/lang/Exception
    //   757	772	946	finally
    //   772	786	926	java/lang/Exception
    //   789	796	926	java/lang/Exception
    //   803	812	926	java/lang/Exception
    //   812	843	926	java/lang/Exception
    //   843	879	926	java/lang/Exception
    //   879	903	906	java/lang/Error
  }
  
  private void c() {
    String str = this.l;
    if (str != null && str.length() >= 3)
      try {
        this.j = Integer.parseInt(this.l.substring(0, 3));
        return;
      } catch (Exception exception) {
        this.j = 0;
        return;
      }  
    this.j = 0;
  }
  
  private void d() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield u : Ljava/util/concurrent/CopyOnWriteArrayList;
    //   6: astore_1
    //   7: aload_1
    //   8: ifnull -> 15
    //   11: aload_1
    //   12: invokevirtual clear : ()V
    //   15: aconst_null
    //   16: astore_2
    //   17: aload_0
    //   18: getfield b : Landroid/telephony/TelephonyManager;
    //   21: invokevirtual getAllCellInfo : ()Ljava/util/List;
    //   24: astore_1
    //   25: goto -> 31
    //   28: astore_1
    //   29: aconst_null
    //   30: astore_1
    //   31: aload_1
    //   32: ifnull -> 122
    //   35: aload_1
    //   36: invokeinterface isEmpty : ()Z
    //   41: ifeq -> 47
    //   44: goto -> 122
    //   47: aload_1
    //   48: invokeinterface size : ()I
    //   53: pop
    //   54: aload_1
    //   55: invokeinterface iterator : ()Ljava/util/Iterator;
    //   60: astore_3
    //   61: aload_2
    //   62: astore_1
    //   63: aload_3
    //   64: invokeinterface hasNext : ()Z
    //   69: ifeq -> 110
    //   72: aload_3
    //   73: invokeinterface next : ()Ljava/lang/Object;
    //   78: checkcast android/telephony/CellInfo
    //   81: astore_2
    //   82: aload_2
    //   83: invokevirtual isRegistered : ()Z
    //   86: ifeq -> 63
    //   89: aload_1
    //   90: ifnull -> 105
    //   93: aload_1
    //   94: invokevirtual getTimeStamp : ()J
    //   97: aload_2
    //   98: invokevirtual getTimeStamp : ()J
    //   101: lcmp
    //   102: ifgt -> 63
    //   105: aload_2
    //   106: astore_1
    //   107: goto -> 63
    //   110: aload_0
    //   111: aload_1
    //   112: invokespecial a : (Landroid/telephony/CellInfo;)V
    //   115: aload_0
    //   116: monitorexit
    //   117: return
    //   118: astore_1
    //   119: aload_0
    //   120: monitorexit
    //   121: return
    //   122: aload_0
    //   123: invokespecial f : ()V
    //   126: aload_0
    //   127: monitorexit
    //   128: return
    //   129: astore_1
    //   130: aload_0
    //   131: monitorexit
    //   132: aload_1
    //   133: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	129	finally
    //   11	15	129	finally
    //   17	25	28	java/lang/Exception
    //   17	25	129	finally
    //   35	44	129	finally
    //   47	54	129	finally
    //   54	61	118	finally
    //   63	89	118	finally
    //   93	105	118	finally
    //   110	115	118	finally
    //   122	126	129	finally
    //   130	132	129	finally
  }
  
  private void e() {
    this.f = 0;
    this.t = 48;
    this.m = 0;
    this.n = 0L;
    a = 0;
    this.p = 0L;
    this.k = 0;
    this.j = 0;
    this.o = Integer.MAX_VALUE;
    this.q = Integer.MAX_VALUE;
    this.r = Integer.MAX_VALUE;
  }
  
  private void f() {
    // Byte code:
    //   0: aload_0
    //   1: getfield l : Ljava/lang/String;
    //   4: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   7: ifeq -> 21
    //   10: aload_0
    //   11: aload_0
    //   12: getfield b : Landroid/telephony/TelephonyManager;
    //   15: invokevirtual getNetworkOperator : ()Ljava/lang/String;
    //   18: putfield l : Ljava/lang/String;
    //   21: aload_0
    //   22: getfield j : I
    //   25: ifne -> 32
    //   28: aload_0
    //   29: invokespecial c : ()V
    //   32: aload_0
    //   33: getfield b : Landroid/telephony/TelephonyManager;
    //   36: invokevirtual getCellLocation : ()Landroid/telephony/CellLocation;
    //   39: astore #7
    //   41: goto -> 49
    //   44: astore #7
    //   46: aconst_null
    //   47: astore #7
    //   49: aload #7
    //   51: ifnonnull -> 59
    //   54: aload_0
    //   55: invokespecial e : ()V
    //   58: return
    //   59: aload #7
    //   61: instanceof android/telephony/gsm/GsmCellLocation
    //   64: istore #6
    //   66: iconst_0
    //   67: istore_3
    //   68: iload #6
    //   70: ifeq -> 199
    //   73: aload #7
    //   75: checkcast android/telephony/gsm/GsmCellLocation
    //   78: astore #7
    //   80: aload_0
    //   81: getfield l : Ljava/lang/String;
    //   84: astore #8
    //   86: aload #8
    //   88: ifnull -> 118
    //   91: aload #8
    //   93: invokevirtual length : ()I
    //   96: iconst_5
    //   97: if_icmplt -> 118
    //   100: aload_0
    //   101: aload_0
    //   102: getfield l : Ljava/lang/String;
    //   105: iconst_3
    //   106: invokevirtual substring : (I)Ljava/lang/String;
    //   109: invokestatic parseInt : (Ljava/lang/String;)I
    //   112: putfield k : I
    //   115: goto -> 123
    //   118: aload_0
    //   119: iconst_0
    //   120: putfield k : I
    //   123: aload_0
    //   124: aload #7
    //   126: invokevirtual getLac : ()I
    //   129: putfield m : I
    //   132: aload #7
    //   134: invokevirtual getCid : ()I
    //   137: i2l
    //   138: lstore #4
    //   140: aload_0
    //   141: lload #4
    //   143: putfield n : J
    //   146: aload_0
    //   147: getfield m : I
    //   150: istore_2
    //   151: ldc 2147483647
    //   153: iload_2
    //   154: if_icmpeq -> 340
    //   157: ldc2_w 2147483647
    //   160: lload #4
    //   162: lcmp
    //   163: ifeq -> 340
    //   166: iload_2
    //   167: iconst_m1
    //   168: if_icmpeq -> 340
    //   171: lload #4
    //   173: ldc2_w -1
    //   176: lcmp
    //   177: ifne -> 183
    //   180: goto -> 340
    //   183: aload_0
    //   184: iconst_2
    //   185: putfield f : I
    //   188: bipush #103
    //   190: istore_1
    //   191: aload_0
    //   192: iload_1
    //   193: putfield t : B
    //   196: goto -> 344
    //   199: aload #7
    //   201: instanceof android/telephony/cdma/CdmaCellLocation
    //   204: ifeq -> 340
    //   207: aload #7
    //   209: checkcast android/telephony/cdma/CdmaCellLocation
    //   212: astore #7
    //   214: aload_0
    //   215: iconst_1
    //   216: putfield f : I
    //   219: aload #7
    //   221: invokevirtual getSystemId : ()I
    //   224: iflt -> 236
    //   227: aload #7
    //   229: invokevirtual getSystemId : ()I
    //   232: istore_2
    //   233: goto -> 238
    //   236: iconst_0
    //   237: istore_2
    //   238: aload_0
    //   239: iload_2
    //   240: putfield k : I
    //   243: iload_3
    //   244: istore_2
    //   245: aload #7
    //   247: invokevirtual getNetworkId : ()I
    //   250: iflt -> 259
    //   253: aload #7
    //   255: invokevirtual getNetworkId : ()I
    //   258: istore_2
    //   259: aload_0
    //   260: iload_2
    //   261: putfield m : I
    //   264: aload #7
    //   266: invokevirtual getBaseStationId : ()I
    //   269: iflt -> 283
    //   272: aload #7
    //   274: invokevirtual getBaseStationId : ()I
    //   277: i2l
    //   278: lstore #4
    //   280: goto -> 286
    //   283: lconst_0
    //   284: lstore #4
    //   286: aload_0
    //   287: lload #4
    //   289: putfield n : J
    //   292: aload #7
    //   294: invokevirtual getBaseStationLatitude : ()I
    //   297: istore_2
    //   298: iload_2
    //   299: ldc 2147483647
    //   301: if_icmpge -> 313
    //   304: aload_0
    //   305: iload_2
    //   306: sipush #10000
    //   309: idiv
    //   310: putfield q : I
    //   313: aload #7
    //   315: invokevirtual getBaseStationLongitude : ()I
    //   318: istore_2
    //   319: iload_2
    //   320: ldc 2147483647
    //   322: if_icmpge -> 334
    //   325: aload_0
    //   326: iload_2
    //   327: sipush #10000
    //   330: idiv
    //   331: putfield r : I
    //   334: bipush #99
    //   336: istore_1
    //   337: goto -> 191
    //   340: aload_0
    //   341: invokespecial e : ()V
    //   344: aload_0
    //   345: invokespecial g : ()V
    //   348: return
    //   349: astore #8
    //   351: goto -> 118
    // Exception table:
    //   from	to	target	type
    //   32	41	44	java/lang/Exception
    //   100	115	349	java/lang/Exception
  }
  
  private void g() {
    if (this.u == null)
      return; 
    i i = new i();
    i.l = Integer.valueOf(this.t).byteValue();
    i.b = Integer.valueOf(this.f).byteValue();
    i.c = Integer.valueOf(a).byteValue();
    i.d = Integer.valueOf(this.j).shortValue();
    i.e = Integer.valueOf(this.k).shortValue();
    i.f = this.m;
    i.g = this.n;
    i.h = this.p;
    i.j = this.q;
    i.k = this.r;
    i.i = this.o;
    this.u.add(i);
  }
  
  protected final void a(ArrayList<i> paramArrayList) {
    // Byte code:
    //   0: aload_0
    //   1: getfield b : Landroid/telephony/TelephonyManager;
    //   4: ifnull -> 297
    //   7: aload_0
    //   8: getfield c : Landroid/content/Context;
    //   11: ifnonnull -> 17
    //   14: goto -> 297
    //   17: invokestatic currentTimeMillis : ()J
    //   20: lstore #7
    //   22: aload_0
    //   23: getfield p : J
    //   26: lstore #5
    //   28: iconst_0
    //   29: istore #4
    //   31: lload #7
    //   33: lload #5
    //   35: lsub
    //   36: lconst_0
    //   37: lcmp
    //   38: ifle -> 58
    //   41: lload #7
    //   43: lload #5
    //   45: lsub
    //   46: ldc2_w 3000
    //   49: lcmp
    //   50: ifge -> 58
    //   53: iconst_1
    //   54: istore_2
    //   55: goto -> 60
    //   58: iconst_0
    //   59: istore_2
    //   60: aload_0
    //   61: getfield m : I
    //   64: ifle -> 95
    //   67: aload_0
    //   68: getfield n : J
    //   71: lconst_0
    //   72: lcmp
    //   73: ifle -> 95
    //   76: aload_0
    //   77: getfield k : I
    //   80: ifle -> 95
    //   83: aload_0
    //   84: getfield j : I
    //   87: ifle -> 95
    //   90: iconst_1
    //   91: istore_3
    //   92: goto -> 97
    //   95: iconst_0
    //   96: istore_3
    //   97: iload_2
    //   98: ifeq -> 105
    //   101: iload_3
    //   102: ifne -> 182
    //   105: aload_0
    //   106: invokespecial d : ()V
    //   109: getstatic android/os/Build$VERSION.SDK_INT : I
    //   112: bipush #29
    //   114: if_icmplt -> 182
    //   117: invokestatic currentTimeMillis : ()J
    //   120: aload_0
    //   121: getfield s : J
    //   124: lsub
    //   125: ldc2_w 30000
    //   128: lcmp
    //   129: ifle -> 182
    //   132: aload_0
    //   133: invokestatic currentTimeMillis : ()J
    //   136: putfield s : J
    //   139: aload_0
    //   140: getfield i : Lcom/baidu/trace/r$b;
    //   143: ifnonnull -> 164
    //   146: new com/baidu/trace/r$b
    //   149: astore #9
    //   151: aload #9
    //   153: aload_0
    //   154: aconst_null
    //   155: invokespecial <init> : (Lcom/baidu/trace/r;Lcom/baidu/trace/r$b-IA;)V
    //   158: aload_0
    //   159: aload #9
    //   161: putfield i : Lcom/baidu/trace/r$b;
    //   164: aload_0
    //   165: getfield b : Landroid/telephony/TelephonyManager;
    //   168: aload_0
    //   169: getfield c : Landroid/content/Context;
    //   172: invokevirtual getMainExecutor : ()Ljava/util/concurrent/Executor;
    //   175: aload_0
    //   176: getfield i : Lcom/baidu/trace/r$b;
    //   179: invokevirtual requestCellInfoUpdate : (Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CellInfoCallback;)V
    //   182: aload_0
    //   183: monitorenter
    //   184: aload_0
    //   185: getfield u : Ljava/util/concurrent/CopyOnWriteArrayList;
    //   188: astore #9
    //   190: aload #9
    //   192: ifnull -> 281
    //   195: iload #4
    //   197: istore_2
    //   198: aload #9
    //   200: invokevirtual size : ()I
    //   203: ifgt -> 209
    //   206: goto -> 281
    //   209: iload_2
    //   210: aload_0
    //   211: getfield u : Ljava/util/concurrent/CopyOnWriteArrayList;
    //   214: invokevirtual size : ()I
    //   217: if_icmpge -> 253
    //   220: aload_0
    //   221: getfield u : Ljava/util/concurrent/CopyOnWriteArrayList;
    //   224: iload_2
    //   225: invokevirtual get : (I)Ljava/lang/Object;
    //   228: checkcast com/baidu/trace/i
    //   231: astore #9
    //   233: aload #9
    //   235: ifnonnull -> 241
    //   238: goto -> 247
    //   241: aload #9
    //   243: iconst_1
    //   244: putfield a : Z
    //   247: iinc #2, 1
    //   250: goto -> 209
    //   253: aload_0
    //   254: getfield u : Ljava/util/concurrent/CopyOnWriteArrayList;
    //   257: astore #9
    //   259: aload #9
    //   261: ifnull -> 278
    //   264: aload_1
    //   265: aload #9
    //   267: invokevirtual addAll : (Ljava/util/Collection;)Z
    //   270: pop
    //   271: aload_0
    //   272: getfield u : Ljava/util/concurrent/CopyOnWriteArrayList;
    //   275: invokevirtual clear : ()V
    //   278: aload_0
    //   279: monitorexit
    //   280: return
    //   281: invokestatic currentThread : ()Ljava/lang/Thread;
    //   284: invokevirtual getStackTrace : ()[Ljava/lang/StackTraceElement;
    //   287: arraylength
    //   288: istore_2
    //   289: aload_0
    //   290: monitorexit
    //   291: return
    //   292: astore_1
    //   293: aload_0
    //   294: monitorexit
    //   295: aload_1
    //   296: athrow
    //   297: return
    //   298: astore #9
    //   300: goto -> 182
    // Exception table:
    //   from	to	target	type
    //   109	164	298	java/lang/Exception
    //   164	182	298	java/lang/Exception
    //   184	190	292	finally
    //   198	206	292	finally
    //   209	233	292	finally
    //   241	247	292	finally
    //   253	259	292	finally
    //   264	278	292	finally
    //   278	280	292	finally
    //   281	291	292	finally
  }
  
  protected final boolean a() {
    return !(this.b == null);
  }
  
  protected final void b() {
    List<Integer> list = this.d;
    if (list != null) {
      list.clear();
      this.d = null;
    } 
    list = this.e;
    if (list != null) {
      list.clear();
      this.e = null;
    } 
  }
  
  public final class a extends PhoneStateListener {
    public a(r this$0) {}
    
    public final void onSignalStrengthsChanged(SignalStrength param1SignalStrength) {
      int i;
      super.onSignalStrengthsChanged(param1SignalStrength);
      if (param1SignalStrength.isGsm()) {
        if (99 != param1SignalStrength.getGsmSignalStrength()) {
          i = (param1SignalStrength.getGsmSignalStrength() << 1) - 113;
        } else {
          i = 0;
        } 
      } else {
        i = param1SignalStrength.getCdmaDbm();
      } 
      r.a = i;
    }
  }
  
  final class b extends TelephonyManager.CellInfoCallback {
    private r a;
    
    private b(r this$0) {}
    
    public final void onCellInfo(List<CellInfo> param1List) {
      if (param1List == null)
        return; 
      try {
        r.-$$Nest$md(this.a);
      } catch (Exception exception) {}
    }
    
    public final void onError(int param1Int, Throwable param1Throwable) {
      if (param1Throwable != null)
        param1Throwable.printStackTrace(); 
    }
  }
  
  final class c extends PhoneStateListener {
    private r a;
    
    private c(r this$0) {}
    
    public final void onCellInfoChanged(List<CellInfo> param1List) {
      if (param1List == null)
        return; 
      r.-$$Nest$md(this.a);
    }
    
    public final void onSignalStrengthsChanged(SignalStrength param1SignalStrength) {
      int i;
      if (param1SignalStrength.isGsm()) {
        if (99 != param1SignalStrength.getGsmSignalStrength()) {
          i = (param1SignalStrength.getGsmSignalStrength() << 1) - 113;
        } else {
          i = 0;
        } 
      } else {
        i = param1SignalStrength.getCdmaDbm();
      } 
      r.a = i;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\r.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */