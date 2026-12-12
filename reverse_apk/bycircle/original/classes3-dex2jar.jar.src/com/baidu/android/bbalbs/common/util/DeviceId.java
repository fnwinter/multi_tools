package com.baidu.android.bbalbs.common.util;

import android.content.Context;
import com.baidu.bbalbscesium.d;
import com.baidu.bbalbscesium.f;
import com.baidu.bbalbscesium.g;
import com.baidu.bbalbscesium.h;
import com.baidu.bbalbscesium.o.c;
import java.io.File;

public final class DeviceId {
  private static final String h = "DeviceId";
  
  private static final boolean i = false;
  
  private static h.a j;
  
  private static volatile DeviceId k;
  
  private static final long l = 3600000L;
  
  public static boolean sDataCuidInfoShable = true;
  
  private final Context a;
  
  private h b;
  
  private g c;
  
  private d d;
  
  private h.a e;
  
  private h.a f;
  
  private long g;
  
  private DeviceId(Context paramContext) {
    paramContext = paramContext.getApplicationContext();
    this.a = paramContext;
    this.d = new d();
    this.b = new h(paramContext, new com.baidu.bbalbscesium.n.a(paramContext), this.d);
    this.c = new g(paramContext, this.d);
  }
  
  static DeviceId a(Context paramContext) {
    // Byte code:
    //   0: ldc com/baidu/bbalbscesium/f
    //   2: monitorenter
    //   3: getstatic com/baidu/android/bbalbs/common/util/DeviceId.k : Lcom/baidu/android/bbalbs/common/util/DeviceId;
    //   6: ifnonnull -> 22
    //   9: new com/baidu/android/bbalbs/common/util/DeviceId
    //   12: astore_1
    //   13: aload_1
    //   14: aload_0
    //   15: invokespecial <init> : (Landroid/content/Context;)V
    //   18: aload_1
    //   19: putstatic com/baidu/android/bbalbs/common/util/DeviceId.k : Lcom/baidu/android/bbalbs/common/util/DeviceId;
    //   22: getstatic com/baidu/android/bbalbs/common/util/DeviceId.k : Lcom/baidu/android/bbalbs/common/util/DeviceId;
    //   25: astore_0
    //   26: ldc com/baidu/bbalbscesium/f
    //   28: monitorexit
    //   29: aload_0
    //   30: areturn
    //   31: astore_0
    //   32: ldc com/baidu/bbalbscesium/f
    //   34: monitorexit
    //   35: aload_0
    //   36: athrow
    // Exception table:
    //   from	to	target	type
    //   3	22	31	finally
    //   22	29	31	finally
    //   32	35	31	finally
  }
  
  private h.a a() {
    h.a a1 = this.f;
    if (a1 != null)
      return a1; 
    long l = System.currentTimeMillis();
    if (Math.abs(l - this.g) > 3600000L) {
      this.f = c();
      this.g = l;
    } 
    a1 = this.f;
    if (a1 != null)
      return a1; 
    if (this.e == null)
      this.f = a((String)null); 
    return this.f;
  }
  
  private h.a a(String paramString) {
    return this.b.c(paramString);
  }
  
  private Runnable a(h.a parama) {
    return new a(this, parama);
  }
  
  private h.a b(String paramString) {
    f f = this.c.b(paramString);
    return (f != null) ? this.b.a(f) : null;
  }
  
  private void b(h.a parama) {
    if (parama != null) {
      f f = parama.g();
      this.b.a(parama, true, false);
      this.c.a(f);
      this.b.a(parama);
      return;
    } 
    throw new NullPointerException("cuidV270Info should not be null");
  }
  
  private h.a c() {
    return c((String)null);
  }
  
  private h.a c(String paramString) {
    h.a a2 = this.b.d();
    h.a a1 = a2;
    if (a2 == null)
      a1 = b(paramString); 
    return a1;
  }
  
  private void c(h.a parama) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: new java/lang/Thread
    //   5: astore_2
    //   6: aload_2
    //   7: aload_0
    //   8: aload_1
    //   9: invokespecial a : (Lcom/baidu/bbalbscesium/h$a;)Ljava/lang/Runnable;
    //   12: invokespecial <init> : (Ljava/lang/Runnable;)V
    //   15: aload_2
    //   16: invokevirtual start : ()V
    //   19: aload_0
    //   20: monitorexit
    //   21: return
    //   22: astore_1
    //   23: aload_0
    //   24: monitorexit
    //   25: aload_1
    //   26: athrow
    // Exception table:
    //   from	to	target	type
    //   2	19	22	finally
    //   23	25	22	finally
  }
  
  private h.a d() {
    h.a a2 = f();
    h.a a1 = a2;
    if (a2 == null)
      a1 = e(); 
    return a1;
  }
  
  private h.a e() {
    null = new File(this.a.getFilesDir(), "libcuid.so");
    if (null.exists()) {
      f f = f.a(c.a(null));
      if (f != null)
        return this.b.a(f); 
    } 
    return null;
  }
  
  private h.a f() {
    return this.b.b();
  }
  
  public static String getCUID(Context paramContext) {
    // Byte code:
    //   0: ldc com/baidu/android/bbalbs/common/util/DeviceId
    //   2: monitorenter
    //   3: aload_0
    //   4: invokestatic a : (Landroid/content/Context;)Lcom/baidu/android/bbalbs/common/util/DeviceId;
    //   7: invokespecial a : ()Lcom/baidu/bbalbscesium/h$a;
    //   10: invokevirtual d : ()Ljava/lang/String;
    //   13: astore_0
    //   14: ldc com/baidu/android/bbalbs/common/util/DeviceId
    //   16: monitorexit
    //   17: aload_0
    //   18: areturn
    //   19: astore_0
    //   20: ldc com/baidu/android/bbalbs/common/util/DeviceId
    //   22: monitorexit
    //   23: aload_0
    //   24: athrow
    // Exception table:
    //   from	to	target	type
    //   3	17	19	finally
    //   20	23	19	finally
  }
  
  public static String getDeviceID(Context paramContext) {
    return a(paramContext).a().b();
  }
  
  public static boolean isMySelfTrusted(Context paramContext) {
    return (a(paramContext)).d.a(paramContext.getApplicationContext());
  }
  
  public static void setAndroidId(String paramString) {
    h.d(paramString);
  }
  
  @Deprecated
  public static void setCuidDataShable(Context paramContext, boolean paramBoolean) {}
  
  h b() {
    return this.b;
  }
  
  class a implements Runnable {
    final h.a a;
    
    final DeviceId b;
    
    a(DeviceId this$0, h.a param1a) {}
    
    public void run() {
      try {
        DeviceId.a(this.b, this.a);
        return;
      } finally {
        DeviceId.a(this.b).c();
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\android\bbalbs\commo\\util\DeviceId.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */