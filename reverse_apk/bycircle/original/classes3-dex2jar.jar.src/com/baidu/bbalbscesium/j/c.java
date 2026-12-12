package com.baidu.bbalbscesium.j;

import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.system.Os;
import android.text.TextUtils;
import com.baidu.bbalbscesium.h;
import java.io.File;
import org.json.JSONException;
import org.json.JSONObject;

public class c extends a {
  private static final String i = "isc";
  
  private static final int j = 448;
  
  private static final int k = 256;
  
  private static final int l = 128;
  
  private static final int m = 64;
  
  private static final int n = 56;
  
  private static final int o = 32;
  
  private static final int p = 16;
  
  private static final int q = 8;
  
  private static final int r = 7;
  
  private static final int s = 4;
  
  private static final int t = 2;
  
  private static final int u = 1;
  
  private static final int v = -100;
  
  com.baidu.bbalbscesium.n.a.a g;
  
  private b h = new b(this);
  
  public c() {
    super("isc", 8000000L);
  }
  
  private a.f b(a.e parame, h.a parama) {
    this.h.e();
    this.g.a();
    if (parama.equals(this.h.a()))
      return a.f.d(); 
    this.h.a(parama);
    this.h.b(System.currentTimeMillis());
    return a.f.d();
  }
  
  private static boolean b(File paramFile, boolean paramBoolean) {
    char c1;
    if (paramBoolean) {
      c1 = 'ƴ';
    } else {
      c1 = 'ư';
    } 
    try {
      return true;
    } finally {
      paramFile = null;
    } 
  }
  
  private void c() {
    byte b1;
    if (a.a(this.g, this.a.b)) {
      b1 = 1;
    } else {
      b1 = 2;
    } 
    this.h.a(b1, 3L);
  }
  
  public a.f a(a.e parame, h.a parama) {
    return a.f.d();
  }
  
  public a.h a(String paramString, a.g paramg) {
    PackageManager packageManager = this.a.a.getPackageManager();
    c c1 = null;
    try {
      PackageInfo packageInfo = packageManager.getPackageInfo(paramString, 0);
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException = null;
    } 
    if (nameNotFoundException == null)
      return a.h.a(-2); 
    if (paramg.a) {
      c c2 = new c(this, paramString);
      c2.b();
      c1 = c2;
      if (paramString.equals(c2.e())) {
        c1 = c2;
        if (((PackageInfo)nameNotFoundException).lastUpdateTime == c2.d()) {
          a1 = c2.c();
          return a.h.a(a1);
        } 
      } 
    } 
    b b1 = new b(this);
    if (!b1.a((PackageInfo)nameNotFoundException))
      return a.h.a(-2); 
    if (paramg.a && c1 != null) {
      c1.a(b1);
      c1.a(System.currentTimeMillis());
      c1.c(((PackageInfo)nameNotFoundException).lastUpdateTime);
      c1.a((String)a1);
      c1.a();
    } 
    h.a a1 = b1.a();
    return a.h.a(a1);
  }
  
  public void a(a.d paramd) {
    this.g = this.b.b("isc");
  }
  
  static class a {
    static boolean a(com.baidu.bbalbscesium.n.a.a param1a, com.baidu.bbalbscesium.n.a param1a1) {
      while (param1a != null) {
        if (!a(param1a.b()))
          return false; 
        param1a = param1a.d();
      } 
      return a(param1a1.a());
    }
    
    private static boolean a(File param1File) {
      try {
        int i = (Os.stat(param1File.getAbsolutePath())).st_mode;
        return true;
      } finally {
        param1File = null;
      } 
    }
  }
  
  class b {
    private static final String h = "pub.dat";
    
    private static final String i = "pub_lst_ts";
    
    private static final String j = "pub_info";
    
    public static final int k = 0;
    
    public static final int l = 1;
    
    public static final int m = 2;
    
    public static final int n = 3;
    
    private static final String o = "d_form_ver";
    
    private static final int p = 1;
    
    private com.baidu.bbalbscesium.o.b a = new com.baidu.bbalbscesium.o.b();
    
    private long b;
    
    private h.a c;
    
    private boolean d;
    
    private boolean e = true;
    
    private int f;
    
    final c g;
    
    b(c this$0) {}
    
    private boolean a(String param1String) {
      if (!TextUtils.isEmpty(param1String))
        try {
          JSONObject jSONObject = new JSONObject();
          this(param1String);
          this.b = jSONObject.getLong("pub_lst_ts");
          this.c = h.b(jSONObject.getString("pub_info"));
          this.f = jSONObject.getInt("d_form_ver");
          this.d = false;
          return true;
        } catch (Exception exception) {} 
      return false;
    }
    
    public long a(long param1Long) {
      return this.a.a(param1Long);
    }
    
    public h.a a() {
      return this.c;
    }
    
    public void a(long param1Long1, long param1Long2) {
      if (this.a.a(param1Long1, param1Long2))
        this.d = true; 
    }
    
    public void a(h.a param1a) {
      if (!param1a.equals(this.c)) {
        this.c = param1a;
        this.d = true;
      } 
    }
    
    public boolean a(PackageInfo param1PackageInfo) {
      String str = this.g.g.a(new File(param1PackageInfo.applicationInfo.dataDir)).a("pub.dat", true);
      this.e = false;
      return a(str);
    }
    
    public long b() {
      return this.b;
    }
    
    public void b(long param1Long) {
      if (this.b != param1Long) {
        this.b = param1Long;
        this.d = true;
      } 
    }
    
    public boolean c() {
      return c.a(this.g.g.a("pub.dat"), true);
    }
    
    public boolean d() {
      if (this.e) {
        if (this.d)
          try {
            JSONObject jSONObject = new JSONObject();
            this();
            jSONObject.put("pub_info", this.c.f());
            jSONObject.put("pub_lst_ts", this.b);
            jSONObject.put("d_form_ver", 1);
            com.baidu.bbalbscesium.n.a.a a1 = this.g.g;
            a1.a("pub.dat", jSONObject.toString(), true);
            this.d = false;
            return true;
          } catch (Exception exception) {} 
        return false;
      } 
      throw new IllegalStateException();
    }
    
    public boolean e() {
      return a(this.g.g.a("pub.dat", true));
    }
  }
  
  class c extends a.c {
    private static final String n = "pkg";
    
    private static final String o = "last_fe_ts";
    
    private static final String p = "tar_pkg_lst_pub_ts";
    
    private static final String q = "tar_pkg_lst_up_ts";
    
    private static final String r = "info";
    
    private static final String s = "d_form_ver";
    
    private static final int t = 1;
    
    private int g;
    
    private String h;
    
    private long i;
    
    private long j;
    
    private long k;
    
    private h.a l;
    
    final c m;
    
    public c(c this$0, String param1String) {
      super(this$0.g, param1String);
    }
    
    public void a(c.b param1b) {
      a(param1b.a());
      b(param1b.b());
    }
    
    public void a(JSONObject param1JSONObject) throws JSONException {
      this.h = param1JSONObject.getString("pkg");
      this.j = param1JSONObject.getInt("tar_pkg_lst_pub_ts");
      this.i = param1JSONObject.getLong("last_fe_ts");
      this.l = h.b(param1JSONObject.getString("info"));
      this.k = param1JSONObject.getLong("tar_pkg_lst_up_ts");
      this.g = param1JSONObject.getInt("d_form_ver");
    }
    
    public boolean a(long param1Long) {
      if (this.i != param1Long) {
        this.i = param1Long;
        a(true);
        return true;
      } 
      return false;
    }
    
    public boolean a(h.a param1a) {
      if (!param1a.equals(this.l)) {
        this.l = param1a;
        a(true);
        return true;
      } 
      return false;
    }
    
    public boolean a(String param1String) {
      if (!param1String.equals(this.h)) {
        this.h = param1String;
        a(true);
        return true;
      } 
      return false;
    }
    
    public void b(JSONObject param1JSONObject) throws JSONException {
      param1JSONObject.put("pkg", this.h);
      param1JSONObject.put("last_fe_ts", this.i);
      param1JSONObject.put("tar_pkg_lst_pub_ts", this.j);
      param1JSONObject.put("info", this.l.f());
      param1JSONObject.put("tar_pkg_lst_up_ts", this.k);
      param1JSONObject.put("d_form_ver", 1);
    }
    
    public boolean b(long param1Long) {
      if (this.j != param1Long) {
        this.j = param1Long;
        a(true);
        return true;
      } 
      return false;
    }
    
    public h.a c() {
      return this.l;
    }
    
    public boolean c(long param1Long) {
      if (this.k != param1Long) {
        this.k = param1Long;
        a(true);
        return true;
      } 
      return false;
    }
    
    public long d() {
      return this.k;
    }
    
    public String e() {
      return this.h;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\j\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */