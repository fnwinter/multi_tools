package com.baidu.trace.a;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.net.NetworkInfo;
import android.os.Build;
import android.os.Handler;
import com.baidu.trace.as;
import com.baidu.trace.b.h;
import com.baidu.trace.g;

public final class d {
  private static int k = -2147483648;
  
  private static boolean l = false;
  
  private static long m;
  
  private boolean a = false;
  
  private boolean b = false;
  
  private boolean c = false;
  
  private Handler d = null;
  
  private Context e = null;
  
  private f f = null;
  
  private i g = null;
  
  private h h = null;
  
  private as i = null;
  
  private j j = null;
  
  public static d a() {
    return a.-$$Nest$sfgeta();
  }
  
  public static void a(long paramLong) {
    m = paramLong;
  }
  
  public static void a(boolean paramBoolean) {
    l = paramBoolean;
  }
  
  protected static boolean a(int paramInt) {
    return (paramInt != k);
  }
  
  public static boolean a(Context paramContext) {
    try {
      NetworkCapabilities networkCapabilities;
      ConnectivityManager connectivityManager = (ConnectivityManager)paramContext.getSystemService("connectivity");
      if (connectivityManager == null) {
        g.a("BaiduTraceSDK", "current network is not available");
        return false;
      } 
      if (Build.VERSION.SDK_INT >= 29) {
        networkCapabilities = connectivityManager.getNetworkCapabilities(connectivityManager.getActiveNetwork());
        return (networkCapabilities != null && networkCapabilities.hasCapability(12));
      } 
      NetworkInfo networkInfo = networkCapabilities.getActiveNetworkInfo();
      if (networkInfo != null && networkInfo.isConnected()) {
        boolean bool = networkInfo.isAvailable();
        if (bool)
          return true; 
      } 
      return false;
    } catch (Exception exception) {
      g.a("BaiduTraceSDK", "current network is not available");
      return false;
    } finally {}
  }
  
  public static void b(int paramInt) {
    k = paramInt;
  }
  
  public static boolean h() {
    return l;
  }
  
  public static long i() {
    return m;
  }
  
  public final void a(Handler paramHandler, Context paramContext) {
    this.d = paramHandler;
    this.e = paramContext;
  }
  
  public final void a(String paramString) {
    if (this.c)
      return; 
    this.c = true;
    if (this.i != null)
      this.i = null; 
    as as1 = new as(0, paramString);
    this.i = as1;
    as1.start();
  }
  
  public final void a(byte[] paramArrayOfbyte, h.a parama) {
    if (this.j != null)
      this.j = null; 
    j j1 = new j(this.e, this.d, paramArrayOfbyte, parama);
    this.j = j1;
    j1.start();
  }
  
  public final void b() {
    this.j = null;
    if (this.a) {
      this.a = false;
      f f1 = this.f;
      if (f1 != null) {
        f1.a();
        this.f = null;
      } 
    } 
    if (this.b) {
      this.b = false;
      h h1 = this.h;
      if (h1 != null)
        h1.a(); 
    } 
    a.e();
  }
  
  public final void c() {
    if (this.a)
      return; 
    this.a = true;
    if (this.f != null)
      this.f = null; 
    f f1 = new f(this.e, this.d);
    this.f = f1;
    f1.start();
  }
  
  protected final void d() {
    if (this.g != null)
      this.g = null; 
    i i1 = new i(this.d);
    this.g = i1;
    i1.start();
  }
  
  public final void e() {
    i i1 = this.g;
    if (i1 != null) {
      i1.a();
      this.g = null;
    } 
  }
  
  public final void f() {
    this.c = false;
  }
  
  public final boolean g() {
    if (this.b)
      return true; 
    if (a.b() == null) {
      Handler handler = this.d;
      if (handler != null)
        handler.obtainMessage(4).sendToTarget(); 
      return false;
    } 
    this.b = true;
    h h1 = new h(this.e, this.d);
    this.h = h1;
    h1.start();
    return true;
  }
  
  static final class a {
    private static d a = new d();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */