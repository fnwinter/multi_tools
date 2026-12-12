package com.baidu.bbalbscesium;

import android.text.TextUtils;
import com.baidu.bbalbscesium.k.a.c;
import com.baidu.bbalbscesium.k.a.g;
import com.baidu.bbalbscesium.m.b;
import com.baidu.bbalbscesium.o.c;
import java.io.UnsupportedEncodingException;
import java.util.Iterator;
import org.json.JSONException;
import org.json.JSONObject;

public class f {
  private static final String e = "CuidV266Info";
  
  private static final boolean f = false;
  
  public static final String g = "libcuid.so";
  
  private static final String h = "ZGV2aWNlaWQ=";
  
  private static final String i = "aW1laQ==";
  
  private static final String j = "dmVy";
  
  private static final int k = 2;
  
  public static final String l = "0";
  
  public static final String m = "O";
  
  private static final int n = 14;
  
  public String a;
  
  public String b;
  
  public int c = 2;
  
  private int d = 0;
  
  public static f a(String paramString) {
    return b(c(paramString));
  }
  
  public static f a(String paramString1, String paramString2) {
    if (!TextUtils.isEmpty(paramString1)) {
      int i;
      f f1 = new f();
      f1.a = paramString1;
      if (TextUtils.isEmpty(paramString2)) {
        i = 0;
      } else {
        i = paramString2.length();
      } 
      f1.d = i;
      if (i < 14) {
        paramString1 = paramString2;
        if (TextUtils.isEmpty(paramString2))
          paramString1 = "0"; 
        f1.b = paramString1;
      } 
      return f1;
    } 
    return null;
  }
  
  public static boolean a(int paramInt) {
    boolean bool;
    if (paramInt >= 14) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static f b(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return null; 
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      Iterator<String> iterator = jSONObject.keys();
      String str = "0";
      paramString = "0";
      while (true) {
        int i;
        boolean bool = iterator.hasNext();
        if (bool) {
          String str2 = iterator.next();
          if (e("ZGV2aWNlaWQ=").equals(str2) || e("dmVy").equals(str2))
            continue; 
          paramString = jSONObject.optString(str2, "0");
          continue;
        } 
        String str1 = jSONObject.getString(e("ZGV2aWNlaWQ="));
        int j = jSONObject.getInt(e("dmVy"));
        if (TextUtils.isEmpty(paramString)) {
          i = 0;
        } else {
          i = paramString.length();
        } 
        if (!TextUtils.isEmpty(str1)) {
          f f1 = new f();
          this();
          f1.a = str1;
          f1.c = j;
          f1.d = i;
          if (i < 14) {
            if (TextUtils.isEmpty(paramString))
              paramString = str; 
            f1.b = paramString;
          } 
          f1.a();
          return f1;
        } 
        return null;
      } 
    } catch (JSONException jSONException) {
      c.a((Throwable)jSONException);
    } 
    return null;
  }
  
  private static String c(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return null; 
    try {
      byte[] arrayOfByte = g.a();
      return new String(c.a(arrayOfByte, arrayOfByte, b.a(paramString.getBytes())));
    } catch (Exception exception) {
      c.a(exception);
      return "";
    } 
  }
  
  private static String d(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return null; 
    try {
      byte[] arrayOfByte = g.a();
      return b.a(c.b(arrayOfByte, arrayOfByte, paramString.getBytes()), "utf-8");
    } catch (UnsupportedEncodingException null) {
    
    } catch (Exception exception) {}
    c.a(exception);
    return "";
  }
  
  private static String e(String paramString) {
    return new String(b.a(paramString.getBytes()));
  }
  
  private String f() {
    try {
      JSONObject jSONObject = new JSONObject();
      this();
      return jSONObject.put(e("ZGV2aWNlaWQ="), this.a).put(e("aW1laQ=="), this.b).put(e("dmVy"), this.c).toString();
    } catch (JSONException jSONException) {
      c.a((Throwable)jSONException);
      return null;
    } 
  }
  
  public static boolean f(String paramString) {
    return TextUtils.isEmpty(paramString);
  }
  
  boolean a() {
    String str;
    boolean bool1 = c();
    boolean bool = true;
    if (bool1) {
      str = "O";
    } else if (d()) {
      str = "0";
    } else {
      return false;
    } 
    this.b = str;
    return bool;
  }
  
  public String b() {
    String str2 = this.b;
    String str1 = str2;
    if (TextUtils.isEmpty(str2))
      str1 = "0"; 
    return this.a + "|" + str1;
  }
  
  boolean c() {
    return a(this.d);
  }
  
  boolean d() {
    return f(this.b);
  }
  
  public String e() {
    return d(f());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\f.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */