package com.baidu.trace;

import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.baidu.trace.a.a;
import com.baidu.trace.b.g;
import java.lang.ref.WeakReference;
import java.util.Deque;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.Map;
import java.util.Queue;

public final class bn extends Thread {
  protected static int b = az.b;
  
  protected static Deque<az.a> c;
  
  protected static boolean d = false;
  
  protected static int f = 0;
  
  protected static boolean g = false;
  
  protected static boolean h = false;
  
  protected static int i = 30000;
  
  private static Handler n;
  
  private static Map<Integer, Integer> q;
  
  private static Map<Integer, Queue<az.a>> r;
  
  protected az a = null;
  
  protected boolean e = false;
  
  private Context j = null;
  
  private WeakReference<LBSTraceService> k = null;
  
  private a l = null;
  
  private b m = null;
  
  private int o = 0;
  
  private long p = 0L;
  
  private boolean s = false;
  
  private boolean t = false;
  
  private long u = 0L;
  
  private long v = System.currentTimeMillis();
  
  private long w = System.currentTimeMillis();
  
  public bn(LBSTraceService paramLBSTraceService) {
    WeakReference<LBSTraceService> weakReference = new WeakReference<>(paramLBSTraceService);
    this.k = weakReference;
    n = ((LBSTraceService)weakReference.get()).getTraceHandler();
    this.j = ((LBSTraceService)this.k.get()).getServiceContext();
    this.a = new az(this.k, n);
    this.m = new b(null);
    q = new LinkedHashMap<>();
    r = new LinkedHashMap<>();
    c = new LinkedList<>();
  }
  
  protected static void a(int paramInt) {
    r.remove(Integer.valueOf(paramInt));
    q.remove(Integer.valueOf(paramInt));
  }
  
  protected static void a(int paramInt1, int paramInt2) {
    char c;
    if (n == null)
      return; 
    Bundle bundle = new Bundle();
    Handler handler = n;
    if (paramInt1 <= 0) {
      c = 'À';
    } else {
      c = '¿';
    } 
    Message message = handler.obtainMessage(c);
    message.arg1 = c;
    bundle.putInt("length", paramInt2);
    bundle.putInt("time", paramInt1);
    message.setData(bundle);
    message.sendToTarget();
  }
  
  protected static void a(int paramInt, Queue<az.a> paramQueue) {
    r.put(Integer.valueOf(paramInt), paramQueue);
    q.put(Integer.valueOf(paramInt), Integer.valueOf(g.a()));
  }
  
  protected static void a(Handler paramHandler) {
    if (g.d > 0 && ab.s == 1 && g.a() - g.d > 60 && paramHandler != null)
      paramHandler.obtainMessage(4).sendToTarget(); 
  }
  
  protected static void a(boolean paramBoolean) {
    Map<Integer, Queue<az.a>> map = r;
    if (map != null && map.size() != 0) {
      Iterator<Map.Entry> iterator = r.entrySet().iterator();
      while (true) {
        if (iterator.hasNext()) {
          Map.Entry entry = iterator.next();
          if (entry == null)
            continue; 
          Queue<az.a> queue = (Queue)entry.getValue();
          Integer integer1 = (Integer)entry.getKey();
          if (queue == null || integer1 == null)
            continue; 
          Integer integer2 = q.get(integer1);
          if (integer2 == null)
            continue; 
          int i = g.a();
          if (paramBoolean && (i - integer2.intValue()) < bf.b) {
            queue.clear();
            return;
          } 
          while (queue.size() > 0) {
            az.a a1 = queue.poll();
            bf.a.offerLast(a1);
          } 
          try {
            q.remove(integer1);
            iterator.remove();
          } catch (Exception exception) {}
          continue;
        } 
        return;
      } 
    } 
  }
  
  protected static void b() {
    Map<Integer, Integer> map1 = q;
    if (map1 != null) {
      map1.clear();
      q = null;
    } 
    Map<Integer, Queue<az.a>> map = r;
    if (map != null) {
      map.clear();
      r = null;
    } 
    Deque<az.a> deque = c;
    if (deque != null) {
      deque.clear();
      c = null;
    } 
  }
  
  protected static void d() {
    int i;
    int j = i / az.b;
    if (az.b <= ab.p * 1000) {
      i = az.b;
    } else {
      i = az.b / 5000 * 5000;
      az.b = i;
      if (i % ab.p * 1000 == 0) {
        i = ab.p * 1000;
      } else {
        b = 5000;
        i = az.b * j;
      } 
    } 
    b = i;
    i = az.b * j;
  }
  
  protected static int e() {
    byte b1;
    Deque<az.a> deque = c;
    if (deque != null) {
      b1 = deque.size();
    } else {
      b1 = 0;
    } 
    int i = b1;
    if (bf.a != null)
      i = b1 + bf.a.size(); 
    return i;
  }
  
  private static void f() {
    byte[] arrayOfByte = TraceJniInterface.a().buildHeartbeatData();
    if (arrayOfByte != null)
      a.a(arrayOfByte, n); 
  }
  
  private static boolean g() {
    int i = g.a();
    byte[] arrayOfByte = bg.a((short)9, i);
    if (arrayOfByte != null && arrayOfByte.length > 0) {
      bf.a(i);
      a.a(arrayOfByte, n);
      return true;
    } 
    bf.c();
    return false;
  }
  
  protected final void a() {
    f = 0;
    g = false;
    h = false;
    d = false;
    this.t = false;
    this.s = false;
    this.e = false;
  }
  
  protected final void a(long paramLong) {
    this.p = 0L;
  }
  
  protected final void a(boolean paramBoolean1, boolean paramBoolean2) {
    this.t = paramBoolean1;
    this.s = paramBoolean2;
    if (!paramBoolean2)
      this.o = 0; 
  }
  
  protected final void c() {
    a a1 = this.l;
    if (a1 != null) {
      b b1 = this.m;
      if (b1 != null) {
        a1.removeCallbacks(b1);
        this.l.getLooper().quitSafely();
      } 
    } 
    this.m = null;
    this.l = null;
  }
  
  public final void run() {
    Looper.prepare();
    a a1 = new a();
    this.l = a1;
    a1.post(this.m);
    Looper.loop();
  }
  
  static final class a extends Handler {
    public final void handleMessage(Message param1Message) {
      super.handleMessage(param1Message);
    }
  }
  
  final class b implements Runnable {
    private bn a;
    
    private b(bn this$0) {}
    
    public final void run() {
      // Byte code:
      //   0: getstatic com/baidu/trace/bn.d : Z
      //   3: ifeq -> 71
      //   6: aload_0
      //   7: getfield a : Lcom/baidu/trace/bn;
      //   10: invokestatic -$$Nest$fgett : (Lcom/baidu/trace/bn;)Z
      //   13: ifeq -> 22
      //   16: invokestatic -$$Nest$sfgetn : ()Landroid/os/Handler;
      //   19: invokestatic a : (Landroid/os/Handler;)V
      //   22: aload_0
      //   23: getfield a : Lcom/baidu/trace/bn;
      //   26: getfield a : Lcom/baidu/trace/az;
      //   29: ifnull -> 71
      //   32: invokestatic currentTimeMillis : ()J
      //   35: aload_0
      //   36: getfield a : Lcom/baidu/trace/bn;
      //   39: invokestatic -$$Nest$fgetu : (Lcom/baidu/trace/bn;)J
      //   42: lsub
      //   43: getstatic com/baidu/trace/az.b : I
      //   46: i2l
      //   47: lcmp
      //   48: iflt -> 71
      //   51: aload_0
      //   52: getfield a : Lcom/baidu/trace/bn;
      //   55: invokestatic currentTimeMillis : ()J
      //   58: invokestatic -$$Nest$fputu : (Lcom/baidu/trace/bn;J)V
      //   61: aload_0
      //   62: getfield a : Lcom/baidu/trace/bn;
      //   65: getfield a : Lcom/baidu/trace/az;
      //   68: invokevirtual a : ()V
      //   71: aload_0
      //   72: getfield a : Lcom/baidu/trace/bn;
      //   75: invokestatic -$$Nest$fgets : (Lcom/baidu/trace/bn;)Z
      //   78: ifeq -> 297
      //   81: aload_0
      //   82: getfield a : Lcom/baidu/trace/bn;
      //   85: astore #4
      //   87: aload #4
      //   89: aload #4
      //   91: invokestatic -$$Nest$fgeto : (Lcom/baidu/trace/bn;)I
      //   94: iconst_1
      //   95: iadd
      //   96: invokestatic -$$Nest$fputo : (Lcom/baidu/trace/bn;I)V
      //   99: getstatic com/baidu/trace/bn.c : Ljava/util/Deque;
      //   102: ifnull -> 117
      //   105: getstatic com/baidu/trace/bn.c : Ljava/util/Deque;
      //   108: invokeinterface size : ()I
      //   113: istore_1
      //   114: goto -> 119
      //   117: iconst_0
      //   118: istore_1
      //   119: iload_1
      //   120: ifle -> 176
      //   123: ldc 60000
      //   125: aload_0
      //   126: getfield a : Lcom/baidu/trace/bn;
      //   129: invokestatic -$$Nest$fgeto : (Lcom/baidu/trace/bn;)I
      //   132: getstatic com/baidu/trace/az.b : I
      //   135: imul
      //   136: if_icmpeq -> 149
      //   139: iload_1
      //   140: ldc 60000
      //   142: getstatic com/baidu/trace/az.b : I
      //   145: idiv
      //   146: if_icmplt -> 184
      //   149: aload_0
      //   150: getfield a : Lcom/baidu/trace/bn;
      //   153: iconst_0
      //   154: invokestatic -$$Nest$fputo : (Lcom/baidu/trace/bn;I)V
      //   157: iconst_0
      //   158: invokestatic a : (Z)V
      //   161: iconst_0
      //   162: invokestatic a : (Z)V
      //   165: iconst_1
      //   166: putstatic com/baidu/trace/bn.g : Z
      //   169: iconst_1
      //   170: putstatic com/baidu/trace/bn.h : Z
      //   173: goto -> 184
      //   176: aload_0
      //   177: getfield a : Lcom/baidu/trace/bn;
      //   180: iconst_0
      //   181: invokestatic -$$Nest$fputo : (Lcom/baidu/trace/bn;I)V
      //   184: lconst_0
      //   185: aload_0
      //   186: getfield a : Lcom/baidu/trace/bn;
      //   189: invokestatic -$$Nest$fgetp : (Lcom/baidu/trace/bn;)J
      //   192: lcmp
      //   193: ifne -> 207
      //   196: aload_0
      //   197: getfield a : Lcom/baidu/trace/bn;
      //   200: invokestatic a : ()I
      //   203: i2l
      //   204: invokestatic -$$Nest$fputp : (Lcom/baidu/trace/bn;J)V
      //   207: invokestatic a : ()I
      //   210: i2l
      //   211: aload_0
      //   212: getfield a : Lcom/baidu/trace/bn;
      //   215: invokestatic -$$Nest$fgetp : (Lcom/baidu/trace/bn;)J
      //   218: lsub
      //   219: ldc2_w 900
      //   222: lcmp
      //   223: iflt -> 270
      //   226: aload_0
      //   227: getfield a : Lcom/baidu/trace/bn;
      //   230: invokestatic -$$Nest$fgetj : (Lcom/baidu/trace/bn;)Landroid/content/Context;
      //   233: ifnull -> 270
      //   236: aload_0
      //   237: getfield a : Lcom/baidu/trace/bn;
      //   240: invokestatic a : ()I
      //   243: i2l
      //   244: invokestatic -$$Nest$fputp : (Lcom/baidu/trace/bn;J)V
      //   247: new android/content/Intent
      //   250: dup
      //   251: ldc 'com.baidu.trace.action.SOCKET_RECONNECT'
      //   253: invokespecial <init> : (Ljava/lang/String;)V
      //   256: astore #4
      //   258: aload_0
      //   259: getfield a : Lcom/baidu/trace/bn;
      //   262: invokestatic -$$Nest$fgetj : (Lcom/baidu/trace/bn;)Landroid/content/Context;
      //   265: aload #4
      //   267: invokevirtual sendBroadcast : (Landroid/content/Intent;)V
      //   270: aload_0
      //   271: getfield a : Lcom/baidu/trace/bn;
      //   274: invokestatic -$$Nest$fgetl : (Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
      //   277: ifnull -> 296
      //   280: aload_0
      //   281: getfield a : Lcom/baidu/trace/bn;
      //   284: invokestatic -$$Nest$fgetl : (Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
      //   287: aload_0
      //   288: getstatic com/baidu/trace/bn.b : I
      //   291: i2l
      //   292: invokevirtual postDelayed : (Ljava/lang/Runnable;J)Z
      //   295: pop
      //   296: return
      //   297: aload_0
      //   298: getfield a : Lcom/baidu/trace/bn;
      //   301: invokestatic -$$Nest$fgett : (Lcom/baidu/trace/bn;)Z
      //   304: ifeq -> 553
      //   307: aload_0
      //   308: getfield a : Lcom/baidu/trace/bn;
      //   311: iconst_0
      //   312: invokestatic -$$Nest$fputo : (Lcom/baidu/trace/bn;I)V
      //   315: iconst_1
      //   316: invokestatic a : (Z)V
      //   319: invokestatic e : ()I
      //   322: istore_3
      //   323: getstatic com/baidu/trace/bn.b : I
      //   326: istore_2
      //   327: getstatic com/baidu/trace/bn.g : Z
      //   330: ifne -> 349
      //   333: iload_2
      //   334: istore_1
      //   335: getstatic com/baidu/trace/bn.d : Z
      //   338: ifne -> 353
      //   341: iload_2
      //   342: istore_1
      //   343: getstatic com/baidu/trace/bn.h : Z
      //   346: ifeq -> 353
      //   349: sipush #2000
      //   352: istore_1
      //   353: iload_3
      //   354: getstatic com/baidu/trace/bn.i : I
      //   357: getstatic com/baidu/trace/az.b : I
      //   360: idiv
      //   361: if_icmpge -> 486
      //   364: getstatic com/baidu/trace/bn.d : Z
      //   367: ifne -> 379
      //   370: getstatic com/baidu/trace/bn.h : Z
      //   373: ifeq -> 379
      //   376: goto -> 486
      //   379: invokestatic currentTimeMillis : ()J
      //   382: aload_0
      //   383: getfield a : Lcom/baidu/trace/bn;
      //   386: invokestatic -$$Nest$fgetv : (Lcom/baidu/trace/bn;)J
      //   389: lsub
      //   390: getstatic com/baidu/trace/bn.i : I
      //   393: i2l
      //   394: lcmp
      //   395: iflt -> 447
      //   398: aload_0
      //   399: getfield a : Lcom/baidu/trace/bn;
      //   402: invokestatic currentTimeMillis : ()J
      //   405: invokestatic -$$Nest$fputv : (Lcom/baidu/trace/bn;J)V
      //   408: iload_3
      //   409: ifle -> 421
      //   412: invokestatic -$$Nest$smg : ()Z
      //   415: ifne -> 538
      //   418: goto -> 470
      //   421: invokestatic currentTimeMillis : ()J
      //   424: aload_0
      //   425: getfield a : Lcom/baidu/trace/bn;
      //   428: invokestatic -$$Nest$fgetw : (Lcom/baidu/trace/bn;)J
      //   431: lsub
      //   432: getstatic com/baidu/trace/ab.p : B
      //   435: sipush #1000
      //   438: imul
      //   439: i2l
      //   440: lcmp
      //   441: iflt -> 538
      //   444: goto -> 470
      //   447: invokestatic currentTimeMillis : ()J
      //   450: aload_0
      //   451: getfield a : Lcom/baidu/trace/bn;
      //   454: invokestatic -$$Nest$fgetw : (Lcom/baidu/trace/bn;)J
      //   457: lsub
      //   458: getstatic com/baidu/trace/ab.p : B
      //   461: sipush #1000
      //   464: imul
      //   465: i2l
      //   466: lcmp
      //   467: iflt -> 538
      //   470: aload_0
      //   471: getfield a : Lcom/baidu/trace/bn;
      //   474: invokestatic currentTimeMillis : ()J
      //   477: invokestatic -$$Nest$fputw : (Lcom/baidu/trace/bn;J)V
      //   480: invokestatic -$$Nest$smf : ()V
      //   483: goto -> 538
      //   486: invokestatic -$$Nest$smg : ()Z
      //   489: ifne -> 528
      //   492: invokestatic currentTimeMillis : ()J
      //   495: aload_0
      //   496: getfield a : Lcom/baidu/trace/bn;
      //   499: invokestatic -$$Nest$fgetw : (Lcom/baidu/trace/bn;)J
      //   502: lsub
      //   503: getstatic com/baidu/trace/ab.p : B
      //   506: sipush #1000
      //   509: imul
      //   510: i2l
      //   511: lcmp
      //   512: iflt -> 528
      //   515: aload_0
      //   516: getfield a : Lcom/baidu/trace/bn;
      //   519: invokestatic currentTimeMillis : ()J
      //   522: invokestatic -$$Nest$fputw : (Lcom/baidu/trace/bn;J)V
      //   525: invokestatic -$$Nest$smf : ()V
      //   528: aload_0
      //   529: getfield a : Lcom/baidu/trace/bn;
      //   532: invokestatic currentTimeMillis : ()J
      //   535: invokestatic -$$Nest$fputv : (Lcom/baidu/trace/bn;J)V
      //   538: aload_0
      //   539: getfield a : Lcom/baidu/trace/bn;
      //   542: invokestatic -$$Nest$fgetl : (Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
      //   545: aload_0
      //   546: iload_1
      //   547: i2l
      //   548: invokevirtual postDelayed : (Ljava/lang/Runnable;J)Z
      //   551: pop
      //   552: return
      //   553: aload_0
      //   554: getfield a : Lcom/baidu/trace/bn;
      //   557: getfield e : Z
      //   560: ifeq -> 774
      //   563: iconst_1
      //   564: invokestatic a : (Z)V
      //   567: invokestatic e : ()I
      //   570: istore_1
      //   571: iload_1
      //   572: ifgt -> 672
      //   575: getstatic com/baidu/trace/bn.h : Z
      //   578: ifeq -> 584
      //   581: goto -> 672
      //   584: bipush #12
      //   586: invokestatic a : ()I
      //   589: invokestatic a : (SI)[B
      //   592: astore #4
      //   594: aload #4
      //   596: ifnull -> 639
      //   599: aload_0
      //   600: getfield a : Lcom/baidu/trace/bn;
      //   603: invokestatic -$$Nest$fgetj : (Lcom/baidu/trace/bn;)Landroid/content/Context;
      //   606: invokestatic a : (Landroid/content/Context;)Z
      //   609: ifeq -> 639
      //   612: invokestatic d : ()Z
      //   615: ifeq -> 639
      //   618: invokestatic a : ()I
      //   621: putstatic com/baidu/trace/bn.f : I
      //   624: invokestatic -$$Nest$sfgetn : ()Landroid/os/Handler;
      //   627: invokestatic a : (Landroid/os/Handler;)V
      //   630: aload #4
      //   632: invokestatic -$$Nest$sfgetn : ()Landroid/os/Handler;
      //   635: invokestatic a : ([BLandroid/os/Handler;)V
      //   638: return
      //   639: invokestatic -$$Nest$sfgetn : ()Landroid/os/Handler;
      //   642: ifnull -> 774
      //   645: invokestatic -$$Nest$sfgetn : ()Landroid/os/Handler;
      //   648: sipush #141
      //   651: invokevirtual obtainMessage : (I)Landroid/os/Message;
      //   654: astore #4
      //   656: aload #4
      //   658: sipush #141
      //   661: putfield arg1 : I
      //   664: aload #4
      //   666: invokevirtual sendToTarget : ()V
      //   669: goto -> 774
      //   672: aload_0
      //   673: getfield a : Lcom/baidu/trace/bn;
      //   676: invokestatic -$$Nest$fgetj : (Lcom/baidu/trace/bn;)Landroid/content/Context;
      //   679: invokestatic a : (Landroid/content/Context;)Z
      //   682: ifeq -> 716
      //   685: invokestatic d : ()Z
      //   688: ifeq -> 716
      //   691: invokestatic -$$Nest$smg : ()Z
      //   694: ifne -> 700
      //   697: invokestatic -$$Nest$smf : ()V
      //   700: aload_0
      //   701: getfield a : Lcom/baidu/trace/bn;
      //   704: invokestatic -$$Nest$fgetl : (Lcom/baidu/trace/bn;)Lcom/baidu/trace/bn$a;
      //   707: aload_0
      //   708: ldc2_w 2000
      //   711: invokevirtual postDelayed : (Ljava/lang/Runnable;J)Z
      //   714: pop
      //   715: return
      //   716: iconst_0
      //   717: invokestatic a : (Z)V
      //   720: invokestatic -$$Nest$sfgetn : ()Landroid/os/Handler;
      //   723: ifnull -> 774
      //   726: invokestatic -$$Nest$sfgetn : ()Landroid/os/Handler;
      //   729: sipush #141
      //   732: invokevirtual obtainMessage : (I)Landroid/os/Message;
      //   735: astore #4
      //   737: iload_1
      //   738: ifgt -> 761
      //   741: getstatic com/baidu/trace/bn.h : Z
      //   744: ifeq -> 750
      //   747: goto -> 761
      //   750: aload #4
      //   752: sipush #141
      //   755: putfield arg1 : I
      //   758: goto -> 769
      //   761: aload #4
      //   763: sipush #143
      //   766: putfield arg1 : I
      //   769: aload #4
      //   771: invokevirtual sendToTarget : ()V
      //   774: return
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bn.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */