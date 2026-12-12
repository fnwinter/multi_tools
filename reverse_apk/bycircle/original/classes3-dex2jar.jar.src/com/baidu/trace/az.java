package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import android.preference.PreferenceManager;
import com.baidu.trace.api.entity.LocRequest;
import com.baidu.trace.api.entity.OnEntityListener;
import com.baidu.trace.b.a;
import com.baidu.trace.b.f;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.LocationMode;
import com.baidu.trace.model.TraceLocation;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Map;

public class az {
  protected static ao a;
  
  public static int b = 5000;
  
  public static int c = 1;
  
  public static int d = 600000;
  
  private Context e;
  
  private WeakReference<LBSTraceService> f;
  
  private LocRequest g;
  
  private aa h;
  
  private r i;
  
  private ap j;
  
  private am k;
  
  private ArrayList<bo> l;
  
  private ArrayList<i> m;
  
  private boolean n;
  
  private boolean o;
  
  private boolean p;
  
  private boolean q;
  
  private int r;
  
  private Handler s;
  
  private OnEntityListener t;
  
  public az(Context paramContext, Handler paramHandler) {
    this.e = null;
    this.f = null;
    this.g = null;
    this.k = null;
    this.l = null;
    this.m = null;
    this.n = true;
    this.o = false;
    this.p = true;
    this.q = true;
    this.r = LocationMode.High_Accuracy.ordinal();
    this.s = null;
    this.t = null;
    this.e = paramContext;
    this.h = new aa(this.e);
    this.i = new r(this.e);
    this.j = new ap(this.e);
    this.s = paramHandler;
  }
  
  public az(WeakReference<LBSTraceService> paramWeakReference, Handler paramHandler) {
    Class<LBSTraceService> clazz;
    Context context;
    this.e = null;
    this.f = null;
    this.g = null;
    this.k = null;
    this.l = null;
    this.m = null;
    this.n = true;
    this.o = false;
    this.p = true;
    this.q = true;
    this.r = LocationMode.High_Accuracy.ordinal();
    this.s = null;
    this.t = null;
    this.f = paramWeakReference;
    if (paramWeakReference != null && paramWeakReference.get() != null) {
      this.e = ((LBSTraceService)this.f.get()).getServiceContext();
      this.r = ((LBSTraceService)this.f.get()).getLocationMode();
    } 
    this.h = new aa(this.e);
    this.i = new r(this.e);
    this.j = new ap(this.e);
    this.s = paramHandler;
    if (PreferenceManager.getDefaultSharedPreferences(this.e).getBoolean("same_process", false)) {
      context = this.e;
      Class<LBSTraceClient> clazz1 = LBSTraceClient.class;
    } else {
      context = this.e;
      clazz = LBSTraceService.class;
    } 
    a.a(context, clazz);
    this.t = new ba(this);
  }
  
  private ArrayList<ac> a(long paramLong) {
    WeakReference<LBSTraceService> weakReference1 = this.f;
    WeakReference<LBSTraceService> weakReference2 = null;
    if (weakReference1 == null || weakReference1.get() == null || ((LBSTraceService)this.f.get()).getClientListener() == null)
      return null; 
    ArrayList<ac> arrayList = new ArrayList();
    try {
      WeakReference<LBSTraceService> weakReference = this.f;
      weakReference1 = weakReference2;
      if (weakReference != null) {
        weakReference1 = weakReference2;
        if (weakReference.get() != null)
          Map map = ((LBSTraceService)this.f.get()).getClientListener().gatherAttribute(paramLong); 
      } 
    } catch (Exception exception) {
      weakReference1 = weakReference2;
    } 
    if (weakReference1 != null)
      for (Map.Entry<LBSTraceService, ?> entry : weakReference1.entrySet()) {
        ac ac = new ac();
        if (!"_entity_name".equals(entry.getKey())) {
          ac.a = f.a((String)entry.getKey());
          ac.b = f.a((String)entry.getValue());
          arrayList.add(ac);
        } 
      }  
    return arrayList;
  }
  
  private void a(LatLng paramLatLng, long paramLong, CoordType paramCoordType, double paramDouble) {
    if (a == null)
      return; 
    bu.a a = new bu.a(paramLatLng, paramCoordType, paramLong, paramDouble);
    System.currentTimeMillis();
    double[] arrayOfDouble = TraceJniInterface.processTrackPoint((a.getLocation()).latitude, (a.getLocation()).longitude, a.getRadius(), a.getLocTime(), a.getCoordType().ordinal());
    if (arrayOfDouble != null && arrayOfDouble.length > 3) {
      a.setLocation(new LatLng(arrayOfDouble[0], arrayOfDouble[1]));
      a.setLocTime((long)arrayOfDouble[2]);
      a.setRadius(arrayOfDouble[3]);
      a.setCoordType(CoordType.bd09ll);
      a.a(a, this.s);
    } 
    System.currentTimeMillis();
  }
  
  protected final void a() {
    // Byte code:
    //   0: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   3: invokevirtual clearCustomData : ()V
    //   6: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   9: invokevirtual clearWifiData : ()V
    //   12: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   15: invokevirtual clearBluetoothData : ()V
    //   18: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   21: invokevirtual clearNearbyCells : ()V
    //   24: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   27: invokevirtual clearCellData : ()V
    //   30: getstatic com/baidu/trace/model/LocationMode.Battery_Saving : Lcom/baidu/trace/model/LocationMode;
    //   33: invokevirtual ordinal : ()I
    //   36: istore_2
    //   37: aload_0
    //   38: getfield r : I
    //   41: istore_1
    //   42: aconst_null
    //   43: astore #11
    //   45: aconst_null
    //   46: astore #10
    //   48: iload_2
    //   49: iload_1
    //   50: if_icmpeq -> 149
    //   53: getstatic com/baidu/trace/az.b : I
    //   56: istore_1
    //   57: iload_1
    //   58: iconst_2
    //   59: idiv
    //   60: istore_2
    //   61: new com/baidu/trace/am
    //   64: dup
    //   65: invokespecial <init> : ()V
    //   68: astore #8
    //   70: aload_0
    //   71: getfield j : Lcom/baidu/trace/ap;
    //   74: ifnull -> 125
    //   77: aload_0
    //   78: getfield e : Landroid/content/Context;
    //   81: invokestatic d : (Landroid/content/Context;)Z
    //   84: ifeq -> 125
    //   87: aload_0
    //   88: getfield j : Lcom/baidu/trace/ap;
    //   91: iload_2
    //   92: invokevirtual a : (I)Z
    //   95: ifeq -> 125
    //   98: aload_0
    //   99: getfield j : Lcom/baidu/trace/ap;
    //   102: aload #8
    //   104: iload_1
    //   105: iconst_2
    //   106: imul
    //   107: invokevirtual a : (Lcom/baidu/trace/am;I)V
    //   110: aload #8
    //   112: getfield a : Z
    //   115: ifeq -> 136
    //   118: aload_0
    //   119: invokevirtual e : ()V
    //   122: goto -> 140
    //   125: aload_0
    //   126: iconst_0
    //   127: putfield o : Z
    //   130: aload #8
    //   132: iconst_0
    //   133: putfield a : Z
    //   136: aload_0
    //   137: invokevirtual d : ()V
    //   140: aload_0
    //   141: aload #8
    //   143: putfield k : Lcom/baidu/trace/am;
    //   146: goto -> 152
    //   149: aconst_null
    //   150: astore #8
    //   152: aload #8
    //   154: ifnull -> 209
    //   157: aload #8
    //   159: getfield a : Z
    //   162: ifeq -> 209
    //   165: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   168: aload #8
    //   170: getfield c : B
    //   173: aload #8
    //   175: getfield d : S
    //   178: aload #8
    //   180: getfield e : B
    //   183: aload #8
    //   185: getfield f : S
    //   188: aload #8
    //   190: getfield g : S
    //   193: aload #8
    //   195: getfield h : I
    //   198: aload #8
    //   200: getfield i : I
    //   203: invokevirtual setGPSData : (BSBSSII)V
    //   206: goto -> 222
    //   209: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   212: iconst_0
    //   213: iconst_0
    //   214: iconst_0
    //   215: iconst_0
    //   216: iconst_0
    //   217: iconst_0
    //   218: iconst_0
    //   219: invokevirtual setGPSData : (BSBSSII)V
    //   222: getstatic com/baidu/trace/model/LocationMode.Device_Sensors : Lcom/baidu/trace/model/LocationMode;
    //   225: invokevirtual ordinal : ()I
    //   228: aload_0
    //   229: getfield r : I
    //   232: if_icmpeq -> 322
    //   235: aload_0
    //   236: getfield p : Z
    //   239: ifne -> 248
    //   242: aconst_null
    //   243: astore #7
    //   245: goto -> 309
    //   248: new java/util/ArrayList
    //   251: dup
    //   252: invokespecial <init> : ()V
    //   255: astore #9
    //   257: aload #9
    //   259: astore #7
    //   261: aload_0
    //   262: getfield h : Lcom/baidu/trace/aa;
    //   265: ifnull -> 309
    //   268: aload #9
    //   270: astore #7
    //   272: aload_0
    //   273: getfield e : Landroid/content/Context;
    //   276: invokestatic e : (Landroid/content/Context;)Z
    //   279: ifeq -> 309
    //   282: aload #9
    //   284: astore #7
    //   286: aload_0
    //   287: getfield h : Lcom/baidu/trace/aa;
    //   290: invokevirtual a : ()Z
    //   293: ifeq -> 309
    //   296: aload_0
    //   297: getfield h : Lcom/baidu/trace/aa;
    //   300: aload #9
    //   302: invokevirtual a : (Ljava/util/ArrayList;)V
    //   305: aload #9
    //   307: astore #7
    //   309: aload_0
    //   310: aload #7
    //   312: putfield l : Ljava/util/ArrayList;
    //   315: aload #7
    //   317: astore #9
    //   319: goto -> 325
    //   322: aconst_null
    //   323: astore #9
    //   325: aload #9
    //   327: ifnull -> 397
    //   330: aload #9
    //   332: invokevirtual size : ()I
    //   335: ifle -> 397
    //   338: iconst_0
    //   339: istore_1
    //   340: iload_1
    //   341: aload #9
    //   343: invokevirtual size : ()I
    //   346: if_icmpge -> 397
    //   349: aload #9
    //   351: iload_1
    //   352: invokevirtual get : (I)Ljava/lang/Object;
    //   355: checkcast com/baidu/trace/bo
    //   358: astore #7
    //   360: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   363: aload #7
    //   365: getfield a : [B
    //   368: aload #7
    //   370: getfield b : B
    //   373: aload #7
    //   375: getfield c : [B
    //   378: aload #7
    //   380: getfield d : B
    //   383: aload #7
    //   385: getfield e : B
    //   388: invokevirtual addWifiData : ([BB[BBB)V
    //   391: iinc #1, 1
    //   394: goto -> 340
    //   397: aload #11
    //   399: astore #7
    //   401: getstatic com/baidu/trace/model/LocationMode.Device_Sensors : Lcom/baidu/trace/model/LocationMode;
    //   404: invokevirtual ordinal : ()I
    //   407: aload_0
    //   408: getfield r : I
    //   411: if_icmpeq -> 479
    //   414: aload_0
    //   415: getfield q : Z
    //   418: ifne -> 428
    //   421: aload #10
    //   423: astore #7
    //   425: goto -> 473
    //   428: new java/util/ArrayList
    //   431: dup
    //   432: invokespecial <init> : ()V
    //   435: astore #7
    //   437: aload_0
    //   438: getfield i : Lcom/baidu/trace/r;
    //   441: ifnull -> 473
    //   444: aload_0
    //   445: getfield e : Landroid/content/Context;
    //   448: invokestatic f : (Landroid/content/Context;)Z
    //   451: ifeq -> 473
    //   454: aload_0
    //   455: getfield i : Lcom/baidu/trace/r;
    //   458: invokevirtual a : ()Z
    //   461: ifeq -> 473
    //   464: aload_0
    //   465: getfield i : Lcom/baidu/trace/r;
    //   468: aload #7
    //   470: invokevirtual a : (Ljava/util/ArrayList;)V
    //   473: aload_0
    //   474: aload #7
    //   476: putfield m : Ljava/util/ArrayList;
    //   479: aload #7
    //   481: astore #10
    //   483: aload #7
    //   485: ifnull -> 627
    //   488: aload #7
    //   490: astore #10
    //   492: aload #7
    //   494: invokevirtual size : ()I
    //   497: ifle -> 627
    //   500: iconst_0
    //   501: istore_1
    //   502: aload #7
    //   504: astore #10
    //   506: iload_1
    //   507: aload #7
    //   509: invokevirtual size : ()I
    //   512: if_icmpge -> 627
    //   515: aload #7
    //   517: iload_1
    //   518: invokevirtual get : (I)Ljava/lang/Object;
    //   521: checkcast com/baidu/trace/i
    //   524: astore #10
    //   526: aload #10
    //   528: ifnull -> 603
    //   531: aload #10
    //   533: getfield a : Z
    //   536: ifeq -> 603
    //   539: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   542: aload #10
    //   544: getfield l : B
    //   547: aload #10
    //   549: getfield b : B
    //   552: aload #10
    //   554: getfield c : B
    //   557: aload #10
    //   559: getfield d : S
    //   562: aload #10
    //   564: getfield e : S
    //   567: aload #10
    //   569: getfield f : I
    //   572: aload #10
    //   574: getfield g : J
    //   577: aload #10
    //   579: getfield i : I
    //   582: aload #10
    //   584: getfield h : J
    //   587: aload #10
    //   589: getfield j : I
    //   592: aload #10
    //   594: getfield k : I
    //   597: invokevirtual setCellData : (BBBSSIJIJII)V
    //   600: goto -> 621
    //   603: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   606: bipush #48
    //   608: iconst_0
    //   609: iconst_0
    //   610: iconst_0
    //   611: iconst_0
    //   612: iconst_0
    //   613: lconst_0
    //   614: iconst_0
    //   615: lconst_0
    //   616: iconst_0
    //   617: iconst_0
    //   618: invokevirtual setCellData : (BBBSSIJIJII)V
    //   621: iinc #1, 1
    //   624: goto -> 502
    //   627: invokestatic currentTimeMillis : ()J
    //   630: lstore #5
    //   632: lload #5
    //   634: lstore_3
    //   635: aload #8
    //   637: ifnull -> 719
    //   640: lload #5
    //   642: lstore_3
    //   643: aload #8
    //   645: getfield a : Z
    //   648: ifeq -> 719
    //   651: lload #5
    //   653: lstore_3
    //   654: aload #8
    //   656: getfield b : J
    //   659: lconst_0
    //   660: lcmp
    //   661: ifle -> 719
    //   664: aload #8
    //   666: getfield b : J
    //   669: lstore_3
    //   670: new java/lang/StringBuilder
    //   673: dup
    //   674: ldc_w 'L-GPS local time is: '
    //   677: invokespecial <init> : (Ljava/lang/String;)V
    //   680: lload_3
    //   681: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   684: invokevirtual toString : ()Ljava/lang/String;
    //   687: invokestatic a : (Ljava/lang/String;)V
    //   690: lload #5
    //   692: lstore_3
    //   693: invokestatic currentTimeMillis : ()J
    //   696: aload #8
    //   698: getfield b : J
    //   701: lsub
    //   702: invokestatic abs : (J)J
    //   705: getstatic com/baidu/trace/az.d : I
    //   708: i2l
    //   709: lcmp
    //   710: ifle -> 719
    //   713: aload #8
    //   715: getfield b : J
    //   718: lstore_3
    //   719: new java/lang/StringBuilder
    //   722: dup
    //   723: ldc_w 'L-GPS locTime is: '
    //   726: invokespecial <init> : (Ljava/lang/String;)V
    //   729: lload_3
    //   730: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   733: invokevirtual toString : ()Ljava/lang/String;
    //   736: invokestatic a : (Ljava/lang/String;)V
    //   739: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   742: astore #7
    //   744: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   747: ldc '_entity_name'
    //   749: invokevirtual getBytes : ()[B
    //   752: aload #7
    //   754: invokevirtual getBytes : ()[B
    //   757: invokevirtual addCustomData : ([B[B)V
    //   760: aload_0
    //   761: lload_3
    //   762: invokespecial a : (J)Ljava/util/ArrayList;
    //   765: astore #7
    //   767: aload #7
    //   769: ifnull -> 824
    //   772: aload #7
    //   774: invokevirtual size : ()I
    //   777: ifle -> 824
    //   780: iconst_0
    //   781: istore_1
    //   782: iload_1
    //   783: aload #7
    //   785: invokevirtual size : ()I
    //   788: if_icmpge -> 824
    //   791: aload #7
    //   793: iload_1
    //   794: invokevirtual get : (I)Ljava/lang/Object;
    //   797: checkcast com/baidu/trace/ac
    //   800: astore #11
    //   802: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   805: aload #11
    //   807: getfield a : [B
    //   810: aload #11
    //   812: getfield b : [B
    //   815: invokevirtual addCustomData : ([B[B)V
    //   818: iinc #1, 1
    //   821: goto -> 782
    //   824: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   827: astore #11
    //   829: lload_3
    //   830: ldc2_w 1000
    //   833: ldiv
    //   834: lstore_3
    //   835: aload #11
    //   837: lload_3
    //   838: l2i
    //   839: invokevirtual buildLocationData : (I)[B
    //   842: astore #11
    //   844: aload #11
    //   846: ifnonnull -> 850
    //   849: return
    //   850: getstatic com/baidu/trace/az.b : I
    //   853: sipush #5000
    //   856: if_icmpgt -> 885
    //   859: aload_0
    //   860: getfield n : Z
    //   863: ifeq -> 885
    //   866: aload #8
    //   868: ifnull -> 885
    //   871: aload #8
    //   873: getfield a : Z
    //   876: ifeq -> 885
    //   879: aload_0
    //   880: iconst_0
    //   881: putfield n : Z
    //   884: return
    //   885: new com/baidu/trace/az$a
    //   888: dup
    //   889: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   892: aload #11
    //   894: lload_3
    //   895: invokespecial <init> : (Ljava/lang/String;[BJ)V
    //   898: astore #11
    //   900: getstatic com/baidu/trace/bn.c : Ljava/util/Deque;
    //   903: ifnull -> 917
    //   906: getstatic com/baidu/trace/bn.c : Ljava/util/Deque;
    //   909: aload #11
    //   911: invokeinterface offer : (Ljava/lang/Object;)Z
    //   916: pop
    //   917: getstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   920: astore #12
    //   922: aload #12
    //   924: ifnull -> 1024
    //   927: aload #12
    //   929: invokevirtual a : ()Z
    //   932: ifne -> 1024
    //   935: aload #11
    //   937: getfield c : J
    //   940: lstore_3
    //   941: aload #8
    //   943: ifnull -> 988
    //   946: aload #8
    //   948: getfield a : Z
    //   951: ifne -> 957
    //   954: goto -> 988
    //   957: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   960: ifnonnull -> 966
    //   963: goto -> 1024
    //   966: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   969: new com/baidu/trace/bb
    //   972: dup
    //   973: aload_0
    //   974: aload #8
    //   976: lload_3
    //   977: invokespecial <init> : (Lcom/baidu/trace/az;Lcom/baidu/trace/am;J)V
    //   980: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   985: goto -> 1024
    //   988: aload_0
    //   989: getfield g : Lcom/baidu/trace/api/entity/LocRequest;
    //   992: ifnonnull -> 1009
    //   995: aload_0
    //   996: new com/baidu/trace/api/entity/LocRequest
    //   999: dup
    //   1000: getstatic com/baidu/trace/ab.b : J
    //   1003: invokespecial <init> : (J)V
    //   1006: putfield g : Lcom/baidu/trace/api/entity/LocRequest;
    //   1009: aload_0
    //   1010: getfield e : Landroid/content/Context;
    //   1013: aload_0
    //   1014: getfield g : Lcom/baidu/trace/api/entity/LocRequest;
    //   1017: aload_0
    //   1018: getfield t : Lcom/baidu/trace/api/entity/OnEntityListener;
    //   1021: invokestatic a : (Landroid/content/Context;Lcom/baidu/trace/api/entity/LocRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
    //   1024: aload #9
    //   1026: ifnull -> 1034
    //   1029: aload #9
    //   1031: invokevirtual clear : ()V
    //   1034: aload #7
    //   1036: ifnull -> 1044
    //   1039: aload #7
    //   1041: invokevirtual clear : ()V
    //   1044: aload #10
    //   1046: ifnull -> 1054
    //   1049: aload #10
    //   1051: invokevirtual clear : ()V
    //   1054: return
  }
  
  public final void a(float paramFloat) {
    ap ap1 = this.j;
    if (ap1 != null)
      ap1.a(paramFloat); 
  }
  
  public final void a(int paramInt) {
    this.r = paramInt;
  }
  
  protected final boolean a(Context paramContext, Handler paramHandler, TraceLocation paramTraceLocation) {
    // Byte code:
    //   0: aload_0
    //   1: getfield o : Z
    //   4: ifeq -> 134
    //   7: aload_0
    //   8: getfield j : Lcom/baidu/trace/ap;
    //   11: astore #4
    //   13: aload #4
    //   15: ifnull -> 134
    //   18: aload #4
    //   20: ifnonnull -> 25
    //   23: iconst_0
    //   24: ireturn
    //   25: new com/baidu/trace/am
    //   28: dup
    //   29: invokespecial <init> : ()V
    //   32: astore_1
    //   33: aload_0
    //   34: getfield j : Lcom/baidu/trace/ap;
    //   37: aload_1
    //   38: sipush #10000
    //   41: invokevirtual a : (Lcom/baidu/trace/am;I)V
    //   44: aload_1
    //   45: getfield a : Z
    //   48: ifeq -> 129
    //   51: aload_3
    //   52: aload_1
    //   53: getfield i : I
    //   56: i2d
    //   57: ldc2_w 600000.0
    //   60: ddiv
    //   61: invokevirtual setLatitude : (D)V
    //   64: aload_3
    //   65: aload_1
    //   66: getfield h : I
    //   69: i2d
    //   70: ldc2_w 600000.0
    //   73: ddiv
    //   74: invokevirtual setLongitude : (D)V
    //   77: aload_3
    //   78: aload_1
    //   79: getfield d : S
    //   82: i2d
    //   83: invokevirtual setRadius : (D)V
    //   86: aload_3
    //   87: aload_1
    //   88: getfield g : S
    //   91: invokevirtual setAltitude : (I)V
    //   94: aload_3
    //   95: aload_1
    //   96: getfield e : B
    //   99: iconst_1
    //   100: ishl
    //   101: i2f
    //   102: invokevirtual setDirection : (F)V
    //   105: aload_3
    //   106: aload_1
    //   107: getfield f : S
    //   110: i2f
    //   111: ldc_w 100.0
    //   114: fdiv
    //   115: invokevirtual setSpeed : (F)V
    //   118: aload_3
    //   119: invokestatic d : ()Ljava/lang/String;
    //   122: invokevirtual setTime : (Ljava/lang/String;)V
    //   125: aload_3
    //   126: invokestatic a : (Lcom/baidu/trace/model/TraceLocation;)V
    //   129: aload_1
    //   130: getfield a : Z
    //   133: ireturn
    //   134: ldc com/baidu/trace/az
    //   136: monitorenter
    //   137: new com/baidu/trace/bc
    //   140: astore_3
    //   141: aload_3
    //   142: aload_0
    //   143: aload_1
    //   144: invokespecial <init> : (Lcom/baidu/trace/az;Landroid/content/Context;)V
    //   147: aload_2
    //   148: aload_3
    //   149: invokevirtual post : (Ljava/lang/Runnable;)Z
    //   152: pop
    //   153: ldc com/baidu/trace/az
    //   155: monitorexit
    //   156: iconst_0
    //   157: ireturn
    //   158: astore_1
    //   159: ldc com/baidu/trace/az
    //   161: monitorexit
    //   162: aload_1
    //   163: athrow
    // Exception table:
    //   from	to	target	type
    //   137	156	158	finally
  }
  
  protected final void b() {
    ap ap1 = this.j;
    if (ap1 != null) {
      ap1.b();
      this.j = null;
    } 
  }
  
  protected final void c() {
    b();
    if (a.a != null && !PreferenceManager.getDefaultSharedPreferences(this.e).getBoolean("same_process", true) && "FinalizableDelegatedExecutorService".equals(a.a.getClass().getSimpleName()))
      a.a(); 
    aa aa1 = this.h;
    if (aa1 != null) {
      aa1.b();
      this.h = null;
    } 
    r r1 = this.i;
    if (r1 != null) {
      r1.b();
      this.i = null;
    } 
    ArrayList<bo> arrayList1 = this.l;
    if (arrayList1 != null) {
      arrayList1.clear();
      this.l = null;
    } 
    ArrayList<i> arrayList = this.m;
    if (arrayList != null) {
      arrayList.clear();
      this.m = null;
    } 
    if (this.k != null)
      this.k = null; 
    if (this.e != null)
      this.e = null; 
    WeakReference<LBSTraceService> weakReference = this.f;
    if (weakReference != null) {
      weakReference.clear();
      this.f = null;
    } 
    if (this.s != null)
      this.s = null; 
    ao ao1 = a;
    if (ao1 != null) {
      ao1.b();
      a = null;
    } 
    TraceJniInterface.clearTrackData();
  }
  
  protected final void d() {
    this.q = true;
    this.p = true;
    this.o = false;
  }
  
  protected final void e() {
    this.p = false;
    this.q = false;
    this.o = true;
  }
  
  public final float f() {
    ap ap1 = this.j;
    return (ap1 != null) ? ap1.a() : 0.0F;
  }
  
  public static final class a {
    public String a;
    
    public byte[] b;
    
    public long c;
    
    public a(String param1String, byte[] param1ArrayOfbyte, long param1Long) {
      this.a = param1String;
      this.b = param1ArrayOfbyte;
      this.c = param1Long;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\az.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */