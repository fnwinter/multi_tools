package com.baidu.trace.b;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import android.text.TextUtils;
import com.baidu.trace.TraceJniInterface;
import com.baidu.trace.ad;
import com.baidu.trace.am;
import com.baidu.trace.api.analysis.OnAnalysisListener;
import com.baidu.trace.api.bos.OnBosListener;
import com.baidu.trace.api.entity.OnEntityListener;
import com.baidu.trace.api.fence.OnFenceListener;
import com.baidu.trace.api.track.OnTrackListener;
import com.baidu.trace.bt;
import com.baidu.trace.j;
import com.baidu.trace.model.BaseRequest;
import com.baidu.trace.model.ProtocolType;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.ProtocolException;
import java.net.URL;
import java.net.URLDecoder;
import java.util.concurrent.ExecutorService;
import java.util.regex.Pattern;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSession;
import org.json.JSONObject;

public final class a {
  public static ExecutorService a;
  
  public static ProtocolType b;
  
  private static final Pattern c = Pattern.compile("[0-9A-Fa-f]{4}");
  
  private static a d = null;
  
  private static b e = null;
  
  private static WeakReference<Context> f = null;
  
  private static boolean g = false;
  
  private static int h;
  
  private static int i;
  
  private static long j;
  
  static {
    a = null;
    b = ProtocolType.HTTPS;
    h = 5;
    i = Integer.MAX_VALUE;
    j = 60L;
  }
  
  private static String a(InputStream paramInputStream) {
    // Byte code:
    //   0: aload_0
    //   1: ifnonnull -> 7
    //   4: ldc ''
    //   6: areturn
    //   7: new java/io/BufferedReader
    //   10: dup
    //   11: new java/io/InputStreamReader
    //   14: dup
    //   15: aload_0
    //   16: invokespecial <init> : (Ljava/io/InputStream;)V
    //   19: invokespecial <init> : (Ljava/io/Reader;)V
    //   22: astore_0
    //   23: new java/lang/StringBuffer
    //   26: dup
    //   27: invokespecial <init> : ()V
    //   30: astore_1
    //   31: aload_0
    //   32: invokevirtual readLine : ()Ljava/lang/String;
    //   35: astore_2
    //   36: aload_2
    //   37: ifnull -> 49
    //   40: aload_1
    //   41: aload_2
    //   42: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
    //   45: pop
    //   46: goto -> 31
    //   49: aload_0
    //   50: invokevirtual close : ()V
    //   53: goto -> 83
    //   56: astore_0
    //   57: aload_0
    //   58: athrow
    //   59: astore_1
    //   60: aload_0
    //   61: invokevirtual close : ()V
    //   64: goto -> 70
    //   67: astore_0
    //   68: aload_0
    //   69: athrow
    //   70: aload_1
    //   71: athrow
    //   72: astore_2
    //   73: aload_0
    //   74: invokevirtual close : ()V
    //   77: goto -> 83
    //   80: astore_0
    //   81: aload_0
    //   82: athrow
    //   83: aload_1
    //   84: invokevirtual toString : ()Ljava/lang/String;
    //   87: invokestatic a : (Ljava/lang/String;)Ljava/lang/String;
    //   90: areturn
    //   91: astore_0
    //   92: goto -> 83
    //   95: astore_0
    //   96: goto -> 70
    // Exception table:
    //   from	to	target	type
    //   31	36	72	java/lang/Exception
    //   31	36	59	finally
    //   40	46	72	java/lang/Exception
    //   40	46	59	finally
    //   49	53	91	java/io/IOException
    //   49	53	56	finally
    //   60	64	95	java/io/IOException
    //   60	64	67	finally
    //   73	77	91	java/io/IOException
    //   73	77	80	finally
  }
  
  private static String a(String paramString) {
    try {
      JSONObject jSONObject = new JSONObject();
      this(paramString);
      if (jSONObject.has("data"))
        return new String(TraceJniInterface.getClearData(f.c(jSONObject.getString("data"))), "UTF-8"); 
    } catch (Exception exception) {}
    return paramString;
  }
  
  public static void a() {
    // Byte code:
    //   0: ldc com/baidu/trace/b/a
    //   2: monitorenter
    //   3: getstatic com/baidu/trace/b/a.f : Ljava/lang/ref/WeakReference;
    //   6: astore_0
    //   7: aload_0
    //   8: ifnull -> 19
    //   11: aload_0
    //   12: invokevirtual clear : ()V
    //   15: aconst_null
    //   16: putstatic com/baidu/trace/b/a.f : Ljava/lang/ref/WeakReference;
    //   19: getstatic com/baidu/trace/b/a.g : Z
    //   22: ifeq -> 74
    //   25: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   28: astore_0
    //   29: aload_0
    //   30: ifnonnull -> 36
    //   33: goto -> 74
    //   36: aload_0
    //   37: invokeinterface isShutdown : ()Z
    //   42: ifne -> 54
    //   45: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   48: invokeinterface shutdownNow : ()Ljava/util/List;
    //   53: pop
    //   54: aconst_null
    //   55: putstatic com/baidu/trace/b/a.d : Lcom/baidu/trace/b/a$a;
    //   58: aconst_null
    //   59: putstatic com/baidu/trace/b/a.e : Lcom/baidu/trace/b/a$b;
    //   62: aconst_null
    //   63: putstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   66: iconst_0
    //   67: putstatic com/baidu/trace/b/a.g : Z
    //   70: ldc com/baidu/trace/b/a
    //   72: monitorexit
    //   73: return
    //   74: ldc com/baidu/trace/b/a
    //   76: monitorexit
    //   77: return
    //   78: astore_0
    //   79: ldc com/baidu/trace/b/a
    //   81: monitorexit
    //   82: aload_0
    //   83: athrow
    //   84: astore_0
    //   85: goto -> 54
    // Exception table:
    //   from	to	target	type
    //   3	7	78	finally
    //   11	19	78	finally
    //   19	29	78	finally
    //   36	54	84	java/lang/Exception
    //   36	54	78	finally
    //   54	70	78	finally
    //   79	82	78	finally
  }
  
  public static void a(Context paramContext, Class<?> paramClass) {
    // Byte code:
    //   0: ldc com/baidu/trace/b/a
    //   2: monitorenter
    //   3: getstatic com/baidu/trace/b/a.f : Ljava/lang/ref/WeakReference;
    //   6: ifnonnull -> 25
    //   9: new java/lang/ref/WeakReference
    //   12: astore #6
    //   14: aload #6
    //   16: aload_0
    //   17: invokespecial <init> : (Ljava/lang/Object;)V
    //   20: aload #6
    //   22: putstatic com/baidu/trace/b/a.f : Ljava/lang/ref/WeakReference;
    //   25: getstatic com/baidu/trace/b/a.g : Z
    //   28: ifeq -> 43
    //   31: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   34: astore_0
    //   35: aload_0
    //   36: ifnull -> 43
    //   39: ldc com/baidu/trace/b/a
    //   41: monitorexit
    //   42: return
    //   43: new com/baidu/trace/b/a$a
    //   46: astore_0
    //   47: aload_0
    //   48: invokespecial <init> : ()V
    //   51: aload_0
    //   52: putstatic com/baidu/trace/b/a.d : Lcom/baidu/trace/b/a$a;
    //   55: new com/baidu/trace/b/a$b
    //   58: astore_0
    //   59: aload_0
    //   60: aconst_null
    //   61: invokespecial <init> : (Lcom/baidu/trace/b/a$b-IA;)V
    //   64: aload_0
    //   65: putstatic com/baidu/trace/b/a.e : Lcom/baidu/trace/b/a$b;
    //   68: ldc 'LBSTraceService'
    //   70: aload_1
    //   71: invokevirtual getSimpleName : ()Ljava/lang/String;
    //   74: invokevirtual equals : (Ljava/lang/Object;)Z
    //   77: ifeq -> 91
    //   80: invokestatic newSingleThreadExecutor : ()Ljava/util/concurrent/ExecutorService;
    //   83: astore_0
    //   84: aload_0
    //   85: putstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   88: goto -> 133
    //   91: getstatic com/baidu/trace/b/a.h : I
    //   94: istore_3
    //   95: getstatic com/baidu/trace/b/a.i : I
    //   98: istore_2
    //   99: getstatic com/baidu/trace/b/a.j : J
    //   102: lstore #4
    //   104: getstatic java/util/concurrent/TimeUnit.SECONDS : Ljava/util/concurrent/TimeUnit;
    //   107: astore_1
    //   108: new java/util/concurrent/LinkedBlockingQueue
    //   111: astore_0
    //   112: aload_0
    //   113: invokespecial <init> : ()V
    //   116: new java/util/concurrent/ThreadPoolExecutor
    //   119: dup
    //   120: iload_3
    //   121: iload_2
    //   122: lload #4
    //   124: aload_1
    //   125: aload_0
    //   126: invokespecial <init> : (IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V
    //   129: astore_0
    //   130: goto -> 84
    //   133: iconst_1
    //   134: putstatic com/baidu/trace/b/a.g : Z
    //   137: ldc com/baidu/trace/b/a
    //   139: monitorexit
    //   140: return
    //   141: astore_0
    //   142: ldc com/baidu/trace/b/a
    //   144: monitorexit
    //   145: aload_0
    //   146: athrow
    // Exception table:
    //   from	to	target	type
    //   3	25	141	finally
    //   25	35	141	finally
    //   43	84	141	finally
    //   84	88	141	finally
    //   91	130	141	finally
    //   133	137	141	finally
    //   142	145	141	finally
  }
  
  public static void a(BaseRequest paramBaseRequest, int paramInt1, String paramString1, c paramc, int paramInt2, String paramString2, Object paramObject) {
    d d = new d();
    d.a = paramInt1;
    d.b = paramInt2;
    d.c = paramString1;
    d.d = paramc;
    d.e = paramString2;
    d.f = paramBaseRequest;
    d.g = paramObject;
    ExecutorService executorService = a;
    if (executorService != null && !executorService.isShutdown())
      a.execute(d); 
  }
  
  public static boolean a(int paramInt1, int paramInt2, long paramLong) {
    // Byte code:
    //   0: ldc com/baidu/trace/b/a
    //   2: monitorenter
    //   3: iload_0
    //   4: iflt -> 94
    //   7: iload_1
    //   8: ifle -> 94
    //   11: iload_1
    //   12: iload_0
    //   13: if_icmplt -> 94
    //   16: lload_2
    //   17: lconst_0
    //   18: lcmp
    //   19: ifge -> 25
    //   22: goto -> 94
    //   25: getstatic com/baidu/trace/b/a.a : Ljava/util/concurrent/ExecutorService;
    //   28: astore #4
    //   30: aload #4
    //   32: instanceof java/util/concurrent/ThreadPoolExecutor
    //   35: ifeq -> 69
    //   38: aload #4
    //   40: checkcast java/util/concurrent/ThreadPoolExecutor
    //   43: astore #4
    //   45: aload #4
    //   47: iload_0
    //   48: invokevirtual setCorePoolSize : (I)V
    //   51: aload #4
    //   53: iload_1
    //   54: invokevirtual setMaximumPoolSize : (I)V
    //   57: aload #4
    //   59: lload_2
    //   60: getstatic java/util/concurrent/TimeUnit.SECONDS : Ljava/util/concurrent/TimeUnit;
    //   63: invokevirtual setKeepAliveTime : (JLjava/util/concurrent/TimeUnit;)V
    //   66: goto -> 81
    //   69: iload_0
    //   70: putstatic com/baidu/trace/b/a.h : I
    //   73: iload_1
    //   74: putstatic com/baidu/trace/b/a.i : I
    //   77: lload_2
    //   78: putstatic com/baidu/trace/b/a.j : J
    //   81: ldc com/baidu/trace/b/a
    //   83: monitorexit
    //   84: iconst_1
    //   85: ireturn
    //   86: astore #4
    //   88: ldc com/baidu/trace/b/a
    //   90: monitorexit
    //   91: aload #4
    //   93: athrow
    //   94: ldc com/baidu/trace/b/a
    //   96: monitorexit
    //   97: iconst_0
    //   98: ireturn
    // Exception table:
    //   from	to	target	type
    //   25	66	86	finally
    //   69	81	86	finally
    //   88	91	86	finally
  }
  
  private static String b(String paramString) {
    if (TextUtils.isEmpty(paramString))
      return ""; 
    StringBuilder stringBuilder = new StringBuilder("");
    int j = paramString.length();
    for (int i = 0; i < j; i++) {
      char c = paramString.charAt(i);
      if (c == '\\' && i < j - 1) {
        int k = i + 1;
        char c1 = paramString.charAt(k);
        if (c1 == 'u' && k <= j - 5) {
          String str = paramString.substring(i + 2, i + 6);
          if (c.matcher(str).find()) {
            stringBuilder.append((char)Integer.parseInt(str, 16));
            i += 5;
            continue;
          } 
        } 
        stringBuilder.append(c).append(c1);
        i = k;
        continue;
      } 
      stringBuilder.append(c);
      continue;
    } 
    return stringBuilder.toString();
  }
  
  static final class a extends Handler {
    public final void handleMessage(Message param1Message) {
      super.handleMessage(param1Message);
    }
  }
  
  static final class b implements HostnameVerifier {
    private b() {}
    
    public final boolean verify(String param1String, SSLSession param1SSLSession) {
      return "api.map.baidu.com".equals(param1String);
    }
  }
  
  public enum c {
    a, b;
  }
  
  static final class d implements Runnable {
    protected int a;
    
    protected int b;
    
    protected String c;
    
    protected a.c d;
    
    protected String e;
    
    protected BaseRequest f;
    
    protected Object g;
    
    private String a(ProtocolType param1ProtocolType, String param1String) throws Exception {
      HttpURLConnection httpURLConnection;
      URL uRL = a(param1String);
      if (uRL == null)
        return ""; 
      if (ProtocolType.HTTPS == param1ProtocolType) {
        httpURLConnection = (HttpsURLConnection)uRL.openConnection();
      } else {
        httpURLConnection = (HttpURLConnection)uRL.openConnection();
      } 
      return a(httpURLConnection) ? b(httpURLConnection) : "";
    }
    
    private URL a(String param1String) {
      URL uRL1;
      URL uRL2 = null;
      try {
        URL uRL;
        if (a.c.a == this.d) {
          URL uRL3 = new URL();
          String str = this.e;
          StringBuilder stringBuilder = new StringBuilder();
          this();
          this(stringBuilder.append(param1String).append("?").append(str).toString());
          uRL = uRL3;
        } else {
          URL uRL3 = uRL2;
          if (a.c.b == this.d) {
            uRL = new URL((String)uRL);
          } else {
            return uRL3;
          } 
        } 
        uRL1 = uRL;
      } catch (MalformedURLException malformedURLException) {
        uRL1 = uRL2;
      } 
      return uRL1;
    }
    
    private static void a(int param1Int1, BaseRequest param1BaseRequest, int param1Int2, String param1String, int param1Int3, Object param1Object) {
      if (param1Int1 != 0) {
        if (param1Int1 != 1) {
          if (param1Int1 != 2) {
            if (param1Int1 != 3) {
              if (param1Int1 == 4)
                com.baidu.trace.a.a(param1BaseRequest, param1Int3, false, param1Int2, param1String, (OnAnalysisListener)param1Object); 
              return;
            } 
            j.a(param1BaseRequest, param1Int3, false, param1Int2, param1String, (OnBosListener)param1Object, a.-$$Nest$sfgetd());
            return;
          } 
          bt.a(param1BaseRequest, param1Int3, false, param1Int2, param1String, (OnTrackListener)param1Object);
          return;
        } 
        ad.a(param1BaseRequest, param1Int3, false, param1Int2, param1String, (OnEntityListener)param1Object);
        return;
      } 
      am.a(param1BaseRequest, param1Int3, false, param1Int2, param1String, (OnFenceListener)param1Object);
    }
    
    private static void a(int param1Int1, BaseRequest param1BaseRequest, String param1String, int param1Int2, Object param1Object) {
      if (param1Int1 != 0) {
        if (param1Int1 != 1) {
          if (param1Int1 != 2) {
            if (param1Int1 != 3) {
              if (param1Int1 == 4)
                com.baidu.trace.a.a(param1BaseRequest, param1Int2, true, 0, a.-$$Nest$smb(param1String), (OnAnalysisListener)param1Object); 
              return;
            } 
            j.a(param1BaseRequest, param1Int2, true, 0, a.-$$Nest$smb(param1String), (OnBosListener)param1Object, null);
            return;
          } 
          bt.a(param1BaseRequest, param1Int2, true, 0, a.-$$Nest$smb(param1String), (OnTrackListener)param1Object);
          return;
        } 
        ad.a(param1BaseRequest, param1Int2, true, 0, a.-$$Nest$smb(param1String), (OnEntityListener)param1Object);
        return;
      } 
      try {
        am.a(param1BaseRequest, param1Int2, true, 0, URLDecoder.decode(param1String, "UTF-8"), (OnFenceListener)param1Object);
        return;
      } catch (Exception exception) {
        am.a(param1BaseRequest, param1Int2, false, 14000, "响应解析失败", (OnFenceListener)param1Object);
        return;
      } 
    }
    
    private boolean a(HttpURLConnection param1HttpURLConnection) {
      try {
        param1HttpURLConnection.setRequestMethod(this.d.name());
        param1HttpURLConnection.setConnectTimeout(10000);
        param1HttpURLConnection.setReadTimeout(15000);
        param1HttpURLConnection.setUseCaches(false);
        return true;
      } catch (ProtocolException protocolException) {
        return false;
      } 
    }
    
    private String b(HttpURLConnection param1HttpURLConnection) {
      // Byte code:
      //   0: aconst_null
      //   1: astore #9
      //   3: aconst_null
      //   4: astore #7
      //   6: aconst_null
      //   7: astore #8
      //   9: aconst_null
      //   10: astore #10
      //   12: aload #9
      //   14: astore #4
      //   16: aload #7
      //   18: astore #6
      //   20: aload #8
      //   22: astore #5
      //   24: aload_1
      //   25: instanceof javax/net/ssl/HttpsURLConnection
      //   28: istore_2
      //   29: iload_2
      //   30: ifeq -> 382
      //   33: aload #9
      //   35: astore #4
      //   37: aload #7
      //   39: astore #6
      //   41: aload #8
      //   43: astore #5
      //   45: aload_1
      //   46: checkcast javax/net/ssl/HttpsURLConnection
      //   49: invokestatic -$$Nest$sfgete : ()Lcom/baidu/trace/b/a$b;
      //   52: invokevirtual setHostnameVerifier : (Ljavax/net/ssl/HostnameVerifier;)V
      //   55: aload #9
      //   57: astore #4
      //   59: aload #7
      //   61: astore #6
      //   63: aload #8
      //   65: astore #5
      //   67: getstatic com/baidu/trace/b/a$c.b : Lcom/baidu/trace/b/a$c;
      //   70: aload_0
      //   71: getfield d : Lcom/baidu/trace/b/a$c;
      //   74: if_acmpne -> 309
      //   77: aload #9
      //   79: astore #4
      //   81: aload #7
      //   83: astore #6
      //   85: aload #8
      //   87: astore #5
      //   89: aload_1
      //   90: ldc 'Content-Type'
      //   92: ldc 'application/x-www-form-urlencoded;charset=UTF-8'
      //   94: invokevirtual setRequestProperty : (Ljava/lang/String;Ljava/lang/String;)V
      //   97: aload #9
      //   99: astore #4
      //   101: aload #7
      //   103: astore #6
      //   105: aload #8
      //   107: astore #5
      //   109: aload_1
      //   110: iconst_1
      //   111: invokevirtual setDoOutput : (Z)V
      //   114: aload #9
      //   116: astore #4
      //   118: aload #7
      //   120: astore #6
      //   122: aload #8
      //   124: astore #5
      //   126: aload_1
      //   127: iconst_1
      //   128: invokevirtual setDoInput : (Z)V
      //   131: aload #9
      //   133: astore #4
      //   135: aload #7
      //   137: astore #6
      //   139: aload #8
      //   141: astore #5
      //   143: aload_1
      //   144: invokevirtual getOutputStream : ()Ljava/io/OutputStream;
      //   147: astore #11
      //   149: aload #9
      //   151: astore #4
      //   153: aload #7
      //   155: astore #6
      //   157: aload #8
      //   159: astore #5
      //   161: new java/io/BufferedWriter
      //   164: astore_3
      //   165: aload #9
      //   167: astore #4
      //   169: aload #7
      //   171: astore #6
      //   173: aload #8
      //   175: astore #5
      //   177: new java/io/OutputStreamWriter
      //   180: astore #10
      //   182: aload #9
      //   184: astore #4
      //   186: aload #7
      //   188: astore #6
      //   190: aload #8
      //   192: astore #5
      //   194: aload #10
      //   196: aload #11
      //   198: ldc 'UTF-8'
      //   200: invokespecial <init> : (Ljava/io/OutputStream;Ljava/lang/String;)V
      //   203: aload #9
      //   205: astore #4
      //   207: aload #7
      //   209: astore #6
      //   211: aload #8
      //   213: astore #5
      //   215: aload_3
      //   216: aload #10
      //   218: invokespecial <init> : (Ljava/io/Writer;)V
      //   221: aload #9
      //   223: astore #4
      //   225: aload #7
      //   227: astore #6
      //   229: aload #8
      //   231: astore #5
      //   233: aload_3
      //   234: aload_0
      //   235: getfield e : Ljava/lang/String;
      //   238: invokevirtual write : (Ljava/lang/String;)V
      //   241: aload #9
      //   243: astore #4
      //   245: aload #7
      //   247: astore #6
      //   249: aload #8
      //   251: astore #5
      //   253: aload_3
      //   254: invokevirtual flush : ()V
      //   257: aload #9
      //   259: astore #4
      //   261: aload #7
      //   263: astore #6
      //   265: aload #8
      //   267: astore #5
      //   269: aload_3
      //   270: invokevirtual close : ()V
      //   273: aload #9
      //   275: astore #4
      //   277: aload #7
      //   279: astore #6
      //   281: aload #8
      //   283: astore #5
      //   285: aload_1
      //   286: invokevirtual connect : ()V
      //   289: aload #9
      //   291: astore #4
      //   293: aload #7
      //   295: astore #6
      //   297: aload #8
      //   299: astore #5
      //   301: aload_1
      //   302: invokevirtual getInputStream : ()Ljava/io/InputStream;
      //   305: astore_3
      //   306: goto -> 697
      //   309: aload #10
      //   311: astore_3
      //   312: aload #9
      //   314: astore #4
      //   316: aload #7
      //   318: astore #6
      //   320: aload #8
      //   322: astore #5
      //   324: getstatic com/baidu/trace/b/a$c.a : Lcom/baidu/trace/b/a$c;
      //   327: aload_0
      //   328: getfield d : Lcom/baidu/trace/b/a$c;
      //   331: if_acmpne -> 697
      //   334: aload #9
      //   336: astore #4
      //   338: aload #7
      //   340: astore #6
      //   342: aload #8
      //   344: astore #5
      //   346: aload_1
      //   347: ldc 'Content-Type'
      //   349: ldc 'application/x-www-form-urlencoded;charset=UTF-8'
      //   351: invokevirtual setRequestProperty : (Ljava/lang/String;Ljava/lang/String;)V
      //   354: aload #10
      //   356: astore_3
      //   357: aload #9
      //   359: astore #4
      //   361: aload #7
      //   363: astore #6
      //   365: aload #8
      //   367: astore #5
      //   369: sipush #200
      //   372: aload_1
      //   373: invokevirtual getResponseCode : ()I
      //   376: if_icmpne -> 697
      //   379: goto -> 289
      //   382: aload #10
      //   384: astore_3
      //   385: aload #9
      //   387: astore #4
      //   389: aload #7
      //   391: astore #6
      //   393: aload #8
      //   395: astore #5
      //   397: aload_1
      //   398: instanceof java/net/HttpURLConnection
      //   401: ifeq -> 697
      //   404: aload #9
      //   406: astore #4
      //   408: aload #7
      //   410: astore #6
      //   412: aload #8
      //   414: astore #5
      //   416: getstatic com/baidu/trace/b/a$c.a : Lcom/baidu/trace/b/a$c;
      //   419: aload_0
      //   420: getfield d : Lcom/baidu/trace/b/a$c;
      //   423: if_acmpne -> 454
      //   426: aload #10
      //   428: astore_3
      //   429: aload #9
      //   431: astore #4
      //   433: aload #7
      //   435: astore #6
      //   437: aload #8
      //   439: astore #5
      //   441: sipush #200
      //   444: aload_1
      //   445: invokevirtual getResponseCode : ()I
      //   448: if_icmpne -> 697
      //   451: goto -> 289
      //   454: aload #10
      //   456: astore_3
      //   457: aload #9
      //   459: astore #4
      //   461: aload #7
      //   463: astore #6
      //   465: aload #8
      //   467: astore #5
      //   469: getstatic com/baidu/trace/b/a$c.b : Lcom/baidu/trace/b/a$c;
      //   472: aload_0
      //   473: getfield d : Lcom/baidu/trace/b/a$c;
      //   476: if_acmpne -> 697
      //   479: aload #9
      //   481: astore #4
      //   483: aload #7
      //   485: astore #6
      //   487: aload #8
      //   489: astore #5
      //   491: aload_1
      //   492: iconst_1
      //   493: invokevirtual setDoOutput : (Z)V
      //   496: aload #9
      //   498: astore #4
      //   500: aload #7
      //   502: astore #6
      //   504: aload #8
      //   506: astore #5
      //   508: aload_1
      //   509: iconst_1
      //   510: invokevirtual setDoInput : (Z)V
      //   513: aload #9
      //   515: astore #4
      //   517: aload #7
      //   519: astore #6
      //   521: aload #8
      //   523: astore #5
      //   525: aload_1
      //   526: ldc 'Content-Type'
      //   528: ldc 'application/x-www-form-urlencoded;charset=UTF-8'
      //   530: invokevirtual setRequestProperty : (Ljava/lang/String;Ljava/lang/String;)V
      //   533: aload #9
      //   535: astore #4
      //   537: aload #7
      //   539: astore #6
      //   541: aload #8
      //   543: astore #5
      //   545: aload_1
      //   546: invokevirtual getOutputStream : ()Ljava/io/OutputStream;
      //   549: astore_3
      //   550: aload #9
      //   552: astore #4
      //   554: aload #7
      //   556: astore #6
      //   558: aload #8
      //   560: astore #5
      //   562: new java/io/BufferedWriter
      //   565: astore #10
      //   567: aload #9
      //   569: astore #4
      //   571: aload #7
      //   573: astore #6
      //   575: aload #8
      //   577: astore #5
      //   579: new java/io/OutputStreamWriter
      //   582: astore #11
      //   584: aload #9
      //   586: astore #4
      //   588: aload #7
      //   590: astore #6
      //   592: aload #8
      //   594: astore #5
      //   596: aload #11
      //   598: aload_3
      //   599: ldc 'UTF-8'
      //   601: invokespecial <init> : (Ljava/io/OutputStream;Ljava/lang/String;)V
      //   604: aload #9
      //   606: astore #4
      //   608: aload #7
      //   610: astore #6
      //   612: aload #8
      //   614: astore #5
      //   616: aload #10
      //   618: aload #11
      //   620: invokespecial <init> : (Ljava/io/Writer;)V
      //   623: aload #9
      //   625: astore #4
      //   627: aload #7
      //   629: astore #6
      //   631: aload #8
      //   633: astore #5
      //   635: aload #10
      //   637: aload_0
      //   638: getfield e : Ljava/lang/String;
      //   641: invokevirtual write : (Ljava/lang/String;)V
      //   644: aload #9
      //   646: astore #4
      //   648: aload #7
      //   650: astore #6
      //   652: aload #8
      //   654: astore #5
      //   656: aload #10
      //   658: invokevirtual flush : ()V
      //   661: aload #9
      //   663: astore #4
      //   665: aload #7
      //   667: astore #6
      //   669: aload #8
      //   671: astore #5
      //   673: aload #10
      //   675: invokevirtual close : ()V
      //   678: aload #9
      //   680: astore #4
      //   682: aload #7
      //   684: astore #6
      //   686: aload #8
      //   688: astore #5
      //   690: aload_1
      //   691: invokevirtual connect : ()V
      //   694: goto -> 289
      //   697: aload_3
      //   698: astore #4
      //   700: aload_3
      //   701: astore #6
      //   703: aload_3
      //   704: astore #5
      //   706: aload_3
      //   707: invokestatic -$$Nest$sma : (Ljava/io/InputStream;)Ljava/lang/String;
      //   710: astore #7
      //   712: aload_3
      //   713: ifnull -> 726
      //   716: aload_3
      //   717: invokevirtual close : ()V
      //   720: goto -> 726
      //   723: astore_1
      //   724: aload_1
      //   725: athrow
      //   726: aload_1
      //   727: ifnull -> 734
      //   730: aload_1
      //   731: invokevirtual disconnect : ()V
      //   734: aload #7
      //   736: areturn
      //   737: astore_3
      //   738: goto -> 808
      //   741: astore_3
      //   742: aload #6
      //   744: ifnull -> 758
      //   747: aload #6
      //   749: invokevirtual close : ()V
      //   752: goto -> 758
      //   755: astore_1
      //   756: aload_1
      //   757: athrow
      //   758: aload_1
      //   759: ifnull -> 766
      //   762: aload_1
      //   763: invokevirtual disconnect : ()V
      //   766: ldc ''
      //   768: areturn
      //   769: astore_3
      //   770: aload #5
      //   772: astore #4
      //   774: ldc 'BaiduTraceSDK'
      //   776: ldc 'current network is unavailable or unstable'
      //   778: invokestatic a : (Ljava/lang/String;Ljava/lang/String;)V
      //   781: aload #5
      //   783: ifnull -> 797
      //   786: aload #5
      //   788: invokevirtual close : ()V
      //   791: goto -> 797
      //   794: astore_1
      //   795: aload_1
      //   796: athrow
      //   797: aload_1
      //   798: ifnull -> 805
      //   801: aload_1
      //   802: invokevirtual disconnect : ()V
      //   805: ldc ''
      //   807: areturn
      //   808: aload #4
      //   810: ifnull -> 824
      //   813: aload #4
      //   815: invokevirtual close : ()V
      //   818: goto -> 824
      //   821: astore_1
      //   822: aload_1
      //   823: athrow
      //   824: aload_1
      //   825: ifnull -> 832
      //   828: aload_1
      //   829: invokevirtual disconnect : ()V
      //   832: aload_3
      //   833: athrow
      //   834: astore_3
      //   835: goto -> 726
      //   838: astore_3
      //   839: goto -> 758
      //   842: astore_3
      //   843: goto -> 797
      //   846: astore #4
      //   848: goto -> 824
      // Exception table:
      //   from	to	target	type
      //   24	29	769	javax/net/ssl/SSLHandshakeException
      //   24	29	741	java/lang/Exception
      //   24	29	737	finally
      //   45	55	769	javax/net/ssl/SSLHandshakeException
      //   45	55	741	java/lang/Exception
      //   45	55	737	finally
      //   67	77	769	javax/net/ssl/SSLHandshakeException
      //   67	77	741	java/lang/Exception
      //   67	77	737	finally
      //   89	97	769	javax/net/ssl/SSLHandshakeException
      //   89	97	741	java/lang/Exception
      //   89	97	737	finally
      //   109	114	769	javax/net/ssl/SSLHandshakeException
      //   109	114	741	java/lang/Exception
      //   109	114	737	finally
      //   126	131	769	javax/net/ssl/SSLHandshakeException
      //   126	131	741	java/lang/Exception
      //   126	131	737	finally
      //   143	149	769	javax/net/ssl/SSLHandshakeException
      //   143	149	741	java/lang/Exception
      //   143	149	737	finally
      //   161	165	769	javax/net/ssl/SSLHandshakeException
      //   161	165	741	java/lang/Exception
      //   161	165	737	finally
      //   177	182	769	javax/net/ssl/SSLHandshakeException
      //   177	182	741	java/lang/Exception
      //   177	182	737	finally
      //   194	203	769	javax/net/ssl/SSLHandshakeException
      //   194	203	741	java/lang/Exception
      //   194	203	737	finally
      //   215	221	769	javax/net/ssl/SSLHandshakeException
      //   215	221	741	java/lang/Exception
      //   215	221	737	finally
      //   233	241	769	javax/net/ssl/SSLHandshakeException
      //   233	241	741	java/lang/Exception
      //   233	241	737	finally
      //   253	257	769	javax/net/ssl/SSLHandshakeException
      //   253	257	741	java/lang/Exception
      //   253	257	737	finally
      //   269	273	769	javax/net/ssl/SSLHandshakeException
      //   269	273	741	java/lang/Exception
      //   269	273	737	finally
      //   285	289	769	javax/net/ssl/SSLHandshakeException
      //   285	289	741	java/lang/Exception
      //   285	289	737	finally
      //   301	306	769	javax/net/ssl/SSLHandshakeException
      //   301	306	741	java/lang/Exception
      //   301	306	737	finally
      //   324	334	769	javax/net/ssl/SSLHandshakeException
      //   324	334	741	java/lang/Exception
      //   324	334	737	finally
      //   346	354	769	javax/net/ssl/SSLHandshakeException
      //   346	354	741	java/lang/Exception
      //   346	354	737	finally
      //   369	379	769	javax/net/ssl/SSLHandshakeException
      //   369	379	741	java/lang/Exception
      //   369	379	737	finally
      //   397	404	769	javax/net/ssl/SSLHandshakeException
      //   397	404	741	java/lang/Exception
      //   397	404	737	finally
      //   416	426	769	javax/net/ssl/SSLHandshakeException
      //   416	426	741	java/lang/Exception
      //   416	426	737	finally
      //   441	451	769	javax/net/ssl/SSLHandshakeException
      //   441	451	741	java/lang/Exception
      //   441	451	737	finally
      //   469	479	769	javax/net/ssl/SSLHandshakeException
      //   469	479	741	java/lang/Exception
      //   469	479	737	finally
      //   491	496	769	javax/net/ssl/SSLHandshakeException
      //   491	496	741	java/lang/Exception
      //   491	496	737	finally
      //   508	513	769	javax/net/ssl/SSLHandshakeException
      //   508	513	741	java/lang/Exception
      //   508	513	737	finally
      //   525	533	769	javax/net/ssl/SSLHandshakeException
      //   525	533	741	java/lang/Exception
      //   525	533	737	finally
      //   545	550	769	javax/net/ssl/SSLHandshakeException
      //   545	550	741	java/lang/Exception
      //   545	550	737	finally
      //   562	567	769	javax/net/ssl/SSLHandshakeException
      //   562	567	741	java/lang/Exception
      //   562	567	737	finally
      //   579	584	769	javax/net/ssl/SSLHandshakeException
      //   579	584	741	java/lang/Exception
      //   579	584	737	finally
      //   596	604	769	javax/net/ssl/SSLHandshakeException
      //   596	604	741	java/lang/Exception
      //   596	604	737	finally
      //   616	623	769	javax/net/ssl/SSLHandshakeException
      //   616	623	741	java/lang/Exception
      //   616	623	737	finally
      //   635	644	769	javax/net/ssl/SSLHandshakeException
      //   635	644	741	java/lang/Exception
      //   635	644	737	finally
      //   656	661	769	javax/net/ssl/SSLHandshakeException
      //   656	661	741	java/lang/Exception
      //   656	661	737	finally
      //   673	678	769	javax/net/ssl/SSLHandshakeException
      //   673	678	741	java/lang/Exception
      //   673	678	737	finally
      //   690	694	769	javax/net/ssl/SSLHandshakeException
      //   690	694	741	java/lang/Exception
      //   690	694	737	finally
      //   706	712	769	javax/net/ssl/SSLHandshakeException
      //   706	712	741	java/lang/Exception
      //   706	712	737	finally
      //   716	720	834	java/io/IOException
      //   716	720	723	finally
      //   747	752	838	java/io/IOException
      //   747	752	755	finally
      //   774	781	737	finally
      //   786	791	842	java/io/IOException
      //   786	791	794	finally
      //   813	818	846	java/io/IOException
      //   813	818	821	finally
    }
    
    public final void run() {
      // Byte code:
      //   0: aload_0
      //   1: getfield f : Lcom/baidu/trace/model/BaseRequest;
      //   4: invokevirtual isCanceled : ()Z
      //   7: ifeq -> 16
      //   10: ldc 'request has been canceled!'
      //   12: invokestatic a : (Ljava/lang/String;)V
      //   15: return
      //   16: invokestatic -$$Nest$sfgetd : ()Lcom/baidu/trace/b/a$a;
      //   19: ifnonnull -> 23
      //   22: return
      //   23: invokestatic -$$Nest$sfgetf : ()Ljava/lang/ref/WeakReference;
      //   26: ifnull -> 69
      //   29: invokestatic -$$Nest$sfgetf : ()Ljava/lang/ref/WeakReference;
      //   32: invokevirtual get : ()Ljava/lang/Object;
      //   35: ifnull -> 69
      //   38: invokestatic -$$Nest$sfgetf : ()Ljava/lang/ref/WeakReference;
      //   41: invokevirtual get : ()Ljava/lang/Object;
      //   44: checkcast android/content/Context
      //   47: invokestatic a : (Landroid/content/Context;)Z
      //   50: ifne -> 69
      //   53: invokestatic -$$Nest$sfgetd : ()Lcom/baidu/trace/b/a$a;
      //   56: new com/baidu/trace/b/b
      //   59: dup
      //   60: aload_0
      //   61: invokespecial <init> : (Lcom/baidu/trace/b/a$d;)V
      //   64: invokevirtual post : (Ljava/lang/Runnable;)Z
      //   67: pop
      //   68: return
      //   69: new java/lang/StringBuffer
      //   72: dup
      //   73: invokespecial <init> : ()V
      //   76: astore_3
      //   77: getstatic com/baidu/trace/model/ProtocolType.HTTPS : Lcom/baidu/trace/model/ProtocolType;
      //   80: getstatic com/baidu/trace/b/a.b : Lcom/baidu/trace/model/ProtocolType;
      //   83: if_acmpeq -> 154
      //   86: iconst_3
      //   87: aload_0
      //   88: getfield a : I
      //   91: if_icmpne -> 97
      //   94: goto -> 154
      //   97: getstatic com/baidu/trace/model/ProtocolType.HTTP : Lcom/baidu/trace/model/ProtocolType;
      //   100: getstatic com/baidu/trace/b/a.b : Lcom/baidu/trace/model/ProtocolType;
      //   103: if_acmpne -> 203
      //   106: getstatic com/baidu/trace/model/ProtocolType.HTTP : Lcom/baidu/trace/model/ProtocolType;
      //   109: astore_2
      //   110: aload_0
      //   111: getfield c : Ljava/lang/String;
      //   114: astore #5
      //   116: new java/lang/StringBuilder
      //   119: astore #4
      //   121: aload #4
      //   123: ldc_w 'http://api.map.baidu.com/sdkproxy/v2/lbs_tracesdk/trace/v3/'
      //   126: invokespecial <init> : (Ljava/lang/String;)V
      //   129: aload_0
      //   130: aload_2
      //   131: aload #4
      //   133: aload #5
      //   135: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   138: invokevirtual toString : ()Ljava/lang/String;
      //   141: invokespecial a : (Lcom/baidu/trace/model/ProtocolType;Ljava/lang/String;)Ljava/lang/String;
      //   144: astore_2
      //   145: aload_3
      //   146: aload_2
      //   147: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuffer;
      //   150: pop
      //   151: goto -> 203
      //   154: getstatic com/baidu/trace/model/ProtocolType.HTTPS : Lcom/baidu/trace/model/ProtocolType;
      //   157: astore_2
      //   158: aload_0
      //   159: getfield c : Ljava/lang/String;
      //   162: astore #4
      //   164: new java/lang/StringBuilder
      //   167: astore #5
      //   169: aload #5
      //   171: ldc_w 'https://api.map.baidu.com/sdkproxy/v2/lbs_tracesdk/trace/v3/'
      //   174: invokespecial <init> : (Ljava/lang/String;)V
      //   177: aload_0
      //   178: aload_2
      //   179: aload #5
      //   181: aload #4
      //   183: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
      //   186: invokevirtual toString : ()Ljava/lang/String;
      //   189: invokespecial a : (Lcom/baidu/trace/model/ProtocolType;Ljava/lang/String;)Ljava/lang/String;
      //   192: astore_2
      //   193: goto -> 145
      //   196: astore_2
      //   197: ldc_w 'http request failed'
      //   200: invokestatic a : (Ljava/lang/String;)V
      //   203: aload_0
      //   204: getfield f : Lcom/baidu/trace/model/BaseRequest;
      //   207: invokevirtual isCanceled : ()Z
      //   210: ifeq -> 219
      //   213: ldc 'request has been canceled!'
      //   215: invokestatic a : (Ljava/lang/String;)V
      //   218: return
      //   219: aload_3
      //   220: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
      //   223: ifne -> 287
      //   226: iconst_3
      //   227: aload_0
      //   228: getfield a : I
      //   231: if_icmpne -> 287
      //   234: iconst_3
      //   235: aload_0
      //   236: getfield b : I
      //   239: if_icmpeq -> 287
      //   242: aload_0
      //   243: getfield f : Lcom/baidu/trace/model/BaseRequest;
      //   246: astore_2
      //   247: aload_3
      //   248: invokevirtual toString : ()Ljava/lang/String;
      //   251: astore #5
      //   253: aload_0
      //   254: getfield b : I
      //   257: istore_1
      //   258: aload_0
      //   259: getfield g : Ljava/lang/Object;
      //   262: checkcast com/baidu/trace/api/bos/OnBosListener
      //   265: astore_3
      //   266: invokestatic -$$Nest$sfgetd : ()Lcom/baidu/trace/b/a$a;
      //   269: astore #4
      //   271: aload_2
      //   272: iload_1
      //   273: iconst_1
      //   274: iconst_0
      //   275: aload #5
      //   277: invokestatic -$$Nest$smb : (Ljava/lang/String;)Ljava/lang/String;
      //   280: aload_3
      //   281: aload #4
      //   283: invokestatic a : (Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/bos/OnBosListener;Landroid/os/Handler;)V
      //   286: return
      //   287: invokestatic -$$Nest$sfgetd : ()Lcom/baidu/trace/b/a$a;
      //   290: new com/baidu/trace/b/c
      //   293: dup
      //   294: aload_0
      //   295: aload_3
      //   296: invokespecial <init> : (Lcom/baidu/trace/b/a$d;Ljava/lang/StringBuffer;)V
      //   299: invokevirtual post : (Ljava/lang/Runnable;)Z
      //   302: pop
      //   303: return
      // Exception table:
      //   from	to	target	type
      //   77	94	196	java/lang/Exception
      //   97	145	196	java/lang/Exception
      //   145	151	196	java/lang/Exception
      //   154	193	196	java/lang/Exception
    }
    
    public final String toString() {
      int i = this.f.getTag();
      int j = this.a;
      int k = this.b;
      String str2 = this.c;
      a.c c1 = this.d;
      String str1 = this.e;
      return "TaskRunnable [tag=" + i + ", serviceTag=" + j + ", operateType=" + k + ", action=" + str2 + ", requestType=" + c1 + ", parameters=" + str1 + "]";
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\a.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */