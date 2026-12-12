package com.baidu.trace;

import android.content.Context;
import android.content.Intent;
import android.location.GnssStatus;
import android.location.GpsSatellite;
import android.location.GpsStatus;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import java.util.Iterator;

public final class ap implements LocationListener {
  protected static int a = -1;
  
  private LocationManager b;
  
  private Location c;
  
  private int d;
  
  private float e;
  
  private int f;
  
  private long g;
  
  private Context h;
  
  private a i;
  
  private GnssStatus.Callback j;
  
  private final GpsStatus.Listener k;
  
  public ap(Context paramContext) {
    // Byte code:
    //   0: aload_0
    //   1: invokespecial <init> : ()V
    //   4: aload_0
    //   5: iconst_0
    //   6: putfield d : I
    //   9: aload_0
    //   10: ldc 10.0
    //   12: putfield e : F
    //   15: aload_0
    //   16: iconst_0
    //   17: putfield f : I
    //   20: aload_0
    //   21: lconst_0
    //   22: putfield g : J
    //   25: aload_0
    //   26: new com/baidu/trace/aq
    //   29: dup
    //   30: aload_0
    //   31: invokespecial <init> : (Lcom/baidu/trace/ap;)V
    //   34: putfield j : Landroid/location/GnssStatus$Callback;
    //   37: aload_0
    //   38: new com/baidu/trace/ar
    //   41: dup
    //   42: aload_0
    //   43: invokespecial <init> : (Lcom/baidu/trace/ap;)V
    //   46: putfield k : Landroid/location/GpsStatus$Listener;
    //   49: aload_0
    //   50: aload_1
    //   51: putfield h : Landroid/content/Context;
    //   54: aload_1
    //   55: ldc 'location'
    //   57: invokevirtual getSystemService : (Ljava/lang/String;)Ljava/lang/Object;
    //   60: checkcast android/location/LocationManager
    //   63: astore_1
    //   64: aload_0
    //   65: aload_1
    //   66: putfield b : Landroid/location/LocationManager;
    //   69: aload_1
    //   70: ifnull -> 155
    //   73: aload_1
    //   74: invokevirtual getAllProviders : ()Ljava/util/List;
    //   77: ifnull -> 155
    //   80: aload_0
    //   81: getfield b : Landroid/location/LocationManager;
    //   84: invokevirtual getAllProviders : ()Ljava/util/List;
    //   87: ldc 'gps'
    //   89: invokeinterface contains : (Ljava/lang/Object;)Z
    //   94: istore_2
    //   95: iload_2
    //   96: ifne -> 102
    //   99: goto -> 155
    //   102: aload_0
    //   103: getfield b : Landroid/location/LocationManager;
    //   106: aload_0
    //   107: getfield j : Landroid/location/GnssStatus$Callback;
    //   110: invokevirtual registerGnssStatusCallback : (Landroid/location/GnssStatus$Callback;)Z
    //   113: pop
    //   114: goto -> 129
    //   117: astore_1
    //   118: aload_0
    //   119: getfield b : Landroid/location/LocationManager;
    //   122: aload_0
    //   123: getfield j : Landroid/location/GnssStatus$Callback;
    //   126: invokevirtual unregisterGnssStatusCallback : (Landroid/location/GnssStatus$Callback;)V
    //   129: aload_0
    //   130: getfield b : Landroid/location/LocationManager;
    //   133: astore_1
    //   134: new android/os/Bundle
    //   137: astore_3
    //   138: aload_3
    //   139: invokespecial <init> : ()V
    //   142: aload_1
    //   143: ldc 'gps'
    //   145: ldc 'force_xtra_injection'
    //   147: aload_3
    //   148: invokevirtual sendExtraCommand : (Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z
    //   151: pop
    //   152: goto -> 169
    //   155: aload_0
    //   156: aconst_null
    //   157: putfield b : Landroid/location/LocationManager;
    //   160: goto -> 169
    //   163: astore_1
    //   164: aload_0
    //   165: aconst_null
    //   166: putfield b : Landroid/location/LocationManager;
    //   169: aload_0
    //   170: new com/baidu/trace/ap$a
    //   173: dup
    //   174: aload_0
    //   175: invokespecial <init> : (Lcom/baidu/trace/ap;)V
    //   178: putfield i : Lcom/baidu/trace/ap$a;
    //   181: return
    //   182: astore_1
    //   183: goto -> 169
    // Exception table:
    //   from	to	target	type
    //   54	69	182	java/lang/SecurityException
    //   54	69	163	java/lang/Exception
    //   73	95	182	java/lang/SecurityException
    //   73	95	163	java/lang/Exception
    //   102	114	117	java/lang/Exception
    //   102	114	182	java/lang/SecurityException
    //   118	129	182	java/lang/SecurityException
    //   118	129	163	java/lang/Exception
    //   129	152	182	java/lang/Exception
    //   129	152	182	java/lang/SecurityException
    //   155	160	182	java/lang/SecurityException
    //   155	160	163	java/lang/Exception
  }
  
  private void a(int paramInt, GpsStatus paramGpsStatus) {
    if (paramGpsStatus != null && paramInt == 4) {
      int i = paramGpsStatus.getMaxSatellites();
      Iterator<GpsSatellite> iterator = paramGpsStatus.getSatellites().iterator();
      paramInt = 0;
      this.d = 0;
      while (iterator.hasNext() && paramInt <= i) {
        if (((GpsSatellite)iterator.next()).usedInFix())
          this.d++; 
        paramInt++;
      } 
    } 
  }
  
  protected final float a() {
    return this.e;
  }
  
  protected final void a(float paramFloat) {
    float f = paramFloat;
    if (paramFloat < 0.0F)
      f = 0.0F; 
    this.e = f;
  }
  
  protected final void a(int paramInt, String paramString) {
    a = paramInt;
    Intent intent = new Intent("com.baidu.trace.action.GPS_STATUS");
    intent.putExtra("statusCode", paramInt);
    intent.putExtra("statusMessage", paramString);
    this.h.sendBroadcast(intent);
  }
  
  protected final void a(am paramam, int paramInt) {
    a a1 = this.i;
    boolean bool = true;
    if (a1 != null && System.currentTimeMillis() - this.g < paramInt) {
      paramInt = this.d;
      if (paramInt == 0)
        paramInt = 1; 
      paramam.c = Integer.valueOf(paramInt).byteValue();
      paramam.d = Integer.valueOf(this.i.b).shortValue();
      paramam.g = Integer.valueOf(this.i.e).shortValue();
      paramam.e = Integer.valueOf(this.i.c).byteValue();
      paramam.i = this.i.g;
      paramam.h = this.i.f;
      paramam.f = Integer.valueOf(this.i.d).shortValue();
      if (paramam.c <= 0 || paramam.i == 0 || paramam.h == 0)
        bool = false; 
      paramam.a = bool;
      paramam.b = this.i.a;
      long l = this.i.a;
      g.a("G-GPS local time is: " + l);
      if (a != 0) {
        a(0, "已通过GPS定位");
        return;
      } 
    } else {
      paramam.a = false;
      if (1 != a)
        a(1, "正在搜索GPS"); 
    } 
  }
  
  protected final boolean a(int paramInt) {
    LocationManager locationManager = this.b;
    if (locationManager == null)
      return false; 
    if (!locationManager.isProviderEnabled("gps")) {
      if (2 != a)
        a(2, "已关闭GPS"); 
      return false;
    } 
    try {
      if (this.c == null) {
        Location location;
        if (this.b.getLastKnownLocation("gps") != null) {
          location = this.b.getLastKnownLocation("gps");
        } else {
          location = new Location("gps");
        } 
        this.c = location;
      } 
      int i = this.f;
      if (paramInt != i) {
        try {
          this.b.removeUpdates(this);
        } catch (Exception exception) {}
        this.b.requestLocationUpdates(this.c.getProvider(), paramInt, this.e, this);
        this.f = paramInt;
      } 
    } catch (Exception exception) {}
    if (this.c != null)
      return true; 
    if (1 != a)
      a(1, "正在搜索GPS"); 
    return false;
  }
  
  protected final void b() {
    LocationManager locationManager = this.b;
    if (locationManager != null)
      locationManager.removeUpdates(this); 
    this.f = 0;
    a = -1;
  }
  
  public final void onLocationChanged(Location paramLocation) {
    // Byte code:
    //   0: aload_0
    //   1: invokestatic currentTimeMillis : ()J
    //   4: putfield g : J
    //   7: aload_1
    //   8: ifnull -> 372
    //   11: aload_0
    //   12: getfield c : Landroid/location/Location;
    //   15: astore #10
    //   17: aload #10
    //   19: ifnonnull -> 25
    //   22: goto -> 230
    //   25: aload_1
    //   26: invokevirtual getTime : ()J
    //   29: aload #10
    //   31: invokevirtual getTime : ()J
    //   34: lsub
    //   35: lstore #7
    //   37: iconst_1
    //   38: istore #6
    //   40: lload #7
    //   42: ldc2_w 120000
    //   45: lcmp
    //   46: ifle -> 54
    //   49: iconst_1
    //   50: istore_3
    //   51: goto -> 56
    //   54: iconst_0
    //   55: istore_3
    //   56: lload #7
    //   58: ldc2_w -120000
    //   61: lcmp
    //   62: ifge -> 71
    //   65: iconst_1
    //   66: istore #4
    //   68: goto -> 74
    //   71: iconst_0
    //   72: istore #4
    //   74: lload #7
    //   76: lconst_0
    //   77: lcmp
    //   78: ifle -> 86
    //   81: iconst_1
    //   82: istore_2
    //   83: goto -> 88
    //   86: iconst_0
    //   87: istore_2
    //   88: iload_3
    //   89: ifeq -> 95
    //   92: goto -> 230
    //   95: iload #4
    //   97: ifne -> 372
    //   100: aload_1
    //   101: invokevirtual getAccuracy : ()F
    //   104: aload #10
    //   106: invokevirtual getAccuracy : ()F
    //   109: fsub
    //   110: f2i
    //   111: istore #5
    //   113: iload #5
    //   115: ifle -> 123
    //   118: iconst_1
    //   119: istore_3
    //   120: goto -> 125
    //   123: iconst_0
    //   124: istore_3
    //   125: iload #5
    //   127: ifge -> 136
    //   130: iconst_1
    //   131: istore #4
    //   133: goto -> 139
    //   136: iconst_0
    //   137: istore #4
    //   139: iload #5
    //   141: sipush #200
    //   144: if_icmple -> 153
    //   147: iconst_1
    //   148: istore #5
    //   150: goto -> 156
    //   153: iconst_0
    //   154: istore #5
    //   156: aload_1
    //   157: invokevirtual getProvider : ()Ljava/lang/String;
    //   160: astore #9
    //   162: aload #10
    //   164: invokevirtual getProvider : ()Ljava/lang/String;
    //   167: astore #10
    //   169: aload #9
    //   171: ifnonnull -> 188
    //   174: aload #10
    //   176: ifnonnull -> 182
    //   179: goto -> 197
    //   182: iconst_0
    //   183: istore #6
    //   185: goto -> 197
    //   188: aload #9
    //   190: aload #10
    //   192: invokevirtual equals : (Ljava/lang/Object;)Z
    //   195: istore #6
    //   197: iload #4
    //   199: ifeq -> 205
    //   202: goto -> 230
    //   205: iload_2
    //   206: ifeq -> 216
    //   209: iload_3
    //   210: ifne -> 216
    //   213: goto -> 230
    //   216: iload_2
    //   217: ifeq -> 372
    //   220: iload #5
    //   222: ifne -> 372
    //   225: iload #6
    //   227: ifeq -> 372
    //   230: aload_0
    //   231: aload_1
    //   232: putfield c : Landroid/location/Location;
    //   235: aload_0
    //   236: getfield i : Lcom/baidu/trace/ap$a;
    //   239: ifnonnull -> 254
    //   242: aload_0
    //   243: new com/baidu/trace/ap$a
    //   246: dup
    //   247: aload_0
    //   248: invokespecial <init> : (Lcom/baidu/trace/ap;)V
    //   251: putfield i : Lcom/baidu/trace/ap$a;
    //   254: aload_0
    //   255: getfield i : Lcom/baidu/trace/ap$a;
    //   258: aload_0
    //   259: getfield c : Landroid/location/Location;
    //   262: invokevirtual getTime : ()J
    //   265: putfield a : J
    //   268: aload_0
    //   269: getfield i : Lcom/baidu/trace/ap$a;
    //   272: aload_0
    //   273: getfield c : Landroid/location/Location;
    //   276: invokevirtual getAccuracy : ()F
    //   279: f2i
    //   280: putfield b : I
    //   283: aload_0
    //   284: getfield i : Lcom/baidu/trace/ap$a;
    //   287: aload_0
    //   288: getfield c : Landroid/location/Location;
    //   291: invokevirtual getBearing : ()F
    //   294: fconst_2
    //   295: fdiv
    //   296: f2i
    //   297: putfield c : I
    //   300: aload_0
    //   301: getfield i : Lcom/baidu/trace/ap$a;
    //   304: aload_0
    //   305: getfield c : Landroid/location/Location;
    //   308: invokevirtual getSpeed : ()F
    //   311: ldc_w 360.0
    //   314: fmul
    //   315: f2i
    //   316: putfield d : I
    //   319: aload_0
    //   320: getfield i : Lcom/baidu/trace/ap$a;
    //   323: aload_0
    //   324: getfield c : Landroid/location/Location;
    //   327: invokevirtual getAltitude : ()D
    //   330: d2i
    //   331: putfield e : I
    //   334: aload_0
    //   335: getfield i : Lcom/baidu/trace/ap$a;
    //   338: aload_0
    //   339: getfield c : Landroid/location/Location;
    //   342: invokevirtual getLongitude : ()D
    //   345: ldc2_w 600000.0
    //   348: dmul
    //   349: d2i
    //   350: putfield f : I
    //   353: aload_0
    //   354: getfield i : Lcom/baidu/trace/ap$a;
    //   357: aload_0
    //   358: getfield c : Landroid/location/Location;
    //   361: invokevirtual getLatitude : ()D
    //   364: ldc2_w 600000.0
    //   367: dmul
    //   368: d2i
    //   369: putfield g : I
    //   372: return
  }
  
  public final void onProviderDisabled(String paramString) {}
  
  public final void onProviderEnabled(String paramString) {}
  
  public final void onStatusChanged(String paramString, int paramInt, Bundle paramBundle) {}
  
  public final class a {
    long a;
    
    int b;
    
    int c;
    
    int d;
    
    int e;
    
    int f;
    
    int g;
    
    protected a(ap this$0) {}
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ap.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */