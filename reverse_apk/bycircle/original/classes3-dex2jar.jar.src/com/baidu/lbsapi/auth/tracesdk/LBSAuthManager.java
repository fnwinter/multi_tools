package com.baidu.lbsapi.auth.tracesdk;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.provider.Settings;
import android.text.TextUtils;
import com.baidu.android.bbalbs.common.util.DeviceId;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.Map;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

public class LBSAuthManager {
  public static final int CODE_AUTHENTICATE_SUCC = 0;
  
  public static final int CODE_AUTHENTICATING = 602;
  
  public static final int CODE_INNER_ERROR = -1;
  
  public static final int CODE_KEY_NOT_EXIST = 101;
  
  public static final int CODE_NETWORK_FAILED = -11;
  
  public static final int CODE_NETWORK_INVALID = -10;
  
  public static final int CODE_UNAUTHENTICATE = 601;
  
  public static final String VERSION = "1.0.25";
  
  private static Context a;
  
  private static n d;
  
  private static int e;
  
  private static Hashtable f = new Hashtable<>();
  
  private static LBSAuthManager g;
  
  private static String i = "";
  
  private static String j = "";
  
  private static String k = "";
  
  private static String[] l = null;
  
  private static boolean m = false;
  
  private static String n = null;
  
  private static String o = "";
  
  private d b = null;
  
  private f c = null;
  
  private boolean h = false;
  
  private final Handler p = new j(this, Looper.getMainLooper());
  
  private LBSAuthManager(Context paramContext) {
    a = paramContext;
    n n1 = d;
    if (n1 != null && !n1.isAlive())
      d = null; 
    a.b("BaiduApiAuth SDK Version:1.0.25");
    e();
  }
  
  private int a(String paramString) {
    // Byte code:
    //   0: iconst_m1
    //   1: istore_3
    //   2: iload_3
    //   3: istore_2
    //   4: new org/json/JSONObject
    //   7: astore #11
    //   9: iload_3
    //   10: istore_2
    //   11: aload #11
    //   13: aload_1
    //   14: invokespecial <init> : (Ljava/lang/String;)V
    //   17: iload_3
    //   18: istore_2
    //   19: aload #11
    //   21: ldc 'status'
    //   23: invokevirtual has : (Ljava/lang/String;)Z
    //   26: ifne -> 40
    //   29: iload_3
    //   30: istore_2
    //   31: aload #11
    //   33: ldc 'status'
    //   35: iconst_m1
    //   36: invokevirtual put : (Ljava/lang/String;I)Lorg/json/JSONObject;
    //   39: pop
    //   40: iload_3
    //   41: istore_2
    //   42: aload #11
    //   44: ldc 'status'
    //   46: invokevirtual getInt : (Ljava/lang/String;)I
    //   49: istore #4
    //   51: iload #4
    //   53: istore_2
    //   54: aload #11
    //   56: ldc 'current'
    //   58: invokevirtual has : (Ljava/lang/String;)Z
    //   61: istore #10
    //   63: sipush #601
    //   66: istore #5
    //   68: iload #4
    //   70: istore_3
    //   71: iload #10
    //   73: ifeq -> 190
    //   76: iload #4
    //   78: istore_3
    //   79: iload #4
    //   81: ifne -> 190
    //   84: iload #4
    //   86: istore_2
    //   87: aload #11
    //   89: ldc 'current'
    //   91: invokevirtual getLong : (Ljava/lang/String;)J
    //   94: lstore #8
    //   96: iload #4
    //   98: istore_2
    //   99: invokestatic currentTimeMillis : ()J
    //   102: lstore #6
    //   104: lload #6
    //   106: lload #8
    //   108: lsub
    //   109: l2d
    //   110: ldc2_w 3600000.0
    //   113: ddiv
    //   114: ldc2_w 24.0
    //   117: dcmpl
    //   118: iflt -> 128
    //   121: sipush #601
    //   124: istore_3
    //   125: goto -> 190
    //   128: iload #4
    //   130: istore_3
    //   131: iload #4
    //   133: istore_2
    //   134: aload_0
    //   135: getfield h : Z
    //   138: ifeq -> 190
    //   141: iload #4
    //   143: istore_2
    //   144: new java/text/SimpleDateFormat
    //   147: astore_1
    //   148: iload #4
    //   150: istore_2
    //   151: aload_1
    //   152: ldc 'yyyy-MM-dd'
    //   154: invokespecial <init> : (Ljava/lang/String;)V
    //   157: iload #4
    //   159: istore_3
    //   160: iload #4
    //   162: istore_2
    //   163: aload_1
    //   164: lload #6
    //   166: invokestatic valueOf : (J)Ljava/lang/Long;
    //   169: invokevirtual format : (Ljava/lang/Object;)Ljava/lang/String;
    //   172: aload_1
    //   173: lload #8
    //   175: invokestatic valueOf : (J)Ljava/lang/Long;
    //   178: invokevirtual format : (Ljava/lang/Object;)Ljava/lang/String;
    //   181: invokevirtual equals : (Ljava/lang/Object;)Z
    //   184: ifne -> 190
    //   187: goto -> 121
    //   190: iload_3
    //   191: istore_2
    //   192: iload_3
    //   193: istore #4
    //   195: aload #11
    //   197: ldc 'current'
    //   199: invokevirtual has : (Ljava/lang/String;)Z
    //   202: ifeq -> 267
    //   205: iload_3
    //   206: istore #4
    //   208: iload_3
    //   209: sipush #602
    //   212: if_icmpne -> 267
    //   215: iload_3
    //   216: istore_2
    //   217: aload #11
    //   219: ldc 'current'
    //   221: invokevirtual getLong : (Ljava/lang/String;)J
    //   224: lstore #6
    //   226: iload_3
    //   227: istore_2
    //   228: invokestatic currentTimeMillis : ()J
    //   231: lload #6
    //   233: lsub
    //   234: ldc2_w 1000
    //   237: ldiv
    //   238: lstore #6
    //   240: iload_3
    //   241: istore #4
    //   243: lload #6
    //   245: l2d
    //   246: ldc2_w 180.0
    //   249: dcmpl
    //   250: ifle -> 267
    //   253: iload #5
    //   255: istore_2
    //   256: goto -> 270
    //   259: astore_1
    //   260: aload_1
    //   261: invokevirtual printStackTrace : ()V
    //   264: iload_2
    //   265: istore #4
    //   267: iload #4
    //   269: istore_2
    //   270: iload_2
    //   271: ireturn
    // Exception table:
    //   from	to	target	type
    //   4	9	259	org/json/JSONException
    //   11	17	259	org/json/JSONException
    //   19	29	259	org/json/JSONException
    //   31	40	259	org/json/JSONException
    //   42	51	259	org/json/JSONException
    //   54	63	259	org/json/JSONException
    //   87	96	259	org/json/JSONException
    //   99	104	259	org/json/JSONException
    //   134	141	259	org/json/JSONException
    //   144	148	259	org/json/JSONException
    //   151	157	259	org/json/JSONException
    //   163	187	259	org/json/JSONException
    //   195	205	259	org/json/JSONException
    //   217	226	259	org/json/JSONException
    //   228	240	259	org/json/JSONException
  }
  
  private String a(int paramInt) throws IOException {
    FileInputStream fileInputStream;
    try {
      StringBuilder stringBuilder = new StringBuilder();
      this("/proc/");
      String str = stringBuilder.append(paramInt).append("/cmdline").toString();
      fileInputStream = new FileInputStream();
      this(str);
    } finally {
      null = null;
    } 
    try {
      null.printStackTrace();
      return null;
    } finally {
      if (fileInputStream != null)
        try {
          fileInputStream.close();
        } catch (IOException iOException) {
          iOException.printStackTrace();
        }  
    } 
  }
  
  private String a(Context paramContext) {
    if (Build.VERSION.SDK_INT >= 28)
      return Application.getProcessName(); 
    int i = Process.myPid();
    try {
      String str = a(i);
    } catch (IOException iOException) {
      iOException = null;
    } 
    return (String)((iOException != null) ? iOException : ((paramContext == null) ? "" : paramContext.getPackageName()));
  }
  
  private String a(Context paramContext, String paramString) {
    // Byte code:
    //   0: ldc ''
    //   2: astore_3
    //   3: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.i : Ljava/lang/String;
    //   6: invokestatic isEmpty : (Ljava/lang/CharSequence;)Z
    //   9: ifne -> 16
    //   12: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.i : Ljava/lang/String;
    //   15: areturn
    //   16: aload_1
    //   17: invokevirtual getPackageName : ()Ljava/lang/String;
    //   20: astore #4
    //   22: aload_1
    //   23: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   26: aload #4
    //   28: sipush #128
    //   31: invokevirtual getApplicationInfo : (Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    //   34: astore_1
    //   35: aload_1
    //   36: getfield metaData : Landroid/os/Bundle;
    //   39: ifnonnull -> 83
    //   42: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.f : Ljava/util/Hashtable;
    //   45: aload_2
    //   46: invokevirtual get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   49: checkcast com/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener
    //   52: astore #4
    //   54: aload_3
    //   55: astore_1
    //   56: aload #4
    //   58: ifnull -> 179
    //   61: aload #4
    //   63: bipush #101
    //   65: bipush #101
    //   67: ldc_w 'AndroidManifest.xml的application中没有meta-data标签'
    //   70: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   73: invokeinterface onAuthResult : (ILjava/lang/String;)V
    //   78: aload_3
    //   79: astore_1
    //   80: goto -> 179
    //   83: aload_1
    //   84: getfield metaData : Landroid/os/Bundle;
    //   87: ldc_w 'com.baidu.lbsapi.API_KEY'
    //   90: invokevirtual getString : (Ljava/lang/String;)Ljava/lang/String;
    //   93: astore_1
    //   94: aload_1
    //   95: ifnull -> 107
    //   98: aload_1
    //   99: ldc ''
    //   101: invokevirtual equals : (Ljava/lang/Object;)Z
    //   104: ifeq -> 138
    //   107: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.f : Ljava/util/Hashtable;
    //   110: aload_2
    //   111: invokevirtual get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   114: checkcast com/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener
    //   117: astore_3
    //   118: aload_3
    //   119: ifnull -> 138
    //   122: aload_3
    //   123: bipush #101
    //   125: bipush #101
    //   127: ldc_w '无法在AndroidManifest.xml中获取com.baidu.android.lbs.API_KEY的值'
    //   130: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   133: invokeinterface onAuthResult : (ILjava/lang/String;)V
    //   138: goto -> 179
    //   141: astore_3
    //   142: aload_1
    //   143: astore_3
    //   144: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.f : Ljava/util/Hashtable;
    //   147: aload_2
    //   148: invokevirtual get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   151: checkcast com/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener
    //   154: astore_2
    //   155: aload_3
    //   156: astore_1
    //   157: aload_2
    //   158: ifnull -> 179
    //   161: aload_2
    //   162: bipush #101
    //   164: bipush #101
    //   166: ldc_w '无法在AndroidManifest.xml中获取com.baidu.android.lbs.API_KEY的值'
    //   169: invokestatic a : (ILjava/lang/String;)Ljava/lang/String;
    //   172: invokeinterface onAuthResult : (ILjava/lang/String;)V
    //   177: aload_3
    //   178: astore_1
    //   179: aload_1
    //   180: areturn
    //   181: astore_1
    //   182: goto -> 144
    // Exception table:
    //   from	to	target	type
    //   22	54	181	android/content/pm/PackageManager$NameNotFoundException
    //   61	78	181	android/content/pm/PackageManager$NameNotFoundException
    //   83	94	181	android/content/pm/PackageManager$NameNotFoundException
    //   98	107	141	android/content/pm/PackageManager$NameNotFoundException
    //   107	118	141	android/content/pm/PackageManager$NameNotFoundException
    //   122	138	141	android/content/pm/PackageManager$NameNotFoundException
  }
  
  private void a(String paramString1, String paramString2) {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_1
    //   3: astore #5
    //   5: aload_1
    //   6: ifnonnull -> 15
    //   9: aload_0
    //   10: invokespecial g : ()Ljava/lang/String;
    //   13: astore #5
    //   15: aload_0
    //   16: getfield p : Landroid/os/Handler;
    //   19: invokevirtual obtainMessage : ()Landroid/os/Message;
    //   22: astore_1
    //   23: iconst_m1
    //   24: istore #4
    //   26: iload #4
    //   28: istore_3
    //   29: new org/json/JSONObject
    //   32: astore #6
    //   34: iload #4
    //   36: istore_3
    //   37: aload #6
    //   39: aload #5
    //   41: invokespecial <init> : (Ljava/lang/String;)V
    //   44: iload #4
    //   46: istore_3
    //   47: aload #6
    //   49: ldc 'status'
    //   51: invokevirtual has : (Ljava/lang/String;)Z
    //   54: ifne -> 69
    //   57: iload #4
    //   59: istore_3
    //   60: aload #6
    //   62: ldc 'status'
    //   64: iconst_m1
    //   65: invokevirtual put : (Ljava/lang/String;I)Lorg/json/JSONObject;
    //   68: pop
    //   69: iload #4
    //   71: istore_3
    //   72: aload #6
    //   74: ldc 'current'
    //   76: invokevirtual has : (Ljava/lang/String;)Z
    //   79: ifne -> 96
    //   82: iload #4
    //   84: istore_3
    //   85: aload #6
    //   87: ldc 'current'
    //   89: invokestatic currentTimeMillis : ()J
    //   92: invokevirtual put : (Ljava/lang/String;J)Lorg/json/JSONObject;
    //   95: pop
    //   96: iload #4
    //   98: istore_3
    //   99: aload_0
    //   100: aload #6
    //   102: invokevirtual toString : ()Ljava/lang/String;
    //   105: invokespecial c : (Ljava/lang/String;)V
    //   108: iload #4
    //   110: istore_3
    //   111: aload #6
    //   113: ldc 'current'
    //   115: invokevirtual has : (Ljava/lang/String;)Z
    //   118: ifeq -> 132
    //   121: iload #4
    //   123: istore_3
    //   124: aload #6
    //   126: ldc 'current'
    //   128: invokevirtual remove : (Ljava/lang/String;)Ljava/lang/Object;
    //   131: pop
    //   132: iload #4
    //   134: istore_3
    //   135: aload #6
    //   137: ldc 'status'
    //   139: invokevirtual getInt : (Ljava/lang/String;)I
    //   142: istore #4
    //   144: iload #4
    //   146: istore_3
    //   147: aload_1
    //   148: iload #4
    //   150: putfield what : I
    //   153: iload #4
    //   155: istore_3
    //   156: aload_1
    //   157: aload #6
    //   159: invokevirtual toString : ()Ljava/lang/String;
    //   162: putfield obj : Ljava/lang/Object;
    //   165: iload #4
    //   167: istore_3
    //   168: new android/os/Bundle
    //   171: astore #5
    //   173: iload #4
    //   175: istore_3
    //   176: aload #5
    //   178: invokespecial <init> : ()V
    //   181: iload #4
    //   183: istore_3
    //   184: aload #5
    //   186: ldc_w 'listenerKey'
    //   189: aload_2
    //   190: invokevirtual putString : (Ljava/lang/String;Ljava/lang/String;)V
    //   193: iload #4
    //   195: istore_3
    //   196: aload_1
    //   197: aload #5
    //   199: invokevirtual setData : (Landroid/os/Bundle;)V
    //   202: iload #4
    //   204: istore_3
    //   205: aload_0
    //   206: getfield p : Landroid/os/Handler;
    //   209: aload_1
    //   210: invokevirtual sendMessage : (Landroid/os/Message;)Z
    //   213: pop
    //   214: goto -> 279
    //   217: astore #5
    //   219: aload #5
    //   221: invokevirtual printStackTrace : ()V
    //   224: aload_1
    //   225: iload_3
    //   226: putfield what : I
    //   229: new org/json/JSONObject
    //   232: astore #5
    //   234: aload #5
    //   236: invokespecial <init> : ()V
    //   239: aload_1
    //   240: aload #5
    //   242: putfield obj : Ljava/lang/Object;
    //   245: new android/os/Bundle
    //   248: astore #5
    //   250: aload #5
    //   252: invokespecial <init> : ()V
    //   255: aload #5
    //   257: ldc_w 'listenerKey'
    //   260: aload_2
    //   261: invokevirtual putString : (Ljava/lang/String;Ljava/lang/String;)V
    //   264: aload_1
    //   265: aload #5
    //   267: invokevirtual setData : (Landroid/os/Bundle;)V
    //   270: aload_0
    //   271: getfield p : Landroid/os/Handler;
    //   274: aload_1
    //   275: invokevirtual sendMessage : (Landroid/os/Message;)Z
    //   278: pop
    //   279: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   282: astore_1
    //   283: aload_1
    //   284: ifnull -> 291
    //   287: aload_1
    //   288: invokevirtual c : ()V
    //   291: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.e : I
    //   294: iconst_1
    //   295: isub
    //   296: putstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.e : I
    //   299: new java/lang/StringBuilder
    //   302: astore_1
    //   303: aload_1
    //   304: ldc_w 'httpRequest called mAuthCounter-- = '
    //   307: invokespecial <init> : (Ljava/lang/String;)V
    //   310: aload_1
    //   311: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.e : I
    //   314: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   317: invokevirtual toString : ()Ljava/lang/String;
    //   320: invokestatic a : (Ljava/lang/String;)V
    //   323: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.e : I
    //   326: ifne -> 345
    //   329: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   332: astore_1
    //   333: aload_1
    //   334: ifnull -> 345
    //   337: aload_1
    //   338: invokevirtual a : ()V
    //   341: aconst_null
    //   342: putstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   345: aload_0
    //   346: monitorexit
    //   347: return
    //   348: astore_1
    //   349: aload_0
    //   350: monitorexit
    //   351: aload_1
    //   352: athrow
    // Exception table:
    //   from	to	target	type
    //   9	15	348	finally
    //   15	23	348	finally
    //   29	34	217	org/json/JSONException
    //   29	34	348	finally
    //   37	44	217	org/json/JSONException
    //   37	44	348	finally
    //   47	57	217	org/json/JSONException
    //   47	57	348	finally
    //   60	69	217	org/json/JSONException
    //   60	69	348	finally
    //   72	82	217	org/json/JSONException
    //   72	82	348	finally
    //   85	96	217	org/json/JSONException
    //   85	96	348	finally
    //   99	108	217	org/json/JSONException
    //   99	108	348	finally
    //   111	121	217	org/json/JSONException
    //   111	121	348	finally
    //   124	132	217	org/json/JSONException
    //   124	132	348	finally
    //   135	144	217	org/json/JSONException
    //   135	144	348	finally
    //   147	153	217	org/json/JSONException
    //   147	153	348	finally
    //   156	165	217	org/json/JSONException
    //   156	165	348	finally
    //   168	173	217	org/json/JSONException
    //   168	173	348	finally
    //   176	181	217	org/json/JSONException
    //   176	181	348	finally
    //   184	193	217	org/json/JSONException
    //   184	193	348	finally
    //   196	202	217	org/json/JSONException
    //   196	202	348	finally
    //   205	214	217	org/json/JSONException
    //   205	214	348	finally
    //   219	279	348	finally
    //   279	283	348	finally
    //   287	291	348	finally
    //   291	333	348	finally
    //   337	345	348	finally
    //   349	351	348	finally
  }
  
  private void a(boolean paramBoolean, String paramString1, Hashtable paramHashtable, String paramString2) {
    String str = a(a, paramString2);
    if (str != null && !str.equals("")) {
      String str1;
      HashMap<Object, Object> hashMap = new HashMap<>();
      hashMap.put("url", "https://api.map.baidu.com/sdkcs/verify");
      a.a("url:https://api.map.baidu.com/sdkcs/verify");
      hashMap.put("output", "json");
      hashMap.put("ak", str);
      a.a("ak:" + str);
      if (!TextUtils.isEmpty(k)) {
        str = k;
      } else {
        str = c.a(a);
      } 
      hashMap.put("mcode", str);
      hashMap.put("from", "lbs_yunsdk");
      if (paramHashtable != null && paramHashtable.size() > 0)
        for (Map.Entry entry : paramHashtable.entrySet()) {
          str = (String)entry.getKey();
          String str2 = (String)entry.getValue();
          if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str2))
            hashMap.put(str, str2); 
        }  
      if (!TextUtils.isEmpty(o)) {
        str1 = getCUID();
      } else {
        str1 = n;
      } 
      a.a("cuid:" + str1);
      if (!TextUtils.isEmpty(str1)) {
        hashMap.put("cuid", str1);
      } else {
        hashMap.put("cuid", "");
      } 
      hashMap.put("pcn", a.getPackageName());
      hashMap.put("version", "1.0.25");
      hashMap.put("macaddr", "");
      try {
        str1 = c.a();
      } catch (Exception exception) {
        str1 = "";
      } 
      if (!TextUtils.isEmpty(str1)) {
        hashMap.put("language", str1);
      } else {
        hashMap.put("language", "");
      } 
      if (paramBoolean) {
        if (paramBoolean) {
          str1 = "1";
        } else {
          str1 = "0";
        } 
        hashMap.put("force", str1);
      } 
      if (paramString1 == null) {
        hashMap.put("from_service", "");
      } else {
        hashMap.put("from_service", paramString1);
      } 
      paramString1 = f();
      if (!TextUtils.isEmpty(paramString1))
        hashMap.put("extend", paramString1); 
      d d1 = new d(a);
      this.b = d1;
      d1.a(hashMap, new l(this, paramString2));
    } 
  }
  
  private void a(boolean paramBoolean, String paramString1, Hashtable paramHashtable, String[] paramArrayOfString, String paramString2) {
    String str = a(a, paramString2);
    if (str != null && !str.equals("")) {
      String str1;
      HashMap<Object, Object> hashMap = new HashMap<>();
      hashMap.put("url", "https://api.map.baidu.com/sdkcs/verify");
      hashMap.put("output", "json");
      hashMap.put("ak", str);
      hashMap.put("from", "lbs_yunsdk");
      if (paramHashtable != null && paramHashtable.size() > 0)
        for (Map.Entry entry : paramHashtable.entrySet()) {
          str1 = (String)entry.getKey();
          String str2 = (String)entry.getValue();
          if (!TextUtils.isEmpty(str1) && !TextUtils.isEmpty(str2))
            hashMap.put(str1, str2); 
        }  
      if (!TextUtils.isEmpty(o)) {
        str1 = getCUID();
      } else {
        str1 = n;
      } 
      a.a("sendAuthRequests : cuid: " + str1);
      if (!TextUtils.isEmpty(str1)) {
        hashMap.put("cuid", str1);
      } else {
        hashMap.put("cuid", "");
      } 
      hashMap.put("pcn", a.getPackageName());
      hashMap.put("version", "1.0.25");
      hashMap.put("macaddr", "");
      try {
        str1 = c.a();
      } catch (Exception exception) {
        str1 = "";
      } 
      if (!TextUtils.isEmpty(str1)) {
        hashMap.put("language", str1);
      } else {
        hashMap.put("language", "");
      } 
      if (paramBoolean) {
        if (paramBoolean) {
          str1 = "1";
        } else {
          str1 = "0";
        } 
        hashMap.put("force", str1);
      } 
      if (paramString1 == null) {
        hashMap.put("from_service", "");
      } else {
        hashMap.put("from_service", paramString1);
      } 
      paramString1 = f();
      if (!TextUtils.isEmpty(paramString1))
        hashMap.put("extend", paramString1); 
      String[] arrayOfString = new String[paramArrayOfString.length];
      for (byte b = 0; paramArrayOfString != null && b < paramArrayOfString.length; b++) {
        str1 = p.a(paramArrayOfString[b]);
        if (str1 != null && str1.length() > 0) {
          arrayOfString[b] = str1;
        } else {
          arrayOfString[b] = paramArrayOfString[b];
        } 
      } 
      f f1 = new f(a);
      this.c = f1;
      f1.a(hashMap, arrayOfString, new m(this, paramString2));
    } 
  }
  
  private boolean b(String paramString) {
    String str1;
    String str2 = a(a, paramString);
    String str3 = g();
    try {
      JSONObject jSONObject = new JSONObject();
      this(str3);
      if (!jSONObject.has("ak"))
        return true; 
      str1 = jSONObject.getString("ak");
    } catch (JSONException jSONException) {
      jSONException.printStackTrace();
      str1 = "";
    } 
    return (str2 != null && str1 != null && !str2.equals(str1));
  }
  
  private void c(String paramString) {
    a.getSharedPreferences("authStatus_" + a(a), 0).edit().putString("status", paramString).commit();
  }
  
  private void e() {
    // Byte code:
    //   0: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   2: monitorenter
    //   3: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   6: ifnonnull -> 62
    //   9: new com/baidu/lbsapi/auth/tracesdk/n
    //   12: astore_1
    //   13: aload_1
    //   14: ldc_w 'auth'
    //   17: invokespecial <init> : (Ljava/lang/String;)V
    //   20: aload_1
    //   21: putstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   24: aload_1
    //   25: invokevirtual start : ()V
    //   28: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   31: getfield a : Landroid/os/Handler;
    //   34: astore_1
    //   35: aload_1
    //   36: ifnonnull -> 62
    //   39: ldc_w 'wait for create auth thread.'
    //   42: invokestatic a : (Ljava/lang/String;)V
    //   45: ldc2_w 3
    //   48: invokestatic sleep : (J)V
    //   51: goto -> 28
    //   54: astore_1
    //   55: aload_1
    //   56: invokevirtual printStackTrace : ()V
    //   59: goto -> 28
    //   62: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   64: monitorexit
    //   65: return
    //   66: astore_1
    //   67: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   69: monitorexit
    //   70: aload_1
    //   71: athrow
    // Exception table:
    //   from	to	target	type
    //   3	28	66	finally
    //   28	35	66	finally
    //   39	51	54	java/lang/InterruptedException
    //   39	51	66	finally
    //   55	59	66	finally
    //   62	65	66	finally
  }
  
  private String f() {
    String str = g();
    try {
      JSONObject jSONObject = new JSONObject();
      this(str);
      return !jSONObject.has("extend") ? "" : jSONObject.getString("extend");
    } catch (JSONException jSONException) {
      return "";
    } 
  }
  
  private String g() {
    return a.getSharedPreferences("authStatus_" + a(a), 0).getString("status", "{\"status\":601}");
  }
  
  public static LBSAuthManager getInstance(Context paramContext) {
    // Byte code:
    //   0: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.g : Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    //   3: ifnonnull -> 40
    //   6: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   8: monitorenter
    //   9: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.g : Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    //   12: ifnonnull -> 28
    //   15: new com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   18: astore_1
    //   19: aload_1
    //   20: aload_0
    //   21: invokespecial <init> : (Landroid/content/Context;)V
    //   24: aload_1
    //   25: putstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.g : Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    //   28: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   30: monitorexit
    //   31: goto -> 76
    //   34: astore_0
    //   35: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   37: monitorexit
    //   38: aload_0
    //   39: athrow
    //   40: aload_0
    //   41: ifnonnull -> 72
    //   44: getstatic com/baidu/lbsapi/auth/tracesdk/a.a : Z
    //   47: ifeq -> 76
    //   50: ldc_w 'input context is null'
    //   53: invokestatic c : (Ljava/lang/String;)V
    //   56: new java/lang/RuntimeException
    //   59: dup
    //   60: ldc_w 'here'
    //   63: invokespecial <init> : (Ljava/lang/String;)V
    //   66: invokevirtual printStackTrace : ()V
    //   69: goto -> 76
    //   72: aload_0
    //   73: putstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.a : Landroid/content/Context;
    //   76: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.g : Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    //   79: areturn
    // Exception table:
    //   from	to	target	type
    //   9	28	34	finally
    //   28	31	34	finally
  }
  
  public int authenticate(boolean paramBoolean, String paramString, Hashtable paramHashtable, LBSAuthManagerListener paramLBSAuthManagerListener) {
    // Byte code:
    //   0: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   2: monitorenter
    //   3: iconst_0
    //   4: istore #7
    //   6: iload #7
    //   8: istore #6
    //   10: aload_3
    //   11: ifnull -> 57
    //   14: aload_3
    //   15: ldc_w 'zero_auth'
    //   18: invokevirtual get : (Ljava/lang/Object;)Ljava/lang/Object;
    //   21: checkcast java/lang/String
    //   24: astore #8
    //   26: aload #8
    //   28: ifnonnull -> 38
    //   31: iload #7
    //   33: istore #6
    //   35: goto -> 57
    //   38: iload #7
    //   40: istore #6
    //   42: aload #8
    //   44: invokestatic valueOf : (Ljava/lang/String;)Ljava/lang/Integer;
    //   47: invokevirtual intValue : ()I
    //   50: iconst_1
    //   51: if_icmpne -> 57
    //   54: iconst_1
    //   55: istore #6
    //   57: aload_0
    //   58: iload #6
    //   60: putfield h : Z
    //   63: new java/lang/StringBuilder
    //   66: astore #8
    //   68: aload #8
    //   70: invokespecial <init> : ()V
    //   73: aload #8
    //   75: invokestatic currentTimeMillis : ()J
    //   78: invokevirtual append : (J)Ljava/lang/StringBuilder;
    //   81: invokevirtual toString : ()Ljava/lang/String;
    //   84: astore #8
    //   86: aload #4
    //   88: ifnull -> 102
    //   91: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.f : Ljava/util/Hashtable;
    //   94: aload #8
    //   96: aload #4
    //   98: invokevirtual put : (Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    //   101: pop
    //   102: aload_0
    //   103: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.a : Landroid/content/Context;
    //   106: aload #8
    //   108: invokespecial a : (Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    //   111: astore #4
    //   113: aload #4
    //   115: ifnull -> 351
    //   118: aload #4
    //   120: ldc ''
    //   122: invokevirtual equals : (Ljava/lang/Object;)Z
    //   125: ifeq -> 131
    //   128: goto -> 351
    //   131: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.e : I
    //   134: iconst_1
    //   135: iadd
    //   136: putstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.e : I
    //   139: new java/lang/StringBuilder
    //   142: astore #4
    //   144: aload #4
    //   146: ldc_w ' mAuthCounter  ++ = '
    //   149: invokespecial <init> : (Ljava/lang/String;)V
    //   152: aload #4
    //   154: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.e : I
    //   157: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   160: invokevirtual toString : ()Ljava/lang/String;
    //   163: invokestatic a : (Ljava/lang/String;)V
    //   166: aload_0
    //   167: invokespecial g : ()Ljava/lang/String;
    //   170: astore #4
    //   172: new java/lang/StringBuilder
    //   175: astore #9
    //   177: aload #9
    //   179: ldc_w 'getAuthMessage from cache:'
    //   182: invokespecial <init> : (Ljava/lang/String;)V
    //   185: aload #9
    //   187: aload #4
    //   189: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   192: invokevirtual toString : ()Ljava/lang/String;
    //   195: invokestatic a : (Ljava/lang/String;)V
    //   198: aload_0
    //   199: aload #4
    //   201: invokespecial a : (Ljava/lang/String;)I
    //   204: istore #5
    //   206: iload #5
    //   208: sipush #601
    //   211: if_icmpne -> 251
    //   214: new org/json/JSONObject
    //   217: astore #4
    //   219: aload #4
    //   221: invokespecial <init> : ()V
    //   224: aload_0
    //   225: aload #4
    //   227: ldc 'status'
    //   229: sipush #602
    //   232: invokevirtual put : (Ljava/lang/String;I)Lorg/json/JSONObject;
    //   235: invokevirtual toString : ()Ljava/lang/String;
    //   238: invokespecial c : (Ljava/lang/String;)V
    //   241: goto -> 251
    //   244: astore #4
    //   246: aload #4
    //   248: invokevirtual printStackTrace : ()V
    //   251: aload_0
    //   252: invokespecial e : ()V
    //   255: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   258: astore #4
    //   260: aload #4
    //   262: ifnull -> 346
    //   265: aload #4
    //   267: getfield a : Landroid/os/Handler;
    //   270: ifnonnull -> 276
    //   273: goto -> 346
    //   276: new java/lang/StringBuilder
    //   279: astore #4
    //   281: aload #4
    //   283: ldc_w 'mThreadLooper.mHandler = '
    //   286: invokespecial <init> : (Ljava/lang/String;)V
    //   289: aload #4
    //   291: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   294: getfield a : Landroid/os/Handler;
    //   297: invokevirtual append : (Ljava/lang/Object;)Ljava/lang/StringBuilder;
    //   300: invokevirtual toString : ()Ljava/lang/String;
    //   303: invokestatic a : (Ljava/lang/String;)V
    //   306: getstatic com/baidu/lbsapi/auth/tracesdk/LBSAuthManager.d : Lcom/baidu/lbsapi/auth/tracesdk/n;
    //   309: getfield a : Landroid/os/Handler;
    //   312: astore #9
    //   314: new com/baidu/lbsapi/auth/tracesdk/k
    //   317: astore #4
    //   319: aload #4
    //   321: aload_0
    //   322: iload #5
    //   324: iload_1
    //   325: aload #8
    //   327: aload_2
    //   328: aload_3
    //   329: invokespecial <init> : (Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;IZLjava/lang/String;Ljava/lang/String;Ljava/util/Hashtable;)V
    //   332: aload #9
    //   334: aload #4
    //   336: invokevirtual post : (Ljava/lang/Runnable;)Z
    //   339: pop
    //   340: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   342: monitorexit
    //   343: iload #5
    //   345: ireturn
    //   346: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   348: monitorexit
    //   349: iconst_m1
    //   350: ireturn
    //   351: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   353: monitorexit
    //   354: bipush #101
    //   356: ireturn
    //   357: astore_2
    //   358: ldc com/baidu/lbsapi/auth/tracesdk/LBSAuthManager
    //   360: monitorexit
    //   361: aload_2
    //   362: athrow
    // Exception table:
    //   from	to	target	type
    //   14	26	357	finally
    //   42	54	357	finally
    //   57	86	357	finally
    //   91	102	357	finally
    //   102	113	357	finally
    //   118	128	357	finally
    //   131	206	357	finally
    //   214	241	244	org/json/JSONException
    //   214	241	357	finally
    //   246	251	357	finally
    //   251	260	357	finally
    //   265	273	357	finally
    //   276	343	357	finally
    //   346	349	357	finally
    //   351	354	357	finally
  }
  
  public String getCUID() {
    if (!TextUtils.isEmpty(n))
      return n; 
    Context context = a;
    String str2 = "";
    if (context == null)
      return ""; 
    String str1 = str2;
    try {
      StringBuilder stringBuilder2;
      StringBuilder stringBuilder1 = new StringBuilder();
      str1 = str2;
      this("mIsPrivacyMode ");
      str1 = str2;
      a.a(stringBuilder1.append(m).toString());
      str1 = str2;
      if (m) {
        str1 = str2;
        if (!TextUtils.isEmpty(o)) {
          str1 = str2;
          str = o;
        } else {
          str1 = str2;
          str = Settings.Secure.getString(a.getContentResolver(), "android_id");
        } 
        str1 = str2;
        DeviceId.setAndroidId(str);
        str1 = str2;
        String str = DeviceId.getCUID(a);
        str1 = str;
        n = str;
        str1 = str;
        stringBuilder2 = new StringBuilder();
        str1 = str;
        this("getCUID: ");
        str1 = str;
        a.a(stringBuilder2.append(str).toString());
        str1 = str;
      } else {
        StringBuilder stringBuilder = stringBuilder2;
        SharedPreferences sharedPreferences = a.getSharedPreferences("Map_Privacy", 0);
        stringBuilder = stringBuilder2;
        if (sharedPreferences.contains("cuid")) {
          stringBuilder = stringBuilder2;
          String str4 = sharedPreferences.getString("cuid", "");
          String str3 = str4;
        } else {
          stringBuilder = stringBuilder2;
          String str = o.a(UUID.randomUUID().toString().getBytes(), true);
          stringBuilder = stringBuilder2;
          StringBuilder stringBuilder3 = new StringBuilder();
          stringBuilder = stringBuilder2;
          this();
          stringBuilder = stringBuilder2;
          str = stringBuilder3.append(str).append("|MAPSDK001").toString();
          str1 = str;
          SharedPreferences.Editor editor = sharedPreferences.edit();
          str1 = str;
          editor.putString("cuid", str);
          str1 = str;
          editor.apply();
          str1 = str;
        } 
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    return str1;
  }
  
  public String getKey() {
    Context context = a;
    if (context == null)
      return ""; 
    try {
      return getPublicKey(context);
    } catch (android.content.pm.PackageManager.NameNotFoundException nameNotFoundException) {
      nameNotFoundException.printStackTrace();
      return "";
    } 
  }
  
  public String getMCode() {
    return (a == null) ? "" : (!TextUtils.isEmpty(k) ? k : c.a(a));
  }
  
  public boolean getPrivacyMode() {
    return m;
  }
  
  public String getPublicKey(Context paramContext) throws PackageManager.NameNotFoundException {
    if (!TextUtils.isEmpty(i))
      return i; 
    String str = paramContext.getPackageName();
    return (paramContext.getPackageManager().getApplicationInfo(str, 128)).metaData.getString("com.baidu.lbsapi.API_KEY");
  }
  
  public void setAndroidId(String paramString) {
    if (a != null && !TextUtils.isEmpty(paramString))
      o = paramString; 
  }
  
  public void setKey(String paramString) {
    if (a != null && !TextUtils.isEmpty(paramString))
      i = paramString; 
  }
  
  public void setMCode(String paramString) {
    k = paramString;
  }
  
  public void setMCodes(String[] paramArrayOfString) {
    l = paramArrayOfString;
  }
  
  public void setPackageName(String paramString) {
    j = paramString;
  }
  
  public void setPrivacyMode(boolean paramBoolean) {
    Context context = a;
    if (context == null)
      return; 
    SharedPreferences sharedPreferences = context.getSharedPreferences("Map_Privacy", 0);
    SharedPreferences.Editor editor = sharedPreferences.edit();
    if (paramBoolean) {
      editor.putBoolean("privacyMode", paramBoolean);
      editor.apply();
    } else {
      paramBoolean = sharedPreferences.getBoolean("privacyMode", false);
    } 
    m = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\LBSAuthManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */