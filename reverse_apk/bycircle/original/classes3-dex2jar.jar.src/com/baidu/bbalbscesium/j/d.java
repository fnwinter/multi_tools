package com.baidu.bbalbscesium.j;

import android.content.ContentResolver;
import android.content.Context;
import android.content.UriMatcher;
import android.content.pm.PackageManager;
import android.net.Uri;
import com.baidu.bbalbscesium.h;
import com.baidu.bbalbscesium.i.h;
import com.baidu.bbalbscesium.i.i;
import java.io.ByteArrayOutputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class d extends a {
  private static final boolean i = false;
  
  private static final String j = "Cesium";
  
  private static final int k = 1;
  
  private static final int l = 2;
  
  private static final int m = 2;
  
  private static final long n = 5L;
  
  private static final int o = 6;
  
  private static final int p = 16;
  
  private Context g;
  
  private g h;
  
  public d() {
    super("upc", 9000000L);
    g g1 = new g();
    this.h = g1;
    g1.a();
  }
  
  private a a(String paramString, int paramInt1, List<d.b> paramList, int paramInt2, f paramf) {
    for (d.b b : paramList) {
      if (a(paramString, paramInt1, d.b.b(b), paramInt2, paramf)) {
        b.b();
        return d.b.b(b);
      } 
    } 
    return null;
  }
  
  private String a(String paramString, int paramInt, a parama) {
    return String.format("content://%s/dat/v1/i%d/%s", new Object[] { b(paramString), Integer.valueOf(paramInt), parama.b() });
  }
  
  private String a(String paramString, a parama) {
    return String.format("content://%s/dic/v1/%s", new Object[] { b(paramString), parama.b() });
  }
  
  private void a(UriMatcher paramUriMatcher) {
    paramUriMatcher.addURI(b(this.g.getPackageName()), "dat/v1/*/*", 1);
    paramUriMatcher.addURI(b(this.g.getPackageName()), "dic/v1/*", 2);
  }
  
  private boolean a(int paramInt, a parama) {
    return a(Uri.parse(a(this.g.getPackageName(), paramInt, parama)));
  }
  
  private boolean a(Uri paramUri) {
    Context context = this.g;
    ContentResolver contentResolver = context.getContentResolver();
    try {
      this.h.a(context, context.getPackageName(), paramUri, 65);
      this.h.b(contentResolver, paramUri, 1);
      return true;
    } catch (Exception exception) {
      return false;
    } 
  }
  
  private boolean a(Uri paramUri, int paramInt) {
    Context context = this.g;
    ContentResolver contentResolver = context.getContentResolver();
    try {
      this.h.a(context, paramUri, paramInt);
      this.h.a(contentResolver, paramUri, paramInt);
      return true;
    } catch (Exception exception) {
      return false;
    } 
  }
  
  private boolean a(a parama) {
    return a(Uri.parse(a(this.g.getPackageName(), parama)));
  }
  
  private boolean a(c paramc, List<a> paramList) {
    // Byte code:
    //   0: aload_0
    //   1: getfield g : Landroid/content/Context;
    //   4: invokevirtual getContentResolver : ()Landroid/content/ContentResolver;
    //   7: astore #8
    //   9: new android/content/UriMatcher
    //   12: dup
    //   13: iconst_m1
    //   14: invokespecial <init> : (I)V
    //   17: astore #7
    //   19: aload_0
    //   20: aload #7
    //   22: invokespecial a : (Landroid/content/UriMatcher;)V
    //   25: aload #8
    //   27: invokevirtual getPersistedUriPermissions : ()Ljava/util/List;
    //   30: astore #6
    //   32: aload #6
    //   34: ifnull -> 51
    //   37: aload #6
    //   39: astore #5
    //   41: aload #6
    //   43: invokeinterface size : ()I
    //   48: ifne -> 58
    //   51: aload #8
    //   53: invokevirtual getOutgoingPersistedUriPermissions : ()Ljava/util/List;
    //   56: astore #5
    //   58: aload #5
    //   60: ifnull -> 433
    //   63: aload #5
    //   65: invokeinterface size : ()I
    //   70: ifne -> 76
    //   73: goto -> 433
    //   76: aload #5
    //   78: invokeinterface iterator : ()Ljava/util/Iterator;
    //   83: astore #5
    //   85: aload #5
    //   87: invokeinterface hasNext : ()Z
    //   92: ifeq -> 334
    //   95: aload #5
    //   97: invokeinterface next : ()Ljava/lang/Object;
    //   102: checkcast android/content/UriPermission
    //   105: astore #9
    //   107: aload #9
    //   109: invokevirtual getUri : ()Landroid/net/Uri;
    //   112: astore #6
    //   114: aload #7
    //   116: aload #6
    //   118: invokevirtual match : (Landroid/net/Uri;)I
    //   121: istore #4
    //   123: aload #6
    //   125: invokevirtual getPathSegments : ()Ljava/util/List;
    //   128: astore #8
    //   130: iconst_3
    //   131: istore_3
    //   132: iload #4
    //   134: iconst_1
    //   135: if_icmpeq -> 144
    //   138: iload #4
    //   140: iconst_2
    //   141: if_icmpne -> 176
    //   144: aload #9
    //   146: invokevirtual isWritePermission : ()Z
    //   149: ifeq -> 176
    //   152: aload #9
    //   154: invokevirtual isReadPermission : ()Z
    //   157: ifeq -> 163
    //   160: goto -> 165
    //   163: iconst_2
    //   164: istore_3
    //   165: aload_0
    //   166: aload #6
    //   168: iload_3
    //   169: invokespecial a : (Landroid/net/Uri;I)Z
    //   172: pop
    //   173: goto -> 85
    //   176: iload #4
    //   178: iconst_1
    //   179: if_icmpne -> 262
    //   182: aload #8
    //   184: iconst_2
    //   185: invokeinterface get : (I)Ljava/lang/Object;
    //   190: checkcast java/lang/String
    //   193: astore #9
    //   195: aload #9
    //   197: iconst_1
    //   198: invokevirtual substring : (I)Ljava/lang/String;
    //   201: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   204: invokevirtual intValue : ()I
    //   207: istore_3
    //   208: goto -> 215
    //   211: astore #9
    //   213: iconst_m1
    //   214: istore_3
    //   215: iload_3
    //   216: iflt -> 323
    //   219: iload_3
    //   220: aload_1
    //   221: invokevirtual a : ()I
    //   224: if_icmplt -> 230
    //   227: goto -> 323
    //   230: aload #8
    //   232: iconst_3
    //   233: invokeinterface get : (I)Ljava/lang/Object;
    //   238: checkcast java/lang/String
    //   241: astore #8
    //   243: aload_1
    //   244: iload_3
    //   245: invokevirtual b : (I)Lcom/baidu/bbalbscesium/j/d$a;
    //   248: invokevirtual b : ()Ljava/lang/String;
    //   251: aload #8
    //   253: invokevirtual equals : (Ljava/lang/Object;)Z
    //   256: ifne -> 85
    //   259: goto -> 323
    //   262: iload #4
    //   264: iconst_2
    //   265: if_icmpne -> 85
    //   268: aload #8
    //   270: iconst_2
    //   271: invokeinterface get : (I)Ljava/lang/Object;
    //   276: checkcast java/lang/String
    //   279: astore #8
    //   281: aload_2
    //   282: invokeinterface iterator : ()Ljava/util/Iterator;
    //   287: astore #9
    //   289: aload #9
    //   291: invokeinterface hasNext : ()Z
    //   296: ifeq -> 323
    //   299: aload #9
    //   301: invokeinterface next : ()Ljava/lang/Object;
    //   306: checkcast com/baidu/bbalbscesium/j/d$a
    //   309: invokevirtual b : ()Ljava/lang/String;
    //   312: aload #8
    //   314: invokevirtual equals : (Ljava/lang/Object;)Z
    //   317: ifeq -> 289
    //   320: goto -> 85
    //   323: aload_0
    //   324: aload #6
    //   326: iconst_1
    //   327: invokespecial a : (Landroid/net/Uri;I)Z
    //   330: pop
    //   331: goto -> 85
    //   334: aload_1
    //   335: invokevirtual a : ()I
    //   338: istore #4
    //   340: iconst_0
    //   341: istore_3
    //   342: iload_3
    //   343: iload #4
    //   345: if_icmpge -> 380
    //   348: aload_0
    //   349: aload_0
    //   350: getfield g : Landroid/content/Context;
    //   353: invokevirtual getPackageName : ()Ljava/lang/String;
    //   356: iload_3
    //   357: aload_1
    //   358: iload_3
    //   359: invokevirtual b : (I)Lcom/baidu/bbalbscesium/j/d$a;
    //   362: invokestatic myUid : ()I
    //   365: aconst_null
    //   366: invokespecial a : (Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;ILcom/baidu/bbalbscesium/j/d$f;)Z
    //   369: ifne -> 374
    //   372: iconst_1
    //   373: ireturn
    //   374: iinc #3, 1
    //   377: goto -> 342
    //   380: aload_2
    //   381: invokeinterface size : ()I
    //   386: istore #4
    //   388: iconst_0
    //   389: istore_3
    //   390: iload_3
    //   391: iload #4
    //   393: if_icmpge -> 431
    //   396: aload_0
    //   397: aload_0
    //   398: getfield g : Landroid/content/Context;
    //   401: invokevirtual getPackageName : ()Ljava/lang/String;
    //   404: aload_2
    //   405: iload_3
    //   406: invokeinterface get : (I)Ljava/lang/Object;
    //   411: checkcast com/baidu/bbalbscesium/j/d$a
    //   414: invokestatic myUid : ()I
    //   417: invokespecial a : (Ljava/lang/String;Lcom/baidu/bbalbscesium/j/d$a;I)Z
    //   420: ifne -> 425
    //   423: iconst_1
    //   424: ireturn
    //   425: iinc #3, 1
    //   428: goto -> 390
    //   431: iconst_0
    //   432: ireturn
    //   433: iconst_1
    //   434: ireturn
    // Exception table:
    //   from	to	target	type
    //   195	208	211	java/lang/Exception
  }
  
  private boolean a(String paramString, int paramInt1, a parama, int paramInt2, f paramf) {
    // Byte code:
    //   0: aload_0
    //   1: aload_1
    //   2: iload_2
    //   3: aload_3
    //   4: invokespecial a : (Ljava/lang/String;ILcom/baidu/bbalbscesium/j/d$a;)Ljava/lang/String;
    //   7: invokestatic parse : (Ljava/lang/String;)Landroid/net/Uri;
    //   10: astore_1
    //   11: iconst_0
    //   12: istore_2
    //   13: iload_2
    //   14: iconst_2
    //   15: if_icmpge -> 72
    //   18: aload #5
    //   20: ifnull -> 35
    //   23: aload #5
    //   25: aload #5
    //   27: getfield a : I
    //   30: iconst_1
    //   31: iadd
    //   32: putfield a : I
    //   35: aload_0
    //   36: getfield h : Lcom/baidu/bbalbscesium/j/d$g;
    //   39: aload_0
    //   40: getfield g : Landroid/content/Context;
    //   43: aload_1
    //   44: iconst_0
    //   45: iload #4
    //   47: iconst_1
    //   48: invokevirtual a : (Landroid/content/Context;Landroid/net/Uri;III)I
    //   51: istore #6
    //   53: iload #6
    //   55: istore_2
    //   56: goto -> 74
    //   59: astore_3
    //   60: ldc2_w 5
    //   63: invokestatic sleep : (J)V
    //   66: iinc #2, 1
    //   69: goto -> 13
    //   72: iconst_m1
    //   73: istore_2
    //   74: iload_2
    //   75: ifne -> 80
    //   78: iconst_1
    //   79: ireturn
    //   80: aload #5
    //   82: ifnull -> 97
    //   85: aload #5
    //   87: aload #5
    //   89: getfield b : I
    //   92: iconst_1
    //   93: iadd
    //   94: putfield b : I
    //   97: iconst_0
    //   98: ireturn
    //   99: astore_3
    //   100: goto -> 66
    // Exception table:
    //   from	to	target	type
    //   23	35	59	finally
    //   35	53	59	finally
    //   60	66	99	java/lang/Exception
  }
  
  private boolean a(String paramString, a parama, int paramInt) {
    Uri uri = Uri.parse(a(paramString, parama));
    byte b = 0;
    while (true) {
      if (b < 2) {
        try {
        
        } finally {
          parama = null;
          try {
            Thread.sleep(5L);
          } catch (Exception exception) {}
          b++;
        } 
      } else {
        paramInt = -1;
      } 
      return (paramInt == 0);
    } 
  }
  
  private String b(String paramString) {
    return paramString + ".cesium";
  }
  
  private static byte[] c(String paramString) {
    if (paramString.length() % 2 == 0) {
      int i = paramString.length() / 2;
      byte[] arrayOfByte = new byte[i];
      byte b = 0;
      while (b < i) {
        int k = b * 2;
        int j = Character.digit(paramString.charAt(k), 16);
        k = Character.digit(paramString.charAt(k + 1), 16);
        if (j != -1 && k != -1) {
          arrayOfByte[b] = (byte)(j * 16 + k);
          b++;
          continue;
        } 
        throw new IllegalArgumentException("input is not hexadecimal");
      } 
      return arrayOfByte;
    } 
    throw new IllegalArgumentException("Expected a string of even length");
  }
  
  public a.f a(a.e parame, h.a parama) {
    return a.f.d();
  }
  
  public a.h a(String paramString, a.g paramg) {
    Byte byte_;
    byte b;
    byte[] arrayOfByte2;
    PackageManager packageManager = this.g.getPackageManager();
    try {
      b = packageManager.getPackageUid(paramString, 0);
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      b = -1;
    } 
    if (b < 0)
      return a.h.a(); 
    f f = new f();
    c c2 = new c(this);
    d d1 = new d();
    d d2 = new d();
    byte b4;
    for (b4 = 0; b4 < 16; b4++) {
      a a1 = a.a(b4);
      if (a(paramString, a1, b)) {
        d1.a(a1);
      } else {
        d2.a(a1);
      } 
    } 
    for (b4 = 0; b4 < 32; b4++) {
      a a2 = a(paramString, b4, d1.a(), b, f);
      a a1 = a2;
      if (a2 == null)
        a1 = a(paramString, b4, d2.a(), b, f); 
      if (a1 == null)
        return a.h.a(); 
      c2.a(a1);
    } 
    byte[] arrayOfByte3 = c2.b();
    byte b2 = "0".getBytes()[0];
    byte b1 = "O".getBytes()[0];
    byte b3 = "V".getBytes()[0];
    byte[] arrayOfByte1 = new byte[3];
    arrayOfByte1[0] = b2;
    boolean bool = true;
    arrayOfByte1[1] = b1;
    arrayOfByte1[2] = b3;
    b4 = 0;
    while (true) {
      c2 = null;
      if (b4 < 3) {
        b1 = arrayOfByte1[b4];
        a a1 = a.a(b1, false);
        if (a(paramString, 32, a1, b, f)) {
          a a2 = a.a(b1, bool);
          if (a(paramString, 33, a2, b, f)) {
            c c = new c(this);
            c.a(a1);
            c.a(a2);
            byte_ = Byte.valueOf(c.b()[0]);
            break;
          } 
        } 
        b4++;
        continue;
      } 
      arrayOfByte1 = null;
      break;
    } 
    if (arrayOfByte1 == null) {
      c c = new c(this);
      for (b4 = 32; b4 < 34; b4++) {
        a a2 = a(paramString, b4, d1.a(), b, f);
        a a1 = a2;
        if (a2 == null)
          a1 = a(paramString, b4, d2.a(), b, f); 
        if (a1 == null)
          return a.h.a(); 
        c.a(a1);
      } 
      byte_ = Byte.valueOf(c.b()[0]);
    } else {
      bool = false;
    } 
    c c1 = c2;
    if (bool) {
      c c = new c(this);
      for (b4 = 34; b4 < 94; b4++) {
        a a2 = a(paramString, b4, d1.a(), b, f);
        a a1 = a2;
        if (a2 == null)
          a1 = a(paramString, b4, d2.a(), b, f); 
        if (a1 == null)
          break; 
        c.a(a1);
      } 
      c1 = c2;
      if (c.a() > 0)
        arrayOfByte2 = c.b(); 
    } 
    return a.h.a((new e(arrayOfByte3, byte_.byteValue(), arrayOfByte2)).a());
  }
  
  public void a(a.d paramd) {
    this.g = this.a.a;
  }
  
  static final class a implements Comparable<a> {
    private static final String[] b = new String[] { 
        "read0", "read1", "read2", "read3", "access0", "access1", "access2", "access3", "sync0", "sync1", 
        "sync2", "sync3", "open0", "open1", "open2", "open3" };
    
    private final int a;
    
    private a(int param1Int) {
      this.a = param1Int;
    }
    
    public static a a(byte param1Byte, boolean param1Boolean) {
      int i;
      if (param1Boolean) {
        i = (param1Byte & 0xFF) >> 4;
        return a(i);
      } 
      i &= 0xF;
      return a(i);
    }
    
    public static a a(int param1Int) {
      if (param1Int >= 0 && param1Int < 16)
        return new a(param1Int); 
      throw new IllegalArgumentException("invalid idx " + param1Int);
    }
    
    public byte a() {
      return (byte)this.a;
    }
    
    public int a(a param1a) {
      return this.a - param1a.a;
    }
    
    public String b() {
      return b[this.a];
    }
    
    public boolean equals(Object param1Object) {
      boolean bool = true;
      if (this == param1Object)
        return true; 
      if (param1Object == null || a.class != param1Object.getClass())
        return false; 
      param1Object = param1Object;
      if (this.a != ((a)param1Object).a)
        bool = false; 
      return bool;
    }
    
    public int hashCode() {
      return this.a;
    }
  }
  
  static class b {
    private Map<d.a, Integer> a = new HashMap<>();
    
    public List<d.a> a() {
      ArrayList<?> arrayList1 = new ArrayList(this.a.entrySet());
      Collections.sort(arrayList1, new a(this));
      ArrayList<d.a> arrayList = new ArrayList(6);
      int i = Math.min(6, arrayList1.size());
      for (byte b1 = 0; b1 < i; b1++) {
        Map.Entry entry = (Map.Entry)arrayList1.get(b1);
        if (((Integer)entry.getValue()).intValue() > 1)
          arrayList.add(entry.getKey()); 
      } 
      return arrayList;
    }
    
    public void a(d.a param1a) {
      Integer integer = this.a.get(param1a);
      if (integer == null) {
        integer = Integer.valueOf(1);
      } else {
        integer = Integer.valueOf(integer.intValue() + 1);
      } 
      this.a.put(param1a, integer);
    }
    
    class a implements Comparator<Map.Entry<d.a, Integer>> {
      final d.b a;
      
      a(d.b this$0) {}
      
      public int a(Map.Entry<d.a, Integer> param2Entry1, Map.Entry<d.a, Integer> param2Entry2) {
        int i = ((Integer)param2Entry2.getValue()).intValue() - ((Integer)param2Entry1.getValue()).intValue();
        return (i != 0) ? i : ((d.a)param2Entry1.getKey()).a(param2Entry2.getKey());
      }
    }
  }
  
  class a implements Comparator<Map.Entry<a, Integer>> {
    final d.b a;
    
    a(d this$0) {}
    
    public int a(Map.Entry<d.a, Integer> param1Entry1, Map.Entry<d.a, Integer> param1Entry2) {
      int i = ((Integer)param1Entry2.getValue()).intValue() - ((Integer)param1Entry1.getValue()).intValue();
      return (i != 0) ? i : ((d.a)param1Entry1.getKey()).a(param1Entry2.getKey());
    }
  }
  
  class c {
    private int a = 33;
    
    private d.a[] b = new d.a[33];
    
    private int c;
    
    final d d;
    
    public c(d this$0) {}
    
    public c(d this$0, byte[] param1ArrayOfbyte) {
      if (param1ArrayOfbyte != null && param1ArrayOfbyte.length > 0)
        for (byte b = 0; b < param1ArrayOfbyte.length; b++) {
          d.a a2 = d.a.a(param1ArrayOfbyte[b], false);
          d.a a1 = d.a.a(param1ArrayOfbyte[b], true);
          a(a2);
          a(a1);
        }  
    }
    
    private void a(int param1Int) {
      d.a[] arrayOfA = this.b;
      if (param1Int - arrayOfA.length > 0) {
        int i = arrayOfA.length;
        i += i >> 1;
        if (i - param1Int >= 0)
          param1Int = i; 
        this.b = Arrays.<d.a>copyOf(arrayOfA, param1Int);
      } 
    }
    
    public int a() {
      return this.c;
    }
    
    public void a(d.a param1a) {
      a(this.c + 1);
      d.a[] arrayOfA = this.b;
      int i = this.c;
      this.c = i + 1;
      arrayOfA[i] = param1a;
    }
    
    public d.a b(int param1Int) {
      if (param1Int < this.c)
        return this.b[param1Int]; 
      throw new IndexOutOfBoundsException("idx " + param1Int + " size " + this.c);
    }
    
    public byte[] b() {
      ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
      byte b = 0;
      while (true) {
        int i = this.c;
        if (b < i / 2) {
          int j = b * 2;
          i = b(j).a();
          byteArrayOutputStream.write((byte)((b(j + 1).a() & 0xFF) << 4 | i & 0xFF));
          b++;
          continue;
        } 
        if (i % 2 != 0)
          byteArrayOutputStream.write((byte)(b(i - 1).a() & 0xFF)); 
        return byteArrayOutputStream.toByteArray();
      } 
    }
  }
  
  static class d {
    private List<b> a = new ArrayList<>();
    
    public List<b> a() {
      ArrayList<b> arrayList = new ArrayList<>(this.a);
      Collections.sort(arrayList, new a(this));
      return arrayList;
    }
    
    public void a(d.a param1a) {
      this.a.add(new b(param1a));
    }
    
    class a implements Comparator<b> {
      final d.d a;
      
      a(d.d this$0) {}
      
      public int a(d.d.b param2b1, d.d.b param2b2) {
        return d.d.b.a(param2b1) - d.d.b.a(param2b2);
      }
    }
    
    static class b {
      private int a;
      
      private d.a b;
      
      public b(d.a param2a) {
        this.b = param2a;
      }
      
      public d.a a() {
        return this.b;
      }
      
      public void b() {
        this.a++;
      }
    }
  }
  
  class a implements Comparator<d.b> {
    final d.d a;
    
    a(d this$0) {}
    
    public int a(d.d.b param1b1, d.d.b param1b2) {
      return d.d.b.a(param1b1) - d.d.b.a(param1b2);
    }
  }
  
  static class b {
    private int a;
    
    private d.a b;
    
    public b(d.a param1a) {
      this.b = param1a;
    }
    
    public d.a a() {
      return this.b;
    }
    
    public void b() {
      this.a++;
    }
  }
  
  static class e {
    byte[] a;
    
    byte b;
    
    byte[] c;
    
    public e(byte[] param1ArrayOfbyte1, byte param1Byte, byte[] param1ArrayOfbyte2) {
      this.a = param1ArrayOfbyte1;
      this.b = param1Byte;
      this.c = param1ArrayOfbyte2;
    }
    
    public static e a(h.a param1a) {
      try {
        byte[] arrayOfByte = d.a(param1a.b());
        if (arrayOfByte.length > 16)
          return null; 
        byte b = param1a.e().getBytes("UTF-8")[0];
        if (param1a.c() != null) {
          byte[] arrayOfByte1 = param1a.c().getBytes("UTF-8");
        } else {
          param1a = null;
        } 
        return new e(arrayOfByte, b, (byte[])param1a);
      } catch (Exception exception) {
        return null;
      } 
    }
    
    public h.a a() {
      try {
        String str1 = com.baidu.bbalbscesium.m.c.a(this.a, "", true);
        String str2 = new String();
        this(new byte[] { this.b }, "UTF-8");
        if (this.c != null) {
          null = (h.a)new String();
          this(this.c, "UTF-8");
        } else {
          null = null;
        } 
        return h.a(str1, str2, (String)null);
      } catch (Exception exception) {
        return null;
      } 
    }
  }
  
  static class f {
    public int a;
    
    public int b;
    
    public int c = 16;
    
    public String toString() {
      return "";
    }
  }
  
  static class g {
    private Method a;
    
    private Method b;
    
    private Method c;
    
    private Method d;
    
    private Method e;
    
    public int a(Context param1Context, Uri param1Uri, int param1Int1, int param1Int2, int param1Int3) throws i.a {
      try {
        return ((Integer)this.a.invoke(param1Context, new Object[] { param1Uri, Integer.valueOf(param1Int1), Integer.valueOf(param1Int2), Integer.valueOf(param1Int3) })).intValue();
      } catch (Exception exception) {
        throw new i.a(exception);
      } 
    }
    
    void a() {
      try {
        this.a = i.a(Context.class, i.a(h.a()), new Class[] { Uri.class, int.class, int.class, int.class });
        this.b = i.a(Context.class, i.a(h.d()), new Class[] { String.class, Uri.class, int.class });
        this.c = i.a(ContentResolver.class, i.a(h.g()), new Class[] { Uri.class, int.class });
        this.d = i.a(Context.class, i.a(h.f()), new Class[] { Uri.class, int.class });
        this.e = i.a(ContentResolver.class, i.a(h.e()), new Class[] { Uri.class, int.class });
      } catch (Exception exception) {}
    }
    
    public void a(ContentResolver param1ContentResolver, Uri param1Uri, int param1Int) throws i.a {
      try {
        this.e.invoke(param1ContentResolver, new Object[] { param1Uri, Integer.valueOf(param1Int) });
        return;
      } catch (Exception exception) {
        throw new i.a(exception);
      } 
    }
    
    public void a(Context param1Context, Uri param1Uri, int param1Int) throws i.a {
      try {
        this.d.invoke(param1Context, new Object[] { param1Uri, Integer.valueOf(param1Int) });
        return;
      } catch (Exception exception) {
        throw new i.a(exception);
      } 
    }
    
    public void a(Context param1Context, String param1String, Uri param1Uri, int param1Int) throws i.a {
      try {
        this.b.invoke(param1Context, new Object[] { param1String, param1Uri, Integer.valueOf(param1Int) });
        return;
      } catch (Exception exception) {
        throw new i.a(exception);
      } 
    }
    
    public void b(ContentResolver param1ContentResolver, Uri param1Uri, int param1Int) throws i.a {
      try {
        this.c.invoke(param1ContentResolver, new Object[] { param1Uri, Integer.valueOf(param1Int) });
        return;
      } catch (Exception exception) {
        throw new i.a(exception);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\j\d.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */