package com.baidu.bbalbscesium;

import android.content.Context;
import android.text.TextUtils;
import com.baidu.bbalbscesium.i.a;
import com.baidu.bbalbscesium.j.a;
import com.baidu.bbalbscesium.j.b;
import com.baidu.bbalbscesium.m.c;
import com.baidu.bbalbscesium.n.a;
import com.baidu.bbalbscesium.o.a;
import com.baidu.bbalbscesium.o.c;
import java.io.File;
import java.io.RandomAccessFile;
import java.nio.channels.FileLock;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;

public class h {
  private static boolean g = false;
  
  private static String h;
  
  private static final String i = "CuidV270Manager";
  
  private static final String j = "bohrium";
  
  private static final String k = "libbh.so";
  
  private Context a;
  
  private a.a b;
  
  private volatile FileLock c;
  
  private volatile RandomAccessFile d;
  
  private b e;
  
  d f;
  
  public h(Context paramContext, a parama, d paramd) {
    if (paramContext != null) {
      this.a = paramContext.getApplicationContext();
      a.a a1 = parama.c().b("bohrium");
      this.b = a1;
      a1.a();
      this.f = paramd;
      a(parama);
      return;
    } 
    throw new NullPointerException("context should not be null!!!");
  }
  
  public static a a(String paramString1, String paramString2, String paramString3) {
    if (!TextUtils.isEmpty(paramString1) && !TextUtils.isEmpty(paramString2))
      try {
        String str = a(paramString1);
        long l = System.currentTimeMillis();
        a a1 = new a();
        this();
        a.a(a1, paramString1);
        a.b(a1, str);
        a.a(a1, l);
        a.a(a1, 1);
        a.c(a1, paramString3);
        a.d(a1, paramString2);
        return a1;
      } catch (Exception exception) {
        c.a(exception);
      }  
    return null;
  }
  
  private String a(Context paramContext) {
    String str2 = h;
    String str1 = str2;
    if (TextUtils.isEmpty(str2))
      str1 = "123456"; 
    return str1;
  }
  
  private static String a(String paramString) {
    String str;
    try {
      a a2 = new a();
      this();
      byte[] arrayOfByte = a2.a(paramString.getBytes("UTF-8"));
      a a1 = new a();
      this("ABCDEFGHIJKLMNOPQRSTUVWXYZ234567=", false, false);
      str = a1.a(arrayOfByte);
    } catch (Exception exception) {
      exception.printStackTrace();
      str = "";
    } 
    return str;
  }
  
  private String a(boolean paramBoolean) {
    return this.b.a("libbh.so", paramBoolean);
  }
  
  private void a(a parama) {
    b b2 = new b(new b());
    a.b b1 = new a.b();
    b1.a = this.a;
    b1.b = parama;
    a.d d1 = new a.d();
    for (a a1 : b2.a()) {
      a1.a(b1);
      a1.a(d1);
    } 
    this.e = b2;
  }
  
  public static a b(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return null; 
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      String str1 = jSONObject.optString("dik", "");
      String str2 = jSONObject.optString("cck", "");
      long l = jSONObject.optLong("ctk", 0L);
      int i = jSONObject.optInt("vsk", 1);
      paramString = jSONObject.optString("ek", "");
      String str3 = jSONObject.optString("v270fk", "V");
      if (!TextUtils.isEmpty(str1)) {
        a a1 = new a();
        this();
        a.a(a1, str1);
        a.b(a1, str2);
        a.a(a1, l);
        a.a(a1, i);
        a.c(a1, paramString);
        a.d(a1, str3);
        return a1;
      } 
    } catch (Exception exception) {
      c.a(exception);
    } 
    return null;
  }
  
  public static void d(String paramString) {
    h = paramString;
  }
  
  public a a(f paramf) {
    if (paramf != null) {
      a a1 = new a();
      a.a(a1, System.currentTimeMillis());
      a.a(a1, 1);
      try {
        String str2 = paramf.b;
        byte b1 = 0;
        a.d(a1, str2.substring(0, 1));
        a.a(a1, paramf.a);
        a.b(a1, a(paramf.a));
        String[] arrayOfString = a.n;
        int i = arrayOfString.length;
        while (b1 < i) {
          if (!arrayOfString[b1].equals(a.b(a1))) {
            b1++;
            continue;
          } 
          return a1;
        } 
        String str1 = paramf.b;
        if (str1 != null && str1.length() >= 2)
          a.c(a1, paramf.b.substring(1)); 
        return a1;
      } catch (Exception exception) {
        return null;
      } 
    } 
    throw new IllegalArgumentException("arg non-nullable is expected");
  }
  
  public a a(String paramString1, String paramString2) {
    a a1 = this.e.a(paramString2);
    a.g g = new a.g();
    g.a = true;
    a.h h1 = a1.a(paramString1, g);
    return (h1 != null && h1.b()) ? h1.a : null;
  }
  
  public void a(a parama) {
    a.e e = new a.e();
    Iterator<a> iterator = this.e.a().iterator();
    while (iterator.hasNext())
      ((a)iterator.next()).a(e, parama); 
  }
  
  public boolean a() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield b : Lcom/baidu/bbalbscesium/n/a$a;
    //   6: ldc_w '.lock'
    //   9: invokevirtual a : (Ljava/lang/String;)Ljava/io/File;
    //   12: astore #4
    //   14: aload #4
    //   16: invokevirtual exists : ()Z
    //   19: istore_2
    //   20: iload_2
    //   21: ifne -> 38
    //   24: aload #4
    //   26: invokevirtual createNewFile : ()Z
    //   29: pop
    //   30: goto -> 38
    //   33: astore_3
    //   34: aload_3
    //   35: invokevirtual printStackTrace : ()V
    //   38: new java/io/RandomAccessFile
    //   41: astore_3
    //   42: aload_3
    //   43: aload #4
    //   45: ldc_w 'rw'
    //   48: invokespecial <init> : (Ljava/io/File;Ljava/lang/String;)V
    //   51: iconst_0
    //   52: istore_1
    //   53: iload_1
    //   54: bipush #100
    //   56: if_icmpge -> 118
    //   59: aload_0
    //   60: aload_3
    //   61: invokevirtual getChannel : ()Ljava/nio/channels/FileChannel;
    //   64: invokevirtual lock : ()Ljava/nio/channels/FileLock;
    //   67: putfield c : Ljava/nio/channels/FileLock;
    //   70: aload_0
    //   71: aload_3
    //   72: putfield d : Ljava/io/RandomAccessFile;
    //   75: aload_0
    //   76: monitorexit
    //   77: iconst_1
    //   78: ireturn
    //   79: astore #4
    //   81: goto -> 102
    //   84: astore #4
    //   86: ldc2_w 100
    //   89: invokestatic sleep : (J)V
    //   92: iinc #1, 1
    //   95: goto -> 53
    //   98: astore #4
    //   100: aconst_null
    //   101: astore_3
    //   102: aload #4
    //   104: invokestatic a : (Ljava/lang/Throwable;)V
    //   107: aload_0
    //   108: getfield c : Ljava/nio/channels/FileLock;
    //   111: ifnonnull -> 118
    //   114: aload_3
    //   115: invokestatic a : (Ljava/io/Closeable;)V
    //   118: aload_0
    //   119: monitorexit
    //   120: iconst_0
    //   121: ireturn
    //   122: astore_3
    //   123: aload_0
    //   124: monitorexit
    //   125: aload_3
    //   126: athrow
    // Exception table:
    //   from	to	target	type
    //   2	20	122	finally
    //   24	30	33	java/io/IOException
    //   24	30	122	finally
    //   34	38	122	finally
    //   38	51	98	java/lang/Exception
    //   38	51	122	finally
    //   59	75	84	java/nio/channels/OverlappingFileLockException
    //   59	75	79	java/lang/Exception
    //   59	75	122	finally
    //   86	92	79	java/lang/Exception
    //   86	92	122	finally
    //   102	118	122	finally
    //   123	125	122	finally
  }
  
  public boolean a(a parama, boolean paramBoolean1, boolean paramBoolean2) {
    if (parama != null && !TextUtils.isEmpty(a.a(parama))) {
      if (!paramBoolean2)
        try {
          File file = new File();
          this(this.b.b(), "libbh.so");
          if (file.exists()) {
            a a1 = b(a(true));
            if (a1 != null) {
              String str2 = a1.d();
              if (!TextUtils.isEmpty(str2) && str2.equals(parama.d()))
                return true; 
            } 
          } 
          String str1 = parama.f();
          return this.b.a("libbh.so", str1, paramBoolean1);
        } catch (Exception exception) {
          exception.printStackTrace();
          return false;
        }  
      String str = exception.f();
      return this.b.a("libbh.so", str, paramBoolean1);
    } 
    throw new NullPointerException("content should not be null");
  }
  
  public a b() {
    return !(new File(this.b.b(), "libbh.so")).exists() ? null : b(a(true));
  }
  
  public a c(String paramString) {
    paramString = a(this.a);
    String str = c.a(("com.baidu" + paramString).getBytes(), true);
    a a1 = new a();
    a.a(a1, System.currentTimeMillis());
    a.a(a1, 1);
    a.a(a1, str);
    a.d(a1, "E");
    a.b(a1, a(str));
    a.c(a1, "RO");
    return a1;
  }
  
  public void c() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: getfield c : Ljava/nio/channels/FileLock;
    //   6: astore_1
    //   7: aload_1
    //   8: ifnull -> 31
    //   11: aload_0
    //   12: getfield c : Ljava/nio/channels/FileLock;
    //   15: invokevirtual release : ()V
    //   18: goto -> 26
    //   21: astore_1
    //   22: aload_1
    //   23: invokevirtual printStackTrace : ()V
    //   26: aload_0
    //   27: aconst_null
    //   28: putfield c : Ljava/nio/channels/FileLock;
    //   31: aload_0
    //   32: getfield d : Ljava/io/RandomAccessFile;
    //   35: invokestatic a : (Ljava/io/Closeable;)V
    //   38: aload_0
    //   39: aconst_null
    //   40: putfield d : Ljava/io/RandomAccessFile;
    //   43: aload_0
    //   44: monitorexit
    //   45: return
    //   46: astore_1
    //   47: aload_0
    //   48: monitorexit
    //   49: aload_1
    //   50: athrow
    // Exception table:
    //   from	to	target	type
    //   2	7	46	finally
    //   11	18	21	java/io/IOException
    //   11	18	46	finally
    //   22	26	46	finally
    //   26	31	46	finally
    //   31	43	46	finally
    //   47	49	46	finally
  }
  
  public a d() {
    a.g g = new a.g();
    g.a = true;
    List<?> list = this.e.a();
    Collections.sort(list, a.f);
    List<c> list1 = this.f.b(this.a);
    if (list1 != null)
      for (c c : list1) {
        if (c.d || !c.c)
          continue; 
        Iterator<?> iterator = list.iterator();
        while (iterator.hasNext()) {
          a.h h1 = ((a)iterator.next()).a(c.a.packageName, g);
          if (h1 != null && h1.b()) {
            a a1 = h1.a;
            if (a1 != null)
              return a1; 
          } 
        } 
      }  
    return null;
  }
  
  public static class a {
    private static final String g = "dik";
    
    private static final String h = "v270fk";
    
    private static final String i = "cck";
    
    private static final String j = "ek";
    
    private static final String k = "ctk";
    
    private static final String l = "vsk";
    
    private static final int m = 1;
    
    public static final String[] n = new String[] { "V", "O", "0" };
    
    private String a;
    
    private String b;
    
    private String c;
    
    private long d;
    
    private String e;
    
    private int f = 1;
    
    public String a() {
      return this.c;
    }
    
    public String b() {
      return this.a;
    }
    
    public String c() {
      return this.e;
    }
    
    public String d() {
      String str2 = this.b;
      String str1 = str2;
      if (TextUtils.isEmpty(str2))
        str1 = "0"; 
      StringBuilder stringBuilder = new StringBuilder();
      stringBuilder.append(this.a).append("|").append(str1);
      if ("V".equals(str1))
        stringBuilder.append(this.c); 
      if (!TextUtils.isEmpty(this.e))
        stringBuilder.append(this.e); 
      return stringBuilder.toString().trim();
    }
    
    public String e() {
      return this.b;
    }
    
    public boolean equals(Object param1Object) {
      boolean bool = true;
      if (this == param1Object)
        return true; 
      if (param1Object == null || a.class != param1Object.getClass())
        return false; 
      a a1 = (a)param1Object;
      if (this.f == a1.f && this.a.equals(a1.a) && this.b.equals(a1.b) && this.c.equals(a1.c)) {
        param1Object = this.e;
        String str = a1.e;
        boolean bool1 = bool;
        if (param1Object != str) {
          if (param1Object != null && param1Object.equals(str))
            return bool; 
        } else {
          return bool1;
        } 
      } 
      return false;
    }
    
    public String f() {
      try {
        JSONObject jSONObject = new JSONObject();
        this();
        jSONObject.put("dik", this.a);
        jSONObject.put("v270fk", this.b);
        jSONObject.put("cck", this.c);
        jSONObject.put("vsk", this.f);
        jSONObject.put("ctk", this.d);
        jSONObject.put("ek", this.e);
        return jSONObject.toString();
      } catch (JSONException jSONException) {
        c.a((Throwable)jSONException);
        return null;
      } 
    }
    
    public f g() {
      f f = new f();
      f.a = this.a;
      StringBuilder stringBuilder = new StringBuilder();
      stringBuilder.append(this.b);
      if ("V".equals(this.b))
        stringBuilder.append(this.c); 
      if (!TextUtils.isEmpty(this.e))
        stringBuilder.append(this.e); 
      f.b = stringBuilder.toString().trim();
      return f;
    }
    
    public int hashCode() {
      return Arrays.hashCode(new Object[] { this.a, this.b, this.c, this.e, Integer.valueOf(this.f) });
    }
    
    public static interface a {
      public static final String a = "0";
      
      public static final String b = "O";
      
      public static final String c = "V";
    }
  }
  
  public static interface a {
    public static final String a = "0";
    
    public static final String b = "O";
    
    public static final String c = "V";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\h.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */