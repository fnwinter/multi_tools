package com.baidu.trace;

import com.baidu.lbsapi.auth.tracesdk.LBSAuthManager;
import com.baidu.trace.b.g;
import com.baidu.trace.b.h;
import java.util.Hashtable;

public final class d {
  protected static String a;
  
  protected static LBSAuthManager b;
  
  protected static void a() {
    if (b == null)
      return; 
    Hashtable<Object, Object> hashtable = new Hashtable<>();
    hashtable.put("from", "trace");
    hashtable.put("mb", h.a);
    hashtable.put("os", "android");
    hashtable.put("sv", "3.2.2");
    hashtable.put("imt", "");
    hashtable.put("net", g.a);
    hashtable.put("cpu", h.b);
    hashtable.put("resid", "02");
    hashtable.put("appid", "-1");
    hashtable.put("ver", "1");
    hashtable.put("pcn", g.c);
    hashtable.put("cuid", b.getCUID());
    hashtable.put("name", g.b);
    b.authenticate(true, "lbs_tracesdk", hashtable, new e());
  }
  
  protected static void b() {
    b = null;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */