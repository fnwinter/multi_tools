package com.baidu.trace;

import android.content.Context;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashSet;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

public class bd {
  private static Context a;
  
  private static final Set<String> b = new HashSet<>();
  
  private static final Set<String> c = new HashSet<>();
  
  private static bd d;
  
  private static a e = a.a;
  
  public static bd a() {
    // Byte code:
    //   0: ldc com/baidu/trace/bd
    //   2: monitorenter
    //   3: getstatic com/baidu/trace/bd.d : Lcom/baidu/trace/bd;
    //   6: ifnonnull -> 130
    //   9: new com/baidu/trace/bd
    //   12: astore_0
    //   13: aload_0
    //   14: invokespecial <init> : ()V
    //   17: aload_0
    //   18: putstatic com/baidu/trace/bd.d : Lcom/baidu/trace/bd;
    //   21: getstatic android/os/Build.SUPPORTED_ABIS : [Ljava/lang/String;
    //   24: iconst_0
    //   25: aaload
    //   26: astore_0
    //   27: aload_0
    //   28: ifnonnull -> 38
    //   31: getstatic com/baidu/trace/bd$a.a : Lcom/baidu/trace/bd$a;
    //   34: astore_0
    //   35: goto -> 126
    //   38: aload_0
    //   39: ldc 'arm'
    //   41: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   44: ifeq -> 62
    //   47: aload_0
    //   48: ldc 'v7'
    //   50: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   53: ifeq -> 62
    //   56: getstatic com/baidu/trace/bd$a.b : Lcom/baidu/trace/bd$a;
    //   59: putstatic com/baidu/trace/bd.e : Lcom/baidu/trace/bd$a;
    //   62: aload_0
    //   63: ldc 'arm'
    //   65: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   68: ifeq -> 86
    //   71: aload_0
    //   72: ldc '64'
    //   74: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   77: ifeq -> 86
    //   80: getstatic com/baidu/trace/bd$a.c : Lcom/baidu/trace/bd$a;
    //   83: putstatic com/baidu/trace/bd.e : Lcom/baidu/trace/bd$a;
    //   86: aload_0
    //   87: ldc 'x86'
    //   89: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   92: ifeq -> 122
    //   95: aload_0
    //   96: ldc '64'
    //   98: invokevirtual contains : (Ljava/lang/CharSequence;)Z
    //   101: ifeq -> 115
    //   104: getstatic com/baidu/trace/bd$a.e : Lcom/baidu/trace/bd$a;
    //   107: astore_0
    //   108: aload_0
    //   109: putstatic com/baidu/trace/bd.e : Lcom/baidu/trace/bd$a;
    //   112: goto -> 122
    //   115: getstatic com/baidu/trace/bd$a.d : Lcom/baidu/trace/bd$a;
    //   118: astore_0
    //   119: goto -> 108
    //   122: getstatic com/baidu/trace/bd.e : Lcom/baidu/trace/bd$a;
    //   125: astore_0
    //   126: aload_0
    //   127: putstatic com/baidu/trace/bd.e : Lcom/baidu/trace/bd$a;
    //   130: getstatic com/baidu/trace/bd.d : Lcom/baidu/trace/bd;
    //   133: astore_0
    //   134: ldc com/baidu/trace/bd
    //   136: monitorexit
    //   137: aload_0
    //   138: areturn
    //   139: astore_0
    //   140: ldc com/baidu/trace/bd
    //   142: monitorexit
    //   143: aload_0
    //   144: athrow
    // Exception table:
    //   from	to	target	type
    //   3	27	139	finally
    //   31	35	139	finally
    //   38	62	139	finally
    //   62	86	139	finally
    //   86	108	139	finally
    //   108	112	139	finally
    //   115	119	139	finally
    //   122	126	139	finally
    //   126	130	139	finally
    //   130	134	139	finally
    //   140	143	139	finally
  }
  
  public static void a(Context paramContext) {
    if (a == null)
      a = paramContext; 
  }
  
  private static void a(InputStream paramInputStream, FileOutputStream paramFileOutputStream) throws IOException {
    // Byte code:
    //   0: sipush #4096
    //   3: newarray byte
    //   5: astore_3
    //   6: aload_0
    //   7: aload_3
    //   8: invokevirtual read : ([B)I
    //   11: istore_2
    //   12: iload_2
    //   13: iconst_m1
    //   14: if_icmpeq -> 27
    //   17: aload_1
    //   18: aload_3
    //   19: iconst_0
    //   20: iload_2
    //   21: invokevirtual write : ([BII)V
    //   24: goto -> 6
    //   27: aload_1
    //   28: invokevirtual flush : ()V
    //   31: aload_0
    //   32: invokevirtual close : ()V
    //   35: aload_1
    //   36: invokevirtual close : ()V
    //   39: return
    //   40: astore_3
    //   41: aload_0
    //   42: invokevirtual close : ()V
    //   45: aload_1
    //   46: invokevirtual close : ()V
    //   49: aload_3
    //   50: athrow
    //   51: astore_0
    //   52: return
    //   53: astore_0
    //   54: goto -> 39
    // Exception table:
    //   from	to	target	type
    //   6	12	40	finally
    //   17	24	40	finally
    //   27	31	40	finally
    //   31	35	53	java/io/IOException
    //   35	39	53	java/io/IOException
    //   41	45	51	java/io/IOException
    //   45	49	51	java/io/IOException
  }
  
  private static void a(Throwable paramThrowable) {
    Log.e("bd", "loadException", paramThrowable);
    for (String str : c)
      Log.e("bd", str + " Failed to load."); 
  }
  
  private boolean a(String paramString, a parama) {
    StringBuilder stringBuilder = new StringBuilder("lib/");
    stringBuilder.append(parama.b()).append("/");
    String str1 = stringBuilder.toString();
    String str3 = str1 + paramString;
    FileOutputStream fileOutputStream = null;
    String str2 = null;
    str1 = str2;
    try {
      ZipFile zipFile = new ZipFile();
      str1 = str2;
      this(a.getPackageCodePath());
      try {
        File file = new File();
        this(b(), paramString);
        ZipEntry zipEntry = zipFile.getEntry(str3);
        if (zipEntry == null)
          return false; 
        InputStream inputStream = zipFile.getInputStream((ZipEntry)iOException);
        fileOutputStream = new FileOutputStream();
        this(file);
        a(inputStream, fileOutputStream);
      } catch (Exception exception1) {
        ZipFile zipFile1 = zipFile;
      } finally {
        Exception exception1;
        paramString = null;
      } 
    } catch (Exception exception) {
      FileOutputStream fileOutputStream1 = fileOutputStream;
    } finally {}
    str1 = paramString;
    Log.e("bd", "copyError", exception);
    if (paramString != null)
      try {
        paramString.close();
      } catch (IOException iOException) {} 
    return false;
  }
  
  private boolean a(String paramString1, String paramString2) {
    return !a(paramString2, a.b) ? b(paramString1, paramString2) : d(paramString2, paramString1);
  }
  
  private static String b() {
    File file = new File(a.getFilesDir(), "libs");
    file.mkdirs();
    return file.getAbsolutePath();
  }
  
  private boolean b(String paramString1, String paramString2) {
    return a(paramString2, a.a) ? d(paramString2, paramString1) : false;
  }
  
  private boolean c(String paramString1, String paramString2) {
    return !a(paramString2, a.d) ? a(paramString1, paramString2) : d(paramString2, paramString1);
  }
  
  private boolean d(String paramString1, String paramString2) {
    try {
      null = new File();
      this(b(), paramString1);
      System.load(null.getAbsolutePath());
    } finally {
      Exception exception = null;
    } 
  }
  
  public final boolean a(String paramString) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: getstatic com/baidu/trace/bd.b : Ljava/util/Set;
    //   5: astore #4
    //   7: aload #4
    //   9: monitorenter
    //   10: aload #4
    //   12: aload_1
    //   13: invokeinterface contains : (Ljava/lang/Object;)Z
    //   18: ifeq -> 28
    //   21: aload #4
    //   23: monitorexit
    //   24: aload_0
    //   25: monitorexit
    //   26: iconst_1
    //   27: ireturn
    //   28: aload #4
    //   30: monitorexit
    //   31: aload_1
    //   32: invokestatic loadLibrary : (Ljava/lang/String;)V
    //   35: aload #4
    //   37: monitorenter
    //   38: aload #4
    //   40: aload_1
    //   41: invokeinterface add : (Ljava/lang/Object;)Z
    //   46: pop
    //   47: aload #4
    //   49: monitorexit
    //   50: aload_0
    //   51: monitorexit
    //   52: iconst_1
    //   53: ireturn
    //   54: astore #5
    //   56: aload #4
    //   58: monitorexit
    //   59: aload #5
    //   61: athrow
    //   62: astore #5
    //   64: aload #4
    //   66: monitorexit
    //   67: aload #5
    //   69: athrow
    //   70: astore #4
    //   72: aload_1
    //   73: invokestatic mapLibraryName : (Ljava/lang/String;)Ljava/lang/String;
    //   76: astore #4
    //   78: getstatic com/baidu/trace/be.a : [I
    //   81: getstatic com/baidu/trace/bd.e : Lcom/baidu/trace/bd$a;
    //   84: invokevirtual ordinal : ()I
    //   87: iaload
    //   88: istore_2
    //   89: iload_2
    //   90: iconst_1
    //   91: if_icmpeq -> 178
    //   94: iload_2
    //   95: iconst_2
    //   96: if_icmpeq -> 167
    //   99: iload_2
    //   100: iconst_3
    //   101: if_icmpeq -> 156
    //   104: iload_2
    //   105: iconst_4
    //   106: if_icmpeq -> 130
    //   109: iload_2
    //   110: iconst_5
    //   111: if_icmpeq -> 119
    //   114: iconst_0
    //   115: istore_3
    //   116: goto -> 195
    //   119: aload_0
    //   120: aload_1
    //   121: aload #4
    //   123: invokespecial c : (Ljava/lang/String;Ljava/lang/String;)Z
    //   126: istore_3
    //   127: goto -> 195
    //   130: aload_0
    //   131: aload #4
    //   133: getstatic com/baidu/trace/bd$a.e : Lcom/baidu/trace/bd$a;
    //   136: invokespecial a : (Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
    //   139: ifne -> 145
    //   142: goto -> 119
    //   145: aload_0
    //   146: aload #4
    //   148: aload_1
    //   149: invokespecial d : (Ljava/lang/String;Ljava/lang/String;)Z
    //   152: istore_3
    //   153: goto -> 195
    //   156: aload_0
    //   157: aload_1
    //   158: aload #4
    //   160: invokespecial b : (Ljava/lang/String;Ljava/lang/String;)Z
    //   163: istore_3
    //   164: goto -> 195
    //   167: aload_0
    //   168: aload_1
    //   169: aload #4
    //   171: invokespecial a : (Ljava/lang/String;Ljava/lang/String;)Z
    //   174: istore_3
    //   175: goto -> 195
    //   178: aload_0
    //   179: aload #4
    //   181: getstatic com/baidu/trace/bd$a.c : Lcom/baidu/trace/bd$a;
    //   184: invokespecial a : (Ljava/lang/String;Lcom/baidu/trace/bd$a;)Z
    //   187: istore_3
    //   188: iload_3
    //   189: ifne -> 145
    //   192: goto -> 167
    //   195: aload_0
    //   196: monitorexit
    //   197: iload_3
    //   198: ireturn
    //   199: astore_1
    //   200: aload_0
    //   201: monitorexit
    //   202: aload_1
    //   203: athrow
    // Exception table:
    //   from	to	target	type
    //   2	10	70	finally
    //   10	24	62	finally
    //   28	38	70	finally
    //   38	50	54	finally
    //   56	62	70	finally
    //   64	70	70	finally
    //   72	89	199	finally
    //   119	127	199	finally
    //   130	142	199	finally
    //   145	153	199	finally
    //   156	164	199	finally
    //   167	175	199	finally
    //   178	188	199	finally
    //   200	202	199	finally
  }
  
  enum a {
    a, b, c, d, e;
    
    private static final a[] g;
    
    private String f;
    
    static {
      a a2 = new a("ARMEABI", 0, "armeabi");
      a = a2;
      a a3 = new a("ARMV7", 1, "armeabi-v7a");
      b = a3;
      a a4 = new a("ARM64", 2, "arm64-v8a");
      c = a4;
      a a1 = new a("X86", 3, "x86");
      d = a1;
      a a5 = new a("X86_64", 4, "x86_64");
      e = a5;
      g = new a[] { a2, a3, a4, a1, a5 };
    }
    
    a(String param1String1) {
      this.f = param1String1;
    }
    
    public static a[] a() {
      return (a[])g.clone();
    }
    
    public final String b() {
      return this.f;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bd.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */