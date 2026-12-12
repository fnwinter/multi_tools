package com.baidu.trace.b;

import android.app.ActivityManager;
import android.content.Context;
import android.net.wifi.ScanResult;
import android.net.wifi.WifiManager;
import android.text.TextUtils;
import com.baidu.trace.TraceJniInterface;
import com.baidu.trace.model.CoordType;
import com.baidu.trace.model.LatLng;
import com.baidu.trace.model.TraceLocation;
import java.text.DecimalFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.TreeMap;
import java.util.regex.Pattern;

public final class g {
  public static String a;
  
  public static String b;
  
  public static String c;
  
  public static int d;
  
  private static final Pattern e = Pattern.compile("^(?!_)[a-zA-Z0-9_\\-]{1,128}");
  
  private static final Pattern f = Pattern.compile("[a-zA-Z0-9_\\-一-龥]{1,128}");
  
  private static final SimpleDateFormat g = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.CHINA);
  
  private static List<ScanResult> h;
  
  private static List<ScanResult> i;
  
  private static WifiManager j = null;
  
  private static boolean k;
  
  static {
    a = "4G";
    b = "yingyan";
    c = "com.baidu.trace";
    d = 0;
    k = false;
  }
  
  private static double a(double paramDouble) {
    return paramDouble * Math.PI / 180.0D;
  }
  
  public static double a(LatLng paramLatLng1, LatLng paramLatLng2) {
    double d2 = a(paramLatLng1.latitude);
    double d1 = a(paramLatLng2.latitude);
    double d4 = a(paramLatLng1.longitude);
    double d3 = a(paramLatLng2.longitude);
    return (Math.round(Math.asin(Math.sqrt(Math.pow(Math.sin((d2 - d1) / 2.0D), 2.0D) + Math.cos(d2) * Math.cos(d1) * Math.pow(Math.sin((d4 - d3) / 2.0D), 2.0D))) * 2.0D * 6378.137D * 10000.0D) / 10L);
  }
  
  public static int a() {
    return (int)(System.currentTimeMillis() / 1000L);
  }
  
  public static void a(int paramInt1, int paramInt2, TreeMap<String, String> paramTreeMap) {
    if (paramInt1 > 0)
      paramTreeMap.put("page_index", String.valueOf(paramInt1)); 
    if (paramInt2 > 0)
      paramTreeMap.put("page_size", String.valueOf(paramInt2)); 
  }
  
  public static void a(Context paramContext) {
    // Byte code:
    //   0: getstatic com/baidu/trace/b/g.k : Z
    //   3: ifeq -> 7
    //   6: return
    //   7: aload_0
    //   8: invokevirtual getPackageManager : ()Landroid/content/pm/PackageManager;
    //   11: astore #7
    //   13: aload_0
    //   14: invokevirtual getApplicationInfo : ()Landroid/content/pm/ApplicationInfo;
    //   17: aload #7
    //   19: invokevirtual loadLabel : (Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    //   22: invokevirtual toString : ()Ljava/lang/String;
    //   25: putstatic com/baidu/trace/b/g.b : Ljava/lang/String;
    //   28: aload_0
    //   29: ldc 'connectivity'
    //   31: invokevirtual getSystemService : (Ljava/lang/String;)Ljava/lang/Object;
    //   34: checkcast android/net/ConnectivityManager
    //   37: astore #7
    //   39: aload #7
    //   41: ifnonnull -> 47
    //   44: goto -> 384
    //   47: getstatic android/os/Build$VERSION.SDK_INT : I
    //   50: bipush #29
    //   52: if_icmplt -> 193
    //   55: aload #7
    //   57: aload #7
    //   59: invokevirtual getActiveNetwork : ()Landroid/net/Network;
    //   62: invokevirtual getNetworkCapabilities : (Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    //   65: astore #7
    //   67: aload #7
    //   69: ifnull -> 384
    //   72: aload #7
    //   74: iconst_1
    //   75: invokevirtual hasTransport : (I)Z
    //   78: istore #4
    //   80: aload #7
    //   82: iconst_0
    //   83: invokevirtual hasTransport : (I)Z
    //   86: istore_1
    //   87: aload #7
    //   89: iconst_3
    //   90: invokevirtual hasTransport : (I)Z
    //   93: istore #5
    //   95: aload #7
    //   97: bipush #6
    //   99: invokevirtual hasTransport : (I)Z
    //   102: istore_3
    //   103: aload #7
    //   105: iconst_4
    //   106: invokevirtual hasTransport : (I)Z
    //   109: istore #6
    //   111: aload #7
    //   113: iconst_5
    //   114: invokevirtual hasTransport : (I)Z
    //   117: istore_2
    //   118: iload #4
    //   120: ifeq -> 131
    //   123: ldc 'WIFI'
    //   125: putstatic com/baidu/trace/b/g.a : Ljava/lang/String;
    //   128: goto -> 384
    //   131: iload_1
    //   132: ifeq -> 147
    //   135: ldc 'CELLULAR'
    //   137: astore #7
    //   139: aload #7
    //   141: putstatic com/baidu/trace/b/g.a : Ljava/lang/String;
    //   144: goto -> 384
    //   147: iload #5
    //   149: ifeq -> 159
    //   152: ldc 'ETHERNET'
    //   154: astore #7
    //   156: goto -> 139
    //   159: iload_3
    //   160: ifeq -> 170
    //   163: ldc 'LoWPAN'
    //   165: astore #7
    //   167: goto -> 139
    //   170: iload #6
    //   172: ifeq -> 182
    //   175: ldc 'VPN'
    //   177: astore #7
    //   179: goto -> 139
    //   182: iload_2
    //   183: ifeq -> 384
    //   186: ldc 'WifiAware'
    //   188: astore #7
    //   190: goto -> 139
    //   193: aload #7
    //   195: invokevirtual getActiveNetworkInfo : ()Landroid/net/NetworkInfo;
    //   198: astore #7
    //   200: aload #7
    //   202: ifnull -> 384
    //   205: aload #7
    //   207: invokevirtual isAvailable : ()Z
    //   210: ifne -> 216
    //   213: goto -> 384
    //   216: iconst_1
    //   217: aload #7
    //   219: invokevirtual getType : ()I
    //   222: if_icmpne -> 228
    //   225: goto -> 123
    //   228: aload #7
    //   230: invokevirtual getType : ()I
    //   233: ifne -> 384
    //   236: aload #7
    //   238: invokevirtual getSubtypeName : ()Ljava/lang/String;
    //   241: astore #8
    //   243: aload #7
    //   245: invokevirtual getSubtype : ()I
    //   248: tableswitch default -> 324, 1 -> 372, 2 -> 372, 3 -> 364, 4 -> 372, 5 -> 364, 6 -> 364, 7 -> 372, 8 -> 364, 9 -> 364, 10 -> 364, 11 -> 372, 12 -> 364, 13 -> 357, 14 -> 364, 15 -> 364
    //   324: aload #8
    //   326: ldc 'TD-SCDMA'
    //   328: invokevirtual equalsIgnoreCase : (Ljava/lang/String;)Z
    //   331: ifne -> 364
    //   334: aload #8
    //   336: ldc 'WCDMA'
    //   338: invokevirtual equalsIgnoreCase : (Ljava/lang/String;)Z
    //   341: ifne -> 364
    //   344: aload #8
    //   346: ldc 'CDMA2000'
    //   348: invokevirtual equalsIgnoreCase : (Ljava/lang/String;)Z
    //   351: ifeq -> 379
    //   354: goto -> 364
    //   357: ldc '4G'
    //   359: astore #7
    //   361: goto -> 139
    //   364: ldc '3G'
    //   366: putstatic com/baidu/trace/b/g.a : Ljava/lang/String;
    //   369: goto -> 384
    //   372: ldc '2G'
    //   374: astore #7
    //   376: goto -> 139
    //   379: aload #8
    //   381: putstatic com/baidu/trace/b/g.a : Ljava/lang/String;
    //   384: aload_0
    //   385: invokestatic b : (Landroid/content/Context;)Ljava/lang/String;
    //   388: pop
    //   389: iconst_1
    //   390: putstatic com/baidu/trace/b/g.k : Z
    //   393: return
  }
  
  public static void a(TraceLocation paramTraceLocation) {
    CoordType coordType;
    double[] arrayOfDouble = TraceJniInterface.wgsToBaidu(paramTraceLocation.getLatitude(), paramTraceLocation.getLongitude());
    if (arrayOfDouble != null && 2 == arrayOfDouble.length) {
      paramTraceLocation.setLatitude(arrayOfDouble[0]);
      paramTraceLocation.setLongitude(arrayOfDouble[1]);
      coordType = CoordType.bd09ll;
    } else {
      coordType = CoordType.wgs84;
    } 
    paramTraceLocation.setCoordType(coordType);
  }
  
  public static boolean a(int paramInt1, int paramInt2, int paramInt3) {
    return (paramInt1 >= paramInt2 && paramInt1 <= paramInt3);
  }
  
  public static boolean a(Context paramContext, String paramString) {
    ActivityManager activityManager = (ActivityManager)paramContext.getSystemService("activity");
    if (activityManager == null)
      return false; 
    List list = activityManager.getRunningServices(128);
    if (list == null)
      return false; 
    Iterator iterator = list.iterator();
    while (iterator.hasNext()) {
      if (paramString.equals(((ActivityManager.RunningServiceInfo)iterator.next()).service.getClassName().toString()))
        return true; 
    } 
    return false;
  }
  
  public static boolean a(LatLng paramLatLng) {
    return (paramLatLng == null) ? false : ((180.0D > Math.abs(paramLatLng.longitude) && 90.0D > Math.abs(paramLatLng.latitude)));
  }
  
  public static boolean a(String paramString) {
    return TextUtils.isEmpty(paramString) ? false : f.matcher(paramString).matches();
  }
  
  public static boolean a(List<ScanResult> paramList1, List<ScanResult> paramList2) {
    if (paramList1 != null && paramList2 != null) {
      int k = paramList1.size();
      int j = paramList2.size();
      int i = k + j;
      if (k != 0 && j != 0) {
        int m = 0;
        int n;
        for (n = 0; m < k; n = i1) {
          int i1;
          String str = ((ScanResult)paramList1.get(m)).BSSID;
          if (str == null) {
            i1 = n;
          } else {
            byte b = 0;
            while (true) {
              i1 = n;
              if (b < j) {
                if (str.equals(((ScanResult)paramList2.get(b)).BSSID)) {
                  i1 = n + 1;
                  break;
                } 
                b++;
                continue;
              } 
              break;
            } 
          } 
          m++;
        } 
        m = n << 1;
        n = (int)(i * 0.5F);
        return (k <= 5 || j <= 5) ? ((m == i)) : ((m > n));
      } 
    } 
    return false;
  }
  
  public static long b() {
    return System.currentTimeMillis() / 1000L;
  }
  
  public static String b(Context paramContext) {
    try {
      c = paramContext.getPackageName();
    } catch (Exception exception) {}
    return c;
  }
  
  public static boolean b(String paramString) {
    return TextUtils.isEmpty(paramString) ? false : e.matcher(paramString).matches();
  }
  
  public static long c(String paramString) {
    try {
      return g.parse(paramString).getTime() / 1000L;
    } catch (ParseException parseException) {
      return 0L;
    } 
  }
  
  public static String c() {
    return "";
  }
  
  public static boolean c(Context paramContext) {
    if (j == null)
      j = (WifiManager)paramContext.getSystemService("wifi"); 
    j.startScan();
    h = j.getScanResults();
    List<ScanResult> list = i;
    if (list != null && list.size() != 0 && a(h, i))
      return true; 
    i = h;
    return false;
  }
  
  public static String d() {
    Calendar calendar = Calendar.getInstance();
    return (new SimpleDateFormat("yyyy-MM-dd HH:mm:ss")).format(calendar.getTime());
  }
  
  public static boolean d(Context paramContext) {
    return (paramContext.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0);
  }
  
  public static boolean e(Context paramContext) {
    boolean bool1;
    boolean bool2;
    if (paramContext.checkSelfPermission("android.permission.ACCESS_WIFI_STATE") == 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (paramContext.checkSelfPermission("android.permission.CHANGE_WIFI_STATE") == 0) {
      bool2 = true;
    } else {
      bool2 = false;
    } 
    return !(!bool1 || !bool2);
  }
  
  public static boolean f(Context paramContext) {
    boolean bool1;
    boolean bool2;
    if (paramContext.checkSelfPermission("android.permission.ACCESS_FINE_LOCATION") == 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (paramContext.checkSelfPermission("android.permission.ACCESS_COARSE_LOCATION") == 0) {
      bool2 = true;
    } else {
      bool2 = false;
    } 
    return !(!bool1 || !bool2);
  }
  
  static {
    new DecimalFormat("#0.##");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\g.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */