package com.baidu.trace;

import com.baidu.trace.b.i;
import org.json.JSONObject;

public final class h implements i {
  protected static String a;
  
  protected static long b;
  
  protected static String c;
  
  protected static String d;
  
  protected static void b() {
    a = null;
    c = null;
    d = null;
  }
  
  public final void a() {}
  
  public final void a(JSONObject paramJSONObject) {
    try {
      if (!paramJSONObject.has("access_key") || !paramJSONObject.has("expire_time") || !paramJSONObject.has("secret_key") || !paramJSONObject.has("token")) {
        b();
        bm.a().a(1);
        return;
      } 
      a = paramJSONObject.getString("access_key");
      b = paramJSONObject.getLong("expire_time");
      c = paramJSONObject.getString("secret_key");
      d = paramJSONObject.getString("token");
      j.a();
      bm.a().a(0);
      return;
    } catch (Exception exception) {
      b();
      bm.a().a(1);
      return;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\h.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */