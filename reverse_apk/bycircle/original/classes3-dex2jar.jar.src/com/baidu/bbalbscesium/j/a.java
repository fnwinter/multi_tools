package com.baidu.bbalbscesium.j;

import android.content.Context;
import android.text.TextUtils;
import android.util.Base64;
import java.util.Comparator;
import org.json.JSONException;
import org.json.JSONObject;

public abstract class a {
  static final String e = "cs";
  
  public static Comparator<a> f = new a();
  
  protected b a;
  
  protected com.baidu.bbalbscesium.n.a.a b;
  
  private final String c;
  
  private long d;
  
  public a(String paramString, long paramLong) {
    this.c = paramString;
    this.d = paramLong;
  }
  
  public abstract f a(e parame, com.baidu.bbalbscesium.h.a parama);
  
  public abstract h a(String paramString, g paramg);
  
  public String a() {
    return this.c;
  }
  
  public void a(long paramLong) {
    this.d = paramLong;
  }
  
  public final void a(b paramb) {
    this.a = paramb;
    this.b = paramb.b.c().b("cs");
  }
  
  public abstract void a(d paramd);
  
  public long b() {
    return this.d;
  }
  
  class a implements Comparator<a> {
    public int a(a param1a1, a param1a2) {
      int i = param1a1.b() - param1a2.b() cmp 0L;
      if (i != 0) {
        if (i > 0) {
          i = -1;
        } else {
          i = 1;
        } 
        return i;
      } 
      return param1a1.a().compareTo(param1a2.a());
    }
  }
  
  public static class b {
    public Context a;
    
    public com.baidu.bbalbscesium.n.a b;
  }
  
  public static abstract class c {
    private static final String e = "target-pkg-";
    
    private static final int f = 3;
    
    private com.baidu.bbalbscesium.n.a.a a;
    
    private String b;
    
    private String c;
    
    private boolean d = true;
    
    public c(com.baidu.bbalbscesium.n.a.a param1a, String param1String) {
      this.a = param1a;
      this.b = param1String;
      this.c = "target-pkg-" + Base64.encodeToString(param1String.getBytes(), 3);
    }
    
    public abstract void a(JSONObject param1JSONObject) throws JSONException;
    
    public void a(boolean param1Boolean) {
      this.d = param1Boolean;
    }
    
    public boolean a() {
      if (this.d)
        try {
          JSONObject jSONObject = new JSONObject();
          this();
          b(jSONObject);
          this.a.a(this.c, jSONObject.toString(), true);
          a(false);
          return true;
        } catch (Exception exception) {} 
      return false;
    }
    
    public abstract void b(JSONObject param1JSONObject) throws JSONException;
    
    public boolean b() {
      String str = this.a.a(this.c, true);
      if (!TextUtils.isEmpty(str))
        try {
          JSONObject jSONObject = new JSONObject();
          this(str);
          a(jSONObject);
          a(false);
          return true;
        } catch (Exception exception) {} 
      return false;
    }
  }
  
  public static class d {}
  
  public static class e {
    public boolean a;
  }
  
  public static class f {
    public static final int d = 0;
    
    public static final int e = -1;
    
    public static final int f = 0;
    
    public static final int g = -100;
    
    private int a;
    
    private int b;
    
    public Exception c;
    
    public f(int param1Int1, int param1Int2, Exception param1Exception) {
      this.a = param1Int1;
      this.b = param1Int2;
      this.c = param1Exception;
    }
    
    public static f a() {
      return a(0);
    }
    
    public static f a(int param1Int) {
      return new f(-1, param1Int, null);
    }
    
    public static f a(Exception param1Exception) {
      return new f(-1, 0, param1Exception);
    }
    
    public static f d() {
      return new f(0, 0, null);
    }
    
    public int b() {
      return this.a;
    }
    
    public int c() {
      return this.b;
    }
  }
  
  public static class g {
    public boolean a;
  }
  
  public static class h {
    public static final int d = 0;
    
    public static final int e = -1;
    
    public static final int f = -2;
    
    public static final int g = -100;
    
    public com.baidu.bbalbscesium.h.a a;
    
    public int b;
    
    public Exception c;
    
    public h(int param1Int, com.baidu.bbalbscesium.h.a param1a, Exception param1Exception) {
      this.b = param1Int;
      this.a = param1a;
      this.c = param1Exception;
    }
    
    public static h a() {
      return new h(-1, null, null);
    }
    
    public static h a(int param1Int) {
      return new h(param1Int, null, null);
    }
    
    public static h a(int param1Int, Exception param1Exception) {
      return new h(param1Int, null, param1Exception);
    }
    
    public static h a(com.baidu.bbalbscesium.h.a param1a) {
      return new h(0, param1a, null);
    }
    
    public static h a(Exception param1Exception) {
      return new h(-1, null, param1Exception);
    }
    
    public boolean b() {
      boolean bool;
      if (this.b == 0) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\j\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */