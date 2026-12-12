package com.baidu.trace;

import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.os.RemoteException;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import com.baidu.lbsapi.auth.tracesdk.LBSAuthManager;
import com.baidu.trace.a.c;
import com.baidu.trace.a.d;
import com.baidu.trace.api.fence.CircleFence;
import com.baidu.trace.api.fence.Fence;
import com.baidu.trace.b.a;
import com.baidu.trace.b.g;
import com.baidu.trace.b.h;
import com.baidu.trace.b.j;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LocationMode;
import com.baidu.trace.model.ProtocolType;
import com.baidu.trace.model.TraceLocation;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import org.json.JSONException;
import org.json.JSONObject;

public final class LBSTraceService extends Service {
  private a a = new a(this);
  
  private ServiceBinder b = new ServiceBinder(this);
  
  private d c = null;
  
  private bn d = null;
  
  private Context e;
  
  private u f;
  
  private boolean g = false;
  
  private IListener h = null;
  
  private boolean i = false;
  
  private boolean j = false;
  
  private c k = new c();
  
  private int l = LocationMode.High_Accuracy.ordinal();
  
  private int m = ProtocolType.HTTPS.ordinal();
  
  private ServiceState n = ServiceState.NOT_START;
  
  private static HashMap<String, String> a(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return null; 
    try {
      String[] arrayOfString = paramString.split("-\\|-");
      if (arrayOfString != null && arrayOfString.length >= 10) {
        HashMap<Object, Object> hashMap = new HashMap<>();
        hashMap.put("ak", arrayOfString[0]);
        hashMap.put("serviceId", arrayOfString[1]);
        hashMap.put("entityName", arrayOfString[2]);
        hashMap.put("mcode", arrayOfString[3]);
        hashMap.put("pcn", arrayOfString[4]);
        hashMap.put("md", arrayOfString[5]);
        hashMap.put("cpu", arrayOfString[6]);
        hashMap.put("locationMode", arrayOfString[7]);
        hashMap.put("protocolType", arrayOfString[8]);
        hashMap.put("isNeedObjectStorage", arrayOfString[9]);
        return (HashMap)hashMap;
      } 
    } catch (Exception exception) {}
    return null;
  }
  
  private void a(boolean paramBoolean1, boolean paramBoolean2) {
    if (Trace.b != 30 && Trace.b >= 2)
      bn.i = Trace.b * 1000; 
    if (Trace.a != 5 && Trace.a >= az.c)
      az.b = Trace.a * 1000; 
    bn.d();
    bn bn1 = this.d;
    if (bn1 != null) {
      if (bn1.isAlive()) {
        this.d.a(paramBoolean1, paramBoolean2);
        return;
      } 
      this.d.c();
      this.d = null;
    } 
    bn1 = new bn(this);
    this.d = bn1;
    bn1.a(paramBoolean1, paramBoolean2);
    this.d.start();
  }
  
  private boolean a(int paramInt, long paramLong) {
    u u1 = this.f;
    if (u1 != null) {
      object = u1.a("pushInfo");
    } else {
      u1 = null;
    } 
    if (u1 == null) {
      object = paramLong + "_" + paramInt + ";";
      this.f.a("pushInfo", (String)object);
      this.f.a();
      return true;
    } 
    String[] arrayOfString = object.split(";");
    int i = arrayOfString.length;
    byte b = 0;
    while (true) {
      String str;
      if (b < i) {
        str = arrayOfString[b];
        if (TextUtils.isEmpty(str))
          return true; 
        String[] arrayOfString1 = str.split("_");
        if (arrayOfString1.length < 2) {
          object1 = new StringBuilder();
        } else {
          StringBuilder stringBuilder = object1[0];
          try {
            long l = Long.valueOf((String)stringBuilder).longValue();
            int j = Integer.valueOf((String)object1[1]).intValue();
            if (paramInt == j)
              return false; 
            object1 = object;
            if (paramLong - l >= 900L) {
              object1 = new StringBuilder();
            } else {
              continue;
            } 
            object1 = object.replace(object1.append(str).append(";").toString(), "");
          } catch (Exception object) {
            return false;
          } 
          continue;
        } 
      } else {
        break;
      } 
      Object object1 = object.replace(object1.append(str).append(";").toString(), "");
      b++;
      object = SYNTHETIC_LOCAL_VARIABLE_10;
    } 
    object = object + paramLong + "_" + paramInt + ";";
    this.f.a("pushInfo", (String)object);
    this.f.a();
    return true;
  }
  
  private boolean[] a(Intent paramIntent) {
    // Byte code:
    //   0: aload_1
    //   1: ifnonnull -> 18
    //   4: iconst_2
    //   5: newarray boolean
    //   7: dup
    //   8: iconst_0
    //   9: ldc 0
    //   11: bastore
    //   12: dup
    //   13: iconst_1
    //   14: ldc 0
    //   16: bastore
    //   17: areturn
    //   18: aload_1
    //   19: ldc_w 'initData'
    //   22: invokevirtual hasExtra : (Ljava/lang/String;)Z
    //   25: ifeq -> 39
    //   28: aload_1
    //   29: ldc_w 'initData'
    //   32: invokevirtual getBundleExtra : (Ljava/lang/String;)Landroid/os/Bundle;
    //   35: astore_1
    //   36: goto -> 41
    //   39: aconst_null
    //   40: astore_1
    //   41: aload_1
    //   42: ifnonnull -> 59
    //   45: iconst_2
    //   46: newarray boolean
    //   48: dup
    //   49: iconst_0
    //   50: ldc 0
    //   52: bastore
    //   53: dup
    //   54: iconst_1
    //   55: ldc 0
    //   57: bastore
    //   58: areturn
    //   59: aload_1
    //   60: ldc_w 'notification'
    //   63: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   66: ifeq -> 95
    //   69: aload_0
    //   70: iconst_1
    //   71: aload_1
    //   72: ldc_w 'notification'
    //   75: invokevirtual getParcelable : (Ljava/lang/String;)Landroid/os/Parcelable;
    //   78: checkcast android/app/Notification
    //   81: invokevirtual startForeground : (ILandroid/app/Notification;)V
    //   84: goto -> 95
    //   87: astore #6
    //   89: ldc_w 'startForeground failed, requires android.permission.FOREGROUND_SERVICE'
    //   92: invokestatic b : (Ljava/lang/String;)V
    //   95: aload_1
    //   96: ldc 'locationMode'
    //   98: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   101: ifeq -> 114
    //   104: aload_0
    //   105: aload_1
    //   106: ldc 'locationMode'
    //   108: invokevirtual getInt : (Ljava/lang/String;)I
    //   111: putfield l : I
    //   114: aload_1
    //   115: ldc 'protocolType'
    //   117: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   120: ifeq -> 133
    //   123: aload_0
    //   124: aload_1
    //   125: ldc 'protocolType'
    //   127: invokevirtual getInt : (Ljava/lang/String;)I
    //   130: putfield m : I
    //   133: aload_1
    //   134: ldc_w 'gatherInterval'
    //   137: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   140: ifeq -> 153
    //   143: aload_1
    //   144: ldc_w 'gatherInterval'
    //   147: invokevirtual getInt : (Ljava/lang/String;)I
    //   150: putstatic com/baidu/trace/Trace.a : I
    //   153: aload_1
    //   154: ldc_w 'packInterval'
    //   157: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   160: ifeq -> 173
    //   163: aload_1
    //   164: ldc_w 'packInterval'
    //   167: invokevirtual getInt : (Ljava/lang/String;)I
    //   170: putstatic com/baidu/trace/Trace.b : I
    //   173: aload_1
    //   174: ldc_w 'cacheSize'
    //   177: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   180: ifeq -> 201
    //   183: aload_1
    //   184: ldc_w 'cacheSize'
    //   187: invokevirtual getInt : (Ljava/lang/String;)I
    //   190: putstatic com/baidu/trace/Trace.c : I
    //   193: aload_0
    //   194: getstatic com/baidu/trace/Trace.c : I
    //   197: invokevirtual b : (I)Z
    //   200: pop
    //   201: aload_1
    //   202: ldc_w 'locTimeOffset'
    //   205: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   208: ifeq -> 221
    //   211: aload_1
    //   212: ldc_w 'locTimeOffset'
    //   215: invokevirtual getInt : (Ljava/lang/String;)I
    //   218: putstatic com/baidu/trace/az.d : I
    //   221: aload_1
    //   222: ldc 'ak'
    //   224: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   227: istore_2
    //   228: ldc ''
    //   230: astore #9
    //   232: iload_2
    //   233: ifeq -> 247
    //   236: aload_1
    //   237: ldc 'ak'
    //   239: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   242: astore #6
    //   244: goto -> 251
    //   247: ldc ''
    //   249: astore #6
    //   251: aload_1
    //   252: ldc 'serviceId'
    //   254: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   257: ifeq -> 271
    //   260: aload_1
    //   261: ldc 'serviceId'
    //   263: invokevirtual getLong : (Ljava/lang/String;)J
    //   266: lstore #4
    //   268: goto -> 274
    //   271: lconst_0
    //   272: lstore #4
    //   274: aload_1
    //   275: ldc 'entityName'
    //   277: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   280: ifeq -> 294
    //   283: aload_1
    //   284: ldc 'entityName'
    //   286: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   289: astore #7
    //   291: goto -> 298
    //   294: ldc ''
    //   296: astore #7
    //   298: aload_1
    //   299: ldc 'mcode'
    //   301: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   304: ifeq -> 318
    //   307: aload_1
    //   308: ldc 'mcode'
    //   310: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   313: astore #8
    //   315: goto -> 322
    //   318: ldc ''
    //   320: astore #8
    //   322: aload_1
    //   323: ldc 'pcn'
    //   325: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   328: ifeq -> 339
    //   331: aload_1
    //   332: ldc 'pcn'
    //   334: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   337: astore #9
    //   339: aload_1
    //   340: ldc 'isNeedObjectStorage'
    //   342: invokevirtual containsKey : (Ljava/lang/String;)Z
    //   345: ifeq -> 369
    //   348: aload_1
    //   349: ldc 'isNeedObjectStorage'
    //   351: invokevirtual getBoolean : (Ljava/lang/String;)Z
    //   354: istore_2
    //   355: aload_0
    //   356: getfield g : Z
    //   359: istore_3
    //   360: aload_0
    //   361: iload_2
    //   362: putfield g : Z
    //   365: iload_3
    //   366: ifeq -> 371
    //   369: iconst_0
    //   370: istore_2
    //   371: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   374: aload #7
    //   376: invokevirtual equals : (Ljava/lang/Object;)Z
    //   379: ifeq -> 406
    //   382: lload #4
    //   384: getstatic com/baidu/trace/ab.b : J
    //   387: lcmp
    //   388: ifeq -> 394
    //   391: goto -> 406
    //   394: iconst_2
    //   395: newarray boolean
    //   397: dup
    //   398: iconst_0
    //   399: iconst_0
    //   400: bastore
    //   401: dup
    //   402: iconst_1
    //   403: iload_2
    //   404: bastore
    //   405: areturn
    //   406: aload #6
    //   408: putstatic com/baidu/trace/ab.a : Ljava/lang/String;
    //   411: lload #4
    //   413: putstatic com/baidu/trace/ab.b : J
    //   416: aload #7
    //   418: putstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   421: aload #8
    //   423: putstatic com/baidu/trace/ab.d : Ljava/lang/String;
    //   426: aload #9
    //   428: putstatic com/baidu/trace/ab.e : Ljava/lang/String;
    //   431: getstatic com/baidu/trace/b/h.a : Ljava/lang/String;
    //   434: putstatic com/baidu/trace/ab.l : Ljava/lang/String;
    //   437: getstatic com/baidu/trace/b/h.b : Ljava/lang/String;
    //   440: putstatic com/baidu/trace/ab.m : Ljava/lang/String;
    //   443: aload_0
    //   444: invokevirtual g : ()V
    //   447: new java/lang/StringBuffer
    //   450: dup
    //   451: invokespecial <init> : ()V
    //   454: astore_1
    //   455: aload_1
    //   456: getstatic com/baidu/trace/ab.a : Ljava/lang/String;
    //   459: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   462: ldc_w '-|-'
    //   465: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   468: getstatic com/baidu/trace/ab.b : J
    //   471: invokevirtual append : (J)Ljava/lang/StringBuffer;
    //   474: ldc_w '-|-'
    //   477: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   480: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   483: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   486: ldc_w '-|-'
    //   489: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   492: getstatic com/baidu/trace/ab.d : Ljava/lang/String;
    //   495: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   498: ldc_w '-|-'
    //   501: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   504: getstatic com/baidu/trace/ab.e : Ljava/lang/String;
    //   507: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   510: ldc_w '-|-'
    //   513: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   516: getstatic com/baidu/trace/ab.l : Ljava/lang/String;
    //   519: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   522: ldc_w '-|-'
    //   525: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   528: getstatic com/baidu/trace/ab.m : Ljava/lang/String;
    //   531: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   534: ldc_w '-|-'
    //   537: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   540: aload_0
    //   541: getfield l : I
    //   544: invokevirtual append : (I)Ljava/lang/StringBuffer;
    //   547: ldc_w '-|-'
    //   550: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   553: aload_0
    //   554: getfield m : I
    //   557: invokevirtual append : (I)Ljava/lang/StringBuffer;
    //   560: ldc_w '-|-'
    //   563: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   566: aload_0
    //   567: getfield g : Z
    //   570: invokevirtual append : (Z)Ljava/lang/StringBuffer;
    //   573: pop
    //   574: aload_1
    //   575: invokevirtual toString : ()Ljava/lang/String;
    //   578: astore_1
    //   579: aload_0
    //   580: getfield f : Lcom/baidu/trace/u;
    //   583: astore #6
    //   585: aload #6
    //   587: ifnonnull -> 593
    //   590: goto -> 609
    //   593: aload #6
    //   595: ldc_w 'client'
    //   598: aload_1
    //   599: invokevirtual a : (Ljava/lang/String;Ljava/lang/String;)V
    //   602: aload_0
    //   603: getfield f : Lcom/baidu/trace/u;
    //   606: invokevirtual a : ()V
    //   609: iconst_2
    //   610: newarray boolean
    //   612: dup
    //   613: iconst_0
    //   614: ldc_w 1
    //   617: bastore
    //   618: dup
    //   619: iconst_1
    //   620: ldc 0
    //   622: bastore
    //   623: areturn
    // Exception table:
    //   from	to	target	type
    //   69	84	87	java/lang/Exception
  }
  
  private void b(boolean paramBoolean1, boolean paramBoolean2) {
    bn bn1 = this.d;
    if (bn1 != null) {
      bn1.a(paramBoolean1, paramBoolean2);
      return;
    } 
    a(paramBoolean1, paramBoolean2);
  }
  
  private void f(int paramInt) {
    IListener iListener = this.h;
    if (iListener != null) {
      try {
        iListener.startTraceCallback(19);
      } catch (RemoteException remoteException) {}
      this.i = false;
    } else {
      this.i = true;
    } 
    this.n = ServiceState.LOGGING;
    if (this.j)
      return; 
    IntentFilter intentFilter = new IntentFilter();
    intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
    intentFilter.addAction("com.baidu.trace.action.SOCKET_RECONNECT");
    registerReceiver((BroadcastReceiver)this.k, intentFilter);
    this.j = true;
  }
  
  private void g(int paramInt) {
    JSONObject jSONObject2 = null;
    JSONObject jSONObject1 = jSONObject2;
    int i = paramInt;
    if (paramInt == 0) {
      jSONObject1 = new JSONObject();
      try {
        jSONObject1.put("accessKey", h.a);
        jSONObject1.put("secretKey", h.c);
        jSONObject1.put("token", h.d);
        jSONObject1.put("expireTime", h.b);
        String str = jSONObject1.toString();
        i = paramInt;
      } catch (JSONException jSONException) {
        i = 1;
        jSONObject1 = jSONObject2;
      } 
    } 
    IListener iListener = this.h;
    if (iListener != null)
      try {
        iListener.extendedOperationCallback(i, (String)jSONObject1);
      } catch (RemoteException remoteException) {} 
  }
  
  private void j() {
    TraceJniInterface.a().socketDisconnection();
    d d1 = this.c;
    if (d1 != null)
      d1.b(); 
  }
  
  private int k() {
    if (this.d != null) {
      if (bn.d)
        return 54; 
      bn.d = true;
      this.f.a("is_gather", "true");
      this.f.a();
      return 52;
    } 
    return 53;
  }
  
  private int l() {
    if (this.d != null) {
      if (!bn.d)
        return 57; 
      bn.d = false;
      this.f.a("is_gather", "false");
      this.f.a();
      return 55;
    } 
    return 56;
  }
  
  protected final void a() {
    if (ServiceState.LOGOUTING == this.n) {
      j();
      return;
    } 
    if (this.j) {
      unregisterReceiver((BroadcastReceiver)this.k);
      this.j = false;
    } 
    d.a(false);
    bn bn1 = this.d;
    if (bn1 != null)
      bn1.a(0L); 
    if (ServiceState.LOGOUTING == this.n) {
      j();
      return;
    } 
    bg.a();
    bf.b();
    if (!a((short)16, g.a(), h.a.a)) {
      a(10000);
      return;
    } 
    d d1 = this.c;
    if (d1 != null)
      d1.g(); 
  }
  
  protected final void a(int paramInt) {
    IListener iListener = this.h;
    if (iListener != null)
      try {
        iListener.startTraceCallback(paramInt);
      } catch (RemoteException remoteException) {} 
    this.n = ServiceState.NOT_START;
    TraceJniInterface.a().socketDisconnection();
    d d1 = this.c;
    if (d1 != null)
      d1.b(); 
    g();
    bn bn1 = this.d;
    if (bn1 != null) {
      bn1.a();
      if (this.d.a != null)
        this.d.a.c(); 
      this.d.c();
      this.d = null;
    } 
    bn.b();
  }
  
  protected final void a(int paramInt1, int paramInt2) {
    if (paramInt1 >= az.c && paramInt2 >= 2) {
      az.b = paramInt1 * 1000;
      bn.i = paramInt2 * 1000;
      u u1 = this.f;
      if (u1 != null) {
        u1.a("gather_interval", String.valueOf(paramInt1));
        this.f.a("pack_interval", String.valueOf(paramInt2));
        this.f.a();
      } 
    } 
    bn.d();
    Trace.a(paramInt1, paramInt2);
  }
  
  protected final void a(int paramInt, Bundle paramBundle) {
    if (this.h != null)
      try {
        int j = paramBundle.getInt("length");
        int i = paramBundle.getInt("time");
        this.h.uploadCallback(paramInt, j, i);
      } catch (RemoteException remoteException) {} 
  }
  
  protected final void a(Message paramMessage) {
    Bundle bundle = paramMessage.getData();
    int i = bundle.getInt("pushId");
    byte b = bundle.getByte("infoType");
    String str = bundle.getString("infoContent");
    long l = bundle.getLong("timeStamp");
    byte[] arrayOfByte = bg.a((short)13, g.a());
    if (arrayOfByte != null) {
      d d1 = this.c;
      if (d1 != null)
        d1.a(arrayOfByte, null); 
    } 
    if (a(i, l)) {
      IListener iListener = this.h;
      if (iListener != null)
        try {
          iListener.pushCallback(b, str);
        } catch (RemoteException remoteException) {} 
    } 
  }
  
  protected final boolean a(short paramShort, int paramInt, h.a parama) {
    if (18 == paramShort && !TextUtils.isEmpty(h.a) && !TextUtils.isEmpty(h.c) && !TextUtils.isEmpty(h.d))
      return true; 
    byte[] arrayOfByte = bg.a(paramShort, paramInt);
    if (arrayOfByte == null)
      return false; 
    d d1 = this.c;
    if (d1 != null)
      d1.a(arrayOfByte, parama); 
    return true;
  }
  
  protected final void b() {
    if (ServiceState.LOGOUTING == this.n) {
      j();
      return;
    } 
    if (!a((short)17, g.a(), h.a.b))
      a(10000); 
  }
  
  protected final void b(Message paramMessage) {
    IListener iListener = this.h;
    if (iListener != null)
      try {
        iListener.pushCallback((byte)4, (String)paramMessage.obj);
      } catch (RemoteException remoteException) {} 
  }
  
  protected final boolean b(int paramInt) {
    as.a(paramInt);
    SharedPreferences.Editor editor = PreferenceManager.getDefaultSharedPreferences(this.e).edit();
    editor.putInt("cacheSize", paramInt);
    editor.apply();
    return true;
  }
  
  protected final void c() {
    if (ServiceState.LOGOUTING == this.n) {
      j();
      return;
    } 
    this.n = ServiceState.STARTED;
    d d1 = this.c;
    if (d1 != null) {
      d1.f();
      this.c.a(ab.c);
    } 
    bn bn1 = this.d;
    if (bn1 != null) {
      bn1.a(true, false);
    } else {
      a(true, false);
    } 
    IListener iListener = this.h;
    if (iListener != null)
      try {
        iListener.startTraceCallback(124);
      } catch (RemoteException remoteException) {} 
    if (this.g)
      a((short)18, g.a(), (h.a)null); 
  }
  
  protected final boolean c(int paramInt) {
    if (paramInt <= 0)
      return false; 
    Trace.b(paramInt);
    az.d = paramInt;
    u u1 = this.f;
    if (u1 != null) {
      u1.a("loc_time_offset", String.valueOf(paramInt));
      this.f.a();
    } 
    return true;
  }
  
  protected final void d() {
    TraceJniInterface.a().socketDisconnection();
    d d1 = this.c;
    if (d1 != null)
      d1.b(); 
    g.d = 0;
    if (ServiceState.LOGOUTING == this.n) {
      e(0);
      return;
    } 
    b(false, true);
    if (d.a(this.e)) {
      this.n = ServiceState.LOGGING;
      if (this.c == null)
        this.c = d.a(); 
      this.c.c();
      return;
    } 
    f(19);
  }
  
  protected final boolean d(int paramInt) {
    bn bn1 = this.d;
    if (bn1 != null && bn1.a != null) {
      this.d.a.a(paramInt);
      return true;
    } 
    return false;
  }
  
  protected final void e() {
    d.a(false);
    if (ServiceState.LOGOUTING == this.n) {
      e(0);
      return;
    } 
    f(19);
    b(false, true);
  }
  
  protected final void e(int paramInt) {
    g();
    if (this.j) {
      unregisterReceiver((BroadcastReceiver)this.k);
      this.j = false;
    } 
    this.n = ServiceState.NOT_START;
    g.d = 0;
    if (bn.e() > 0)
      as.a(true); 
    if (!PreferenceManager.getDefaultSharedPreferences(this.e).getBoolean("same_process", true))
      as.a(); 
    try {
      if (this.h != null) {
        IListener iListener;
        char c1 = '';
        if (143 != paramInt && !bn.h && 141 == paramInt) {
          iListener = this.h;
          paramInt = 142;
        } else {
          iListener = this.h;
          paramInt = c1;
        } 
        iListener.stopTraceCallback(paramInt);
      } 
    } catch (RemoteException remoteException) {}
    stopSelf();
  }
  
  protected final void f() throws RemoteException {
    if (ServiceState.NOT_START == this.n) {
      IListener iListener = this.h;
      if (iListener != null)
        iListener.stopTraceCallback(27); 
      return;
    } 
    d d1 = this.c;
    if (d1 != null)
      d1.e(); 
    if (ServiceState.LOGOUTING == this.n) {
      this.d.a(false, false);
      bn.d = false;
      this.h.stopTraceCallback(182);
    } 
    this.n = ServiceState.LOGOUTING;
    this.d.a(false, false);
    bn.d = false;
    this.d.e = true;
  }
  
  protected final void g() {
    u u1 = this.f;
    if (u1 == null)
      return; 
    u1.a("client", null);
    this.f.a("gather_interval", null);
    this.f.a("pack_interval", null);
    this.f.a("loc_time_offset", null);
    this.f.a();
  }
  
  public final IListener getClientListener() {
    return this.h;
  }
  
  public final int getLocationMode() {
    return this.l;
  }
  
  public final Context getServiceContext() {
    return this.e;
  }
  
  public final a getTraceHandler() {
    return this.a;
  }
  
  protected final int h() {
    return this.n.ordinal();
  }
  
  protected final void i() {
    if (ServiceState.STARTED != this.n && ServiceState.LOGOUTING != this.n && this.c != null) {
      this.n = ServiceState.LOGGING;
      this.c.b();
      this.c.c();
    } 
  }
  
  public final IBinder onBind(Intent paramIntent) {
    return (IBinder)this.b;
  }
  
  public final void onCreate() {
    super.onCreate();
    this.e = getApplicationContext();
    this.f = new u(this.e);
    bd.a(this.e);
    bm.a().a(this.a);
    d d1 = d.a();
    this.c = d1;
    d1.a(this.a, this.e);
    if (d.b == null)
      d.b = LBSAuthManager.getInstance(this.e); 
    s.a(this.e, d.b);
    g.a(this.e);
    as.a(this.e);
    SharedPreferences sharedPreferences = PreferenceManager.getDefaultSharedPreferences(this.e);
    if (sharedPreferences.contains("cacheSize"))
      as.a(sharedPreferences.getInt("cacheSize", 0)); 
    Context context = this.e;
    String str = g.c;
    j.a(context);
    if (d.a == null)
      d.a(); 
  }
  
  public final void onDestroy() {
    super.onDestroy();
    if (this.c != null && ServiceState.LOGOUTING != this.n)
      this.c.b(); 
    if (this.j) {
      unregisterReceiver((BroadcastReceiver)this.k);
      this.j = false;
    } 
    try {
      stopForeground(true);
    } catch (Exception exception) {}
    bn bn1 = this.d;
    if (bn1 != null) {
      bn1.a();
      if (this.d.a != null)
        this.d.a.c(); 
      this.d.c();
      this.d = null;
    } 
    d d1 = this.c;
    if (d1 != null) {
      d1.b();
      this.c = null;
    } 
    u u1 = this.f;
    if (u1 != null) {
      u1.b();
      this.f = null;
    } 
    if (!PreferenceManager.getDefaultSharedPreferences(this.e).getBoolean("same_process", true))
      d.b(); 
    bg.b();
    c.b();
    h.b();
    bf.d();
    bn.b();
  }
  
  public final int onStartCommand(Intent paramIntent, int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aconst_null
    //   1: astore #7
    //   3: aload_1
    //   4: ifnull -> 137
    //   7: aload_1
    //   8: ldc_w 'processID'
    //   11: invokevirtual hasExtra : (Ljava/lang/String;)Z
    //   14: ifeq -> 81
    //   17: aload_0
    //   18: getfield e : Landroid/content/Context;
    //   21: invokestatic getDefaultSharedPreferences : (Landroid/content/Context;)Landroid/content/SharedPreferences;
    //   24: invokeinterface edit : ()Landroid/content/SharedPreferences$Editor;
    //   29: astore #6
    //   31: aload_1
    //   32: ldc_w 'processID'
    //   35: invokestatic myPid : ()I
    //   38: invokevirtual getIntExtra : (Ljava/lang/String;I)I
    //   41: invokestatic myPid : ()I
    //   44: if_icmpeq -> 62
    //   47: aload #6
    //   49: ldc_w 'same_process'
    //   52: iconst_0
    //   53: invokeinterface putBoolean : (Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    //   58: pop
    //   59: goto -> 74
    //   62: aload #6
    //   64: ldc_w 'same_process'
    //   67: iconst_1
    //   68: invokeinterface putBoolean : (Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    //   73: pop
    //   74: aload #6
    //   76: invokeinterface apply : ()V
    //   81: aload_1
    //   82: ldc_w 'operateType'
    //   85: invokevirtual hasExtra : (Ljava/lang/String;)Z
    //   88: ifeq -> 103
    //   91: aload_1
    //   92: ldc_w 'operateType'
    //   95: iconst_0
    //   96: invokevirtual getIntExtra : (Ljava/lang/String;I)I
    //   99: istore_2
    //   100: goto -> 105
    //   103: iconst_0
    //   104: istore_2
    //   105: iload_2
    //   106: ifne -> 128
    //   109: aload_0
    //   110: aload_1
    //   111: invokespecial a : (Landroid/content/Intent;)[Z
    //   114: astore_1
    //   115: aload_1
    //   116: iconst_0
    //   117: baload
    //   118: istore #5
    //   120: aload_1
    //   121: iconst_1
    //   122: baload
    //   123: istore #4
    //   125: goto -> 516
    //   128: iconst_0
    //   129: istore #5
    //   131: iconst_0
    //   132: istore #4
    //   134: goto -> 516
    //   137: aload_0
    //   138: getfield f : Lcom/baidu/trace/u;
    //   141: astore_1
    //   142: aload_1
    //   143: ifnull -> 157
    //   146: aload_1
    //   147: ldc_w 'client'
    //   150: invokevirtual a : (Ljava/lang/String;)Ljava/lang/String;
    //   153: astore_1
    //   154: goto -> 159
    //   157: aconst_null
    //   158: astore_1
    //   159: aload_1
    //   160: ifnull -> 171
    //   163: aload_1
    //   164: invokestatic a : (Ljava/lang/String;)Ljava/util/HashMap;
    //   167: astore_1
    //   168: goto -> 173
    //   171: aconst_null
    //   172: astore_1
    //   173: aload_1
    //   174: ifnull -> 469
    //   177: aload_1
    //   178: invokeinterface size : ()I
    //   183: bipush #10
    //   185: if_icmplt -> 469
    //   188: aload_1
    //   189: ldc 'ak'
    //   191: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   196: checkcast java/lang/String
    //   199: putstatic com/baidu/trace/ab.a : Ljava/lang/String;
    //   202: aload_1
    //   203: ldc 'serviceId'
    //   205: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   210: checkcast java/lang/String
    //   213: invokestatic parseLong : (Ljava/lang/String;)J
    //   216: putstatic com/baidu/trace/ab.b : J
    //   219: aload_1
    //   220: ldc 'entityName'
    //   222: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   227: checkcast java/lang/String
    //   230: putstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   233: aload_1
    //   234: ldc 'mcode'
    //   236: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   241: checkcast java/lang/String
    //   244: putstatic com/baidu/trace/ab.d : Ljava/lang/String;
    //   247: aload_1
    //   248: ldc 'pcn'
    //   250: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   255: checkcast java/lang/String
    //   258: putstatic com/baidu/trace/ab.e : Ljava/lang/String;
    //   261: aload_1
    //   262: ldc 'md'
    //   264: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   269: checkcast java/lang/String
    //   272: putstatic com/baidu/trace/ab.l : Ljava/lang/String;
    //   275: aload_1
    //   276: ldc 'cpu'
    //   278: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   283: checkcast java/lang/String
    //   286: putstatic com/baidu/trace/ab.m : Ljava/lang/String;
    //   289: aload_0
    //   290: aload_1
    //   291: ldc 'locationMode'
    //   293: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   298: checkcast java/lang/String
    //   301: invokestatic parseInt : (Ljava/lang/String;)I
    //   304: putfield l : I
    //   307: aload_1
    //   308: ldc 'protocolType'
    //   310: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   315: checkcast java/lang/String
    //   318: invokestatic parseInt : (Ljava/lang/String;)I
    //   321: istore_2
    //   322: aload_0
    //   323: iload_2
    //   324: putfield m : I
    //   327: iload_2
    //   328: ifne -> 339
    //   331: getstatic com/baidu/trace/model/ProtocolType.HTTP : Lcom/baidu/trace/model/ProtocolType;
    //   334: astore #6
    //   336: goto -> 344
    //   339: getstatic com/baidu/trace/model/ProtocolType.HTTPS : Lcom/baidu/trace/model/ProtocolType;
    //   342: astore #6
    //   344: aload #6
    //   346: putstatic com/baidu/trace/b/a.b : Lcom/baidu/trace/model/ProtocolType;
    //   349: aload_0
    //   350: aload_1
    //   351: ldc 'isNeedObjectStorage'
    //   353: invokeinterface get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   358: checkcast java/lang/String
    //   361: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Boolean;
    //   364: invokevirtual booleanValue : ()Z
    //   367: putfield g : Z
    //   370: aload_0
    //   371: getfield f : Lcom/baidu/trace/u;
    //   374: ldc_w 'is_gather'
    //   377: invokevirtual a : (Ljava/lang/String;)Ljava/lang/String;
    //   380: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   383: ifeq -> 392
    //   386: iconst_0
    //   387: istore #4
    //   389: goto -> 410
    //   392: aload_0
    //   393: getfield f : Lcom/baidu/trace/u;
    //   396: ldc_w 'is_gather'
    //   399: invokevirtual a : (Ljava/lang/String;)Ljava/lang/String;
    //   402: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Boolean;
    //   405: invokevirtual booleanValue : ()Z
    //   408: istore #4
    //   410: iload #4
    //   412: putstatic com/baidu/trace/bn.d : Z
    //   415: aload_0
    //   416: getfield f : Lcom/baidu/trace/u;
    //   419: ldc_w 'gather_interval'
    //   422: invokevirtual a : (Ljava/lang/String;)Ljava/lang/String;
    //   425: invokestatic parseInt : (Ljava/lang/String;)I
    //   428: aload_0
    //   429: getfield f : Lcom/baidu/trace/u;
    //   432: ldc_w 'pack_interval'
    //   435: invokevirtual a : (Ljava/lang/String;)Ljava/lang/String;
    //   438: invokestatic parseInt : (Ljava/lang/String;)I
    //   441: invokestatic a : (II)Z
    //   444: pop
    //   445: aload_0
    //   446: getfield f : Lcom/baidu/trace/u;
    //   449: ldc_w 'loc_time_offset'
    //   452: invokevirtual a : (Ljava/lang/String;)Ljava/lang/String;
    //   455: invokestatic parseInt : (Ljava/lang/String;)I
    //   458: putstatic com/baidu/trace/az.d : I
    //   461: goto -> 469
    //   464: astore #6
    //   466: goto -> 481
    //   469: aload_1
    //   470: ifnull -> 507
    //   473: goto -> 501
    //   476: astore #6
    //   478: aload #7
    //   480: astore_1
    //   481: aload_1
    //   482: ifnull -> 491
    //   485: aload_1
    //   486: invokeinterface clear : ()V
    //   491: aload #6
    //   493: athrow
    //   494: astore_1
    //   495: aconst_null
    //   496: astore_1
    //   497: aload_1
    //   498: ifnull -> 507
    //   501: aload_1
    //   502: invokeinterface clear : ()V
    //   507: iconst_0
    //   508: istore_2
    //   509: iconst_0
    //   510: istore #4
    //   512: iload #4
    //   514: istore #5
    //   516: iload_2
    //   517: ifeq -> 657
    //   520: iload_2
    //   521: iconst_1
    //   522: if_icmpeq -> 587
    //   525: iload_2
    //   526: iconst_2
    //   527: if_icmpeq -> 533
    //   530: goto -> 1137
    //   533: aload_0
    //   534: getfield h : Lcom/baidu/trace/IListener;
    //   537: ifnull -> 565
    //   540: getstatic com/baidu/trace/bn.d : Z
    //   543: ifeq -> 552
    //   546: bipush #55
    //   548: istore_2
    //   549: goto -> 555
    //   552: bipush #57
    //   554: istore_2
    //   555: aload_0
    //   556: getfield h : Lcom/baidu/trace/IListener;
    //   559: iload_2
    //   560: invokeinterface startGatherCallback : (I)V
    //   565: iconst_0
    //   566: putstatic com/baidu/trace/bn.d : Z
    //   569: aload_0
    //   570: getfield f : Lcom/baidu/trace/u;
    //   573: astore #6
    //   575: aload #6
    //   577: ifnull -> 1137
    //   580: ldc_w 'false'
    //   583: astore_1
    //   584: goto -> 638
    //   587: aload_0
    //   588: getfield h : Lcom/baidu/trace/IListener;
    //   591: ifnull -> 619
    //   594: getstatic com/baidu/trace/bn.d : Z
    //   597: ifeq -> 606
    //   600: bipush #54
    //   602: istore_2
    //   603: goto -> 609
    //   606: bipush #52
    //   608: istore_2
    //   609: aload_0
    //   610: getfield h : Lcom/baidu/trace/IListener;
    //   613: iload_2
    //   614: invokeinterface startGatherCallback : (I)V
    //   619: iconst_1
    //   620: putstatic com/baidu/trace/bn.d : Z
    //   623: aload_0
    //   624: getfield f : Lcom/baidu/trace/u;
    //   627: astore #6
    //   629: aload #6
    //   631: ifnull -> 1137
    //   634: ldc_w 'true'
    //   637: astore_1
    //   638: aload #6
    //   640: ldc_w 'is_gather'
    //   643: aload_1
    //   644: invokevirtual a : (Ljava/lang/String;Ljava/lang/String;)V
    //   647: aload_0
    //   648: getfield f : Lcom/baidu/trace/u;
    //   651: invokevirtual a : ()V
    //   654: goto -> 1137
    //   657: aload_0
    //   658: getfield e : Landroid/content/Context;
    //   661: invokestatic a : (Landroid/content/Context;)V
    //   664: invokestatic a : ()Lcom/baidu/trace/bd;
    //   667: ldc_w 'BaiduTraceSDK_v3_2_2'
    //   670: invokevirtual a : (Ljava/lang/String;)Z
    //   673: ifeq -> 810
    //   676: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   679: getstatic com/baidu/trace/ab.a : Ljava/lang/String;
    //   682: invokevirtual getBytes : ()[B
    //   685: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   688: invokevirtual getBytes : ()[B
    //   691: getstatic com/baidu/trace/ab.b : J
    //   694: getstatic com/baidu/trace/ab.d : Ljava/lang/String;
    //   697: invokevirtual getBytes : ()[B
    //   700: getstatic com/baidu/trace/ab.e : Ljava/lang/String;
    //   703: invokevirtual getBytes : ()[B
    //   706: invokevirtual setAppInfo : ([B[BJ[B[B)V
    //   709: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   712: getstatic com/baidu/trace/ab.h : Ljava/lang/String;
    //   715: invokevirtual getBytes : ()[B
    //   718: getstatic com/baidu/trace/ab.i : Ljava/lang/String;
    //   721: invokevirtual getBytes : ()[B
    //   724: getstatic com/baidu/trace/ab.j : Ljava/lang/String;
    //   727: invokevirtual getBytes : ()[B
    //   730: getstatic com/baidu/trace/ab.f : Ljava/lang/String;
    //   733: invokevirtual getBytes : ()[B
    //   736: getstatic com/baidu/trace/ab.g : Ljava/lang/String;
    //   739: invokevirtual getBytes : ()[B
    //   742: getstatic com/baidu/trace/ab.k : Ljava/lang/String;
    //   745: invokevirtual getBytes : ()[B
    //   748: getstatic com/baidu/trace/ab.l : Ljava/lang/String;
    //   751: invokevirtual getBytes : ()[B
    //   754: getstatic com/baidu/trace/ab.m : Ljava/lang/String;
    //   757: invokevirtual getBytes : ()[B
    //   760: invokevirtual setDeviceInfo : ([B[B[B[B[B[B[B[B)V
    //   763: goto -> 836
    //   766: astore_1
    //   767: iconst_0
    //   768: newarray byte
    //   770: astore_1
    //   771: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   774: aload_1
    //   775: aload_1
    //   776: aload_1
    //   777: aload_1
    //   778: aload_1
    //   779: aload_1
    //   780: aload_1
    //   781: aload_1
    //   782: invokevirtual setDeviceInfo : ([B[B[B[B[B[B[B[B)V
    //   785: goto -> 836
    //   788: astore_1
    //   789: aload_0
    //   790: getfield h : Lcom/baidu/trace/IListener;
    //   793: astore_1
    //   794: aload_1
    //   795: ifnull -> 836
    //   798: aload_1
    //   799: sipush #1241
    //   802: invokeinterface startTraceCallback : (I)V
    //   807: goto -> 836
    //   810: aload_0
    //   811: getfield h : Lcom/baidu/trace/IListener;
    //   814: astore_1
    //   815: aload_1
    //   816: ifnull -> 836
    //   819: aload_1
    //   820: sipush #1241
    //   823: invokeinterface startTraceCallback : (I)V
    //   828: goto -> 836
    //   831: astore_1
    //   832: aload_1
    //   833: invokevirtual printStackTrace : ()V
    //   836: getstatic com/baidu/trace/ServiceState.NOT_START : Lcom/baidu/trace/ServiceState;
    //   839: aload_0
    //   840: getfield n : Lcom/baidu/trace/ServiceState;
    //   843: if_acmpne -> 886
    //   846: aload_0
    //   847: iconst_1
    //   848: iconst_0
    //   849: invokespecial b : (ZZ)V
    //   852: getstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   855: ifnonnull -> 872
    //   858: new com/baidu/trace/ao
    //   861: dup
    //   862: aload_0
    //   863: getfield e : Landroid/content/Context;
    //   866: invokespecial <init> : (Landroid/content/Context;)V
    //   869: putstatic com/baidu/trace/az.a : Lcom/baidu/trace/ao;
    //   872: new com/baidu/trace/as
    //   875: dup
    //   876: iconst_1
    //   877: getstatic com/baidu/trace/ab.c : Ljava/lang/String;
    //   880: invokespecial <init> : (ILjava/lang/String;)V
    //   883: invokevirtual start : ()V
    //   886: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   889: ifnonnull -> 895
    //   892: goto -> 1137
    //   895: iload #5
    //   897: ifeq -> 920
    //   900: iconst_0
    //   901: invokestatic a : (Z)V
    //   904: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   907: new com/baidu/trace/ax
    //   910: dup
    //   911: aload_0
    //   912: invokespecial <init> : (Lcom/baidu/trace/LBSTraceService;)V
    //   915: invokeinterface execute : (Ljava/lang/Runnable;)V
    //   920: aload_0
    //   921: getfield e : Landroid/content/Context;
    //   924: invokestatic a : (Landroid/content/Context;)Z
    //   927: ifne -> 946
    //   930: ldc_w 'BaiduTraceSDK'
    //   933: ldc_w 'current network is not available'
    //   936: invokestatic a : (Ljava/lang/String;Ljava/lang/String;)V
    //   939: aload_0
    //   940: invokevirtual e : ()V
    //   943: goto -> 1137
    //   946: iload #5
    //   948: ifeq -> 989
    //   951: aload_0
    //   952: getstatic com/baidu/trace/ServiceState.LOGGING : Lcom/baidu/trace/ServiceState;
    //   955: putfield n : Lcom/baidu/trace/ServiceState;
    //   958: aload_0
    //   959: getfield c : Lcom/baidu/trace/a/d;
    //   962: astore_1
    //   963: aload_1
    //   964: ifnull -> 971
    //   967: aload_1
    //   968: invokevirtual b : ()V
    //   971: invokestatic a : ()Lcom/baidu/trace/TraceJniInterface;
    //   974: invokevirtual socketDisconnection : ()V
    //   977: aload_0
    //   978: getfield c : Lcom/baidu/trace/a/d;
    //   981: astore_1
    //   982: aload_1
    //   983: ifnull -> 1137
    //   986: goto -> 1092
    //   989: getstatic com/baidu/trace/ay.a : [I
    //   992: aload_0
    //   993: getfield n : Lcom/baidu/trace/ServiceState;
    //   996: invokevirtual ordinal : ()I
    //   999: iaload
    //   1000: istore_2
    //   1001: iload_2
    //   1002: iconst_1
    //   1003: if_icmpeq -> 1120
    //   1006: iload_2
    //   1007: iconst_2
    //   1008: if_icmpeq -> 1099
    //   1011: iload_2
    //   1012: iconst_3
    //   1013: if_icmpeq -> 1067
    //   1016: iload_2
    //   1017: iconst_4
    //   1018: if_icmpeq -> 1024
    //   1021: goto -> 1137
    //   1024: aload_0
    //   1025: getfield h : Lcom/baidu/trace/IListener;
    //   1028: astore_1
    //   1029: aload_1
    //   1030: ifnull -> 1041
    //   1033: aload_1
    //   1034: bipush #25
    //   1036: invokeinterface startTraceCallback : (I)V
    //   1041: iload #4
    //   1043: ifeq -> 1137
    //   1046: aload_0
    //   1047: getfield g : Z
    //   1050: ifeq -> 1137
    //   1053: aload_0
    //   1054: bipush #18
    //   1056: invokestatic a : ()I
    //   1059: aconst_null
    //   1060: invokevirtual a : (SILcom/baidu/trace/b/h$a;)Z
    //   1063: pop
    //   1064: goto -> 1137
    //   1067: aload_0
    //   1068: getstatic com/baidu/trace/ServiceState.LOGGING : Lcom/baidu/trace/ServiceState;
    //   1071: putfield n : Lcom/baidu/trace/ServiceState;
    //   1074: aload_0
    //   1075: getfield c : Lcom/baidu/trace/a/d;
    //   1078: astore_1
    //   1079: aload_1
    //   1080: ifnull -> 1137
    //   1083: aload_1
    //   1084: invokevirtual b : ()V
    //   1087: aload_0
    //   1088: getfield c : Lcom/baidu/trace/a/d;
    //   1091: astore_1
    //   1092: aload_1
    //   1093: invokevirtual c : ()V
    //   1096: goto -> 1137
    //   1099: aload_0
    //   1100: getfield h : Lcom/baidu/trace/IListener;
    //   1103: astore_1
    //   1104: aload_1
    //   1105: ifnull -> 1137
    //   1108: aload_1
    //   1109: sipush #181
    //   1112: invokeinterface startTraceCallback : (I)V
    //   1117: goto -> 1137
    //   1120: aload_0
    //   1121: getfield h : Lcom/baidu/trace/IListener;
    //   1124: astore_1
    //   1125: aload_1
    //   1126: ifnull -> 1137
    //   1129: aload_1
    //   1130: bipush #22
    //   1132: invokeinterface startTraceCallback : (I)V
    //   1137: iconst_2
    //   1138: ireturn
    //   1139: astore #6
    //   1141: goto -> 497
    //   1144: astore_1
    //   1145: goto -> 565
    //   1148: astore_1
    //   1149: goto -> 619
    //   1152: astore_1
    //   1153: goto -> 1041
    //   1156: astore_1
    //   1157: goto -> 1137
    // Exception table:
    //   from	to	target	type
    //   137	142	494	java/lang/Exception
    //   137	142	476	finally
    //   146	154	494	java/lang/Exception
    //   146	154	476	finally
    //   163	168	494	java/lang/Exception
    //   163	168	476	finally
    //   177	327	1139	java/lang/Exception
    //   177	327	464	finally
    //   331	336	1139	java/lang/Exception
    //   331	336	464	finally
    //   339	344	1139	java/lang/Exception
    //   339	344	464	finally
    //   344	386	1139	java/lang/Exception
    //   344	386	464	finally
    //   392	410	1139	java/lang/Exception
    //   392	410	464	finally
    //   410	461	1139	java/lang/Exception
    //   410	461	464	finally
    //   555	565	1144	android/os/RemoteException
    //   609	619	1148	android/os/RemoteException
    //   676	709	788	finally
    //   709	763	766	java/lang/Exception
    //   798	807	831	android/os/RemoteException
    //   819	828	831	android/os/RemoteException
    //   1033	1041	1152	android/os/RemoteException
    //   1108	1117	1156	android/os/RemoteException
    //   1129	1137	1156	java/lang/Exception
  }
  
  public final boolean onUnbind(Intent paramIntent) {
    return super.onUnbind(paramIntent);
  }
  
  public final void setClientListener(IListener paramIListener) {
    this.h = paramIListener;
  }
  
  private static class ServiceBinder extends IService.Stub {
    private WeakReference<LBSTraceService> service = null;
    
    public ServiceBinder(LBSTraceService param1LBSTraceService) {
      this.service = new WeakReference<>(param1LBSTraceService);
    }
    
    public int getTraceStatus() throws RemoteException {
      return ((LBSTraceService)this.service.get()).h();
    }
    
    public void handleExtendedOperate(int param1Int) throws RemoteException {
      if (LBSTraceService.-$$Nest$fgetg(this.service.get())) {
        h.b();
        ((LBSTraceService)this.service.get()).a((short)18, g.a(), (h.a)null);
      } 
    }
    
    public boolean handleLocalFence(int param1Int, long param1Long, String param1String) throws RemoteException {
      CircleFence circleFence;
      SharedPreferences.Editor editor = LBSTraceService.-$$Nest$fgete(this.service.get()).getSharedPreferences("com.baidu.trace_fence_status", 0).edit();
      if (param1Int != 0) {
        if (param1Int != 1) {
          if (param1Int != 2) {
            if (param1Int == 3 && az.a != null) {
              az.a.c();
              editor.clear();
              editor.apply();
            } 
          } else if (az.a != null) {
            String[] arrayOfString = param1String.split(",");
            try {
              int i = arrayOfString.length;
              for (param1Int = 0; param1Int < i; param1Int++) {
                param1String = arrayOfString[param1Int];
                az.a.a(Long.valueOf(param1String).longValue());
                editor.remove(param1String);
                editor.apply();
              } 
            } catch (Exception exception) {}
          } 
        } else {
          JSONObject jSONObject = new JSONObject();
          this((String)exception);
          circleFence = CircleFence.buildLocalFence(param1Long, null, null, null, 0.0D, 0, CoordType.bd09ll);
          am.a(jSONObject, circleFence);
          if (az.a != null) {
            az.a.a(param1Long, (Fence)circleFence);
            editor.remove(String.valueOf(param1Long));
            editor.apply();
          } 
        } 
      } else {
        JSONObject jSONObject = new JSONObject();
        this((String)circleFence);
        circleFence = CircleFence.buildLocalFence(param1Long, null, null, null, 0.0D, 0, CoordType.bd09ll);
        am.a(jSONObject, circleFence);
        if (az.a != null)
          az.a.a(param1Long, (Fence)circleFence); 
      } 
      return false;
    }
    
    public boolean queryRealTimeLoc(TraceLocation param1TraceLocation) throws RemoteException {
      return false;
    }
    
    public void registerListener(IListener param1IListener) throws RemoteException {
      ((LBSTraceService)this.service.get()).setClientListener(param1IListener);
      if (LBSTraceService.-$$Nest$fgeti(this.service.get())) {
        param1IListener.startTraceCallback(19);
        LBSTraceService.-$$Nest$fputi(this.service.get(), false);
      } 
    }
    
    public boolean setCacheSize(int param1Int) throws RemoteException {
      return ((LBSTraceService)this.service.get()).b(param1Int);
    }
    
    public boolean setInterval(int param1Int1, int param1Int2) throws RemoteException {
      ((LBSTraceService)this.service.get()).a(param1Int1, param1Int2);
      return true;
    }
    
    public boolean setLocTimeOffset(int param1Int) throws RemoteException {
      return ((LBSTraceService)this.service.get()).c(param1Int);
    }
    
    public boolean setLocationMode(int param1Int) throws RemoteException {
      return ((LBSTraceService)this.service.get()).d(param1Int);
    }
    
    public boolean setProtocolType(int param1Int) throws RemoteException {
      ProtocolType protocolType;
      if (param1Int == 0) {
        protocolType = ProtocolType.HTTP;
      } else {
        protocolType = ProtocolType.HTTPS;
      } 
      a.b = protocolType;
      return true;
    }
    
    public int startGather() throws RemoteException {
      return LBSTraceService.-$$Nest$mk(this.service.get());
    }
    
    public int stopGather() throws RemoteException {
      return LBSTraceService.-$$Nest$ml(this.service.get());
    }
    
    public void stopTrace(long param1Long, String param1String) throws RemoteException {
      try {
        ((LBSTraceService)this.service.get()).f();
      } catch (RemoteException remoteException) {}
    }
    
    public void unregisterListener() throws RemoteException {
      ((LBSTraceService)this.service.get()).setClientListener((IListener)null);
    }
  }
  
  private static class a extends Handler {
    private WeakReference<LBSTraceService> a = null;
    
    public a(LBSTraceService param1LBSTraceService) {
      this.a = new WeakReference<>(param1LBSTraceService);
    }
    
    public void handleMessage(Message param1Message) {
      super.handleMessage(param1Message);
      LBSTraceService lBSTraceService = this.a.get();
      if (lBSTraceService == null)
        return; 
      int i = param1Message.what;
      if (i != 1) {
        if (i != 4) {
          if (i != 19) {
            if (i != 141) {
              if (i != 161) {
                if (i != 163) {
                  if (i != 23) {
                    if (i != 24) {
                      if (i != 191 && i != 192) {
                        switch (i) {
                          default:
                            return;
                          case 32:
                            LBSTraceService.-$$Nest$mg(lBSTraceService, param1Message.arg1);
                            return;
                          case 31:
                            if (LBSTraceService.-$$Nest$fgetg(lBSTraceService)) {
                              lBSTraceService.a((short)18, g.a(), (h.a)null);
                              return;
                            } 
                          case 30:
                            lBSTraceService.a(param1Message.arg1);
                            return;
                          case 29:
                            lBSTraceService.c();
                            return;
                          case 28:
                            break;
                        } 
                        lBSTraceService.b();
                        return;
                      } 
                      lBSTraceService.a(param1Message.arg1, param1Message.getData());
                    } 
                    lBSTraceService.i();
                    return;
                  } 
                  lBSTraceService.g();
                  return;
                } 
                lBSTraceService.b(param1Message);
                return;
              } 
              lBSTraceService.a(param1Message);
              return;
            } 
            lBSTraceService.e(param1Message.arg1);
            return;
          } 
          lBSTraceService.e();
          return;
        } 
        lBSTraceService.d();
        return;
      } 
      lBSTraceService.a();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\LBSTraceService.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */