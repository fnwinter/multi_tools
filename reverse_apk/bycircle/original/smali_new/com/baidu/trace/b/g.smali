.class public final Lcom/baidu/trace/b/g;
.super Ljava/lang/Object;

.field public static a:Ljava/lang/String;

.field public static b:Ljava/lang/String;

.field public static c:Ljava/lang/String;

.field public static d:I

.field private final static e:Ljava/util/regex/Pattern;

.field private final static f:Ljava/util/regex/Pattern;

.field private final static g:Ljava/text/SimpleDateFormat;

.field private static h:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
.end field

.field private static i:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
.end field

.field private static j:Landroid/net/wifi/WifiManager;

.field private static k:Z

.method static constructor <clinit>()V
  .registers 3
    const-string v0, "^(?!_)[a-zA-Z0-9_\\-]{1,128}"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/b/g;->e:Ljava/util/regex/Pattern;
    const-string v0, "[a-zA-Z0-9_\\-\u4e00-\u9fa5]{1,128}"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/b/g;->f:Ljava/util/regex/Pattern;
    new-instance v0, Ljava/text/DecimalFormat;
    const-string v1, "#0.##"
    invoke-direct { v0, v1 }, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V
    new-instance v0, Ljava/text/SimpleDateFormat;
    const-string/jumbo v1, "yyyy-MM-dd HH:mm:ss"
    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;
    invoke-direct { v0, v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V
    sput-object v0, Lcom/baidu/trace/b/g;->g:Ljava/text/SimpleDateFormat;
    const/4 v0, 0
    sput-object v0, Lcom/baidu/trace/b/g;->j:Landroid/net/wifi/WifiManager;
    const-string v0, "4G"
    sput-object v0, Lcom/baidu/trace/b/g;->a:Ljava/lang/String;
    const-string/jumbo v0, "yingyan"
    sput-object v0, Lcom/baidu/trace/b/g;->b:Ljava/lang/String;
    const-string v0, "com.baidu.trace"
    sput-object v0, Lcom/baidu/trace/b/g;->c:Ljava/lang/String;
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/b/g;->d:I
    sput-boolean v0, Lcom/baidu/trace/b/g;->k:Z
    return-void
.end method

.method private static a(D)D
  .registers 4
    const-wide v0, 4614256656552045848L
    mul-double/2addr p0, v0
    const-wide v0, 4640537203540230144L
    div-double/2addr p0, v0
    return-wide p0
.end method

.method public static a(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/LatLng;)D
  .registers 10
    iget-wide v0, p0, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-static { v0, v1 }, Lcom/baidu/trace/b/g;->a(D)D
    move-result-wide v0
    iget-wide v2, p1, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-static { v2, v3 }, Lcom/baidu/trace/b/g;->a(D)D
    move-result-wide v2
    sub-double v4, v0, v2
    iget-wide v6, p0, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v6, v7 }, Lcom/baidu/trace/b/g;->a(D)D
    move-result-wide v6
    iget-wide p0, p1, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { p0, p1 }, Lcom/baidu/trace/b/g;->a(D)D
    move-result-wide p0
    sub-double/2addr v6, p0
    const-wide/high16 p0, 16384
    div-double/2addr v4, p0
    invoke-static { v4, v5 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v4
    invoke-static { v4, v5, p0, p1 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v0
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    mul-double/2addr v0, v2
    div-double/2addr v6, p0
    invoke-static { v6, v7 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v2
    invoke-static { v2, v3, p0, p1 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    mul-double/2addr v0, v2
    add-double/2addr v4, v0
    invoke-static { v4, v5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->asin(D)D
    move-result-wide v0
    mul-double/2addr v0, p0
    const-wide p0, 4663734850496141197L
    mul-double/2addr v0, p0
    const-wide p0, 4666723172467343360L
    mul-double/2addr v0, p0
    invoke-static { v0, v1 }, Ljava/lang/Math;->round(D)J
    move-result-wide p0
    const-wide/16 v0, 10
    div-long/2addr p0, v0
    long-to-double p0, p0
    return-wide p0
.end method

.method public static a()I
  .registers 4
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    const-wide/16 v2, 1000
    div-long/2addr v0, v2
    long-to-int v0, v0
    return v0
.end method

.method public static a(IILjava/util/TreeMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    if-lez p0, :L0
    const-string v0, "page_index"
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, v0, p0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    if-lez p1, :L1
    const-string p0, "page_size"
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
.end method

.method public static a(Landroid/content/Context;)V
  .registers 10
    sget-boolean v0, Lcom/baidu/trace/b/g;->k:Z
    if-eqz v0, :L0
    return-void
  :L0
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/b/g;->b:Ljava/lang/String;
    const-string v0, "connectivity"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/ConnectivityManager;
    const/4 v1, 1
    if-nez v0, :L1
    goto/16 :L16
  :L1
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 29
    const-string v4, "WIFI"
    if-lt v2, v3, :L9
    invoke-virtual { v0 }, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    move-result-object v0
    if-eqz v0, :L16
    invoke-virtual { v0, v1 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v2
    const/4 v3, 0
    invoke-virtual { v0, v3 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v3
    const/4 v5, 3
    invoke-virtual { v0, v5 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v5
    const/4 v6, 6
    invoke-virtual { v0, v6 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v6
    const/4 v7, 4
    invoke-virtual { v0, v7 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v7
    const/4 v8, 5
    invoke-virtual { v0, v8 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v0
    if-eqz v2, :L3
  :L2
    sput-object v4, Lcom/baidu/trace/b/g;->a:Ljava/lang/String;
    goto/16 :L16
  :L3
    if-eqz v3, :L5
    const-string v0, "CELLULAR"
  :L4
    sput-object v0, Lcom/baidu/trace/b/g;->a:Ljava/lang/String;
    goto/16 :L16
  :L5
    if-eqz v5, :L6
    const-string v0, "ETHERNET"
    goto :L4
  :L6
    if-eqz v6, :L7
    const-string v0, "LoWPAN"
    goto :L4
  :L7
    if-eqz v7, :L8
    const-string v0, "VPN"
    goto :L4
  :L8
    if-eqz v0, :L16
    const-string v0, "WifiAware"
    goto :L4
  :L9
    invoke-virtual { v0 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object v0
    if-eqz v0, :L16
    invoke-virtual { v0 }, Landroid/net/NetworkInfo;->isAvailable()Z
    move-result v2
    if-nez v2, :L10
    goto :L16
  :L10
    invoke-virtual { v0 }, Landroid/net/NetworkInfo;->getType()I
    move-result v2
    if-ne v1, v2, :L11
    goto :L2
  :L11
    invoke-virtual { v0 }, Landroid/net/NetworkInfo;->getType()I
    move-result v2
    if-nez v2, :L16
    invoke-virtual { v0 }, Landroid/net/NetworkInfo;->getSubtypeName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0 }, Landroid/net/NetworkInfo;->getSubtype()I
    move-result v0
    const-string v3, "3G"
    packed-switch v0, :L17
    const-string v0, "TD-SCDMA"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L13
    const-string v0, "WCDMA"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L13
    const-string v0, "CDMA2000"
    invoke-virtual { v2, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L15
    goto :L13
  :L12
    const-string v0, "4G"
    goto :L4
  :L13
    sput-object v3, Lcom/baidu/trace/b/g;->a:Ljava/lang/String;
    goto :L16
  :L14
    const-string v0, "2G"
    goto :L4
  :L15
    sput-object v2, Lcom/baidu/trace/b/g;->a:Ljava/lang/String;
  :L16
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->b(Landroid/content/Context;)Ljava/lang/String;
    sput-boolean v1, Lcom/baidu/trace/b/g;->k:Z
    return-void
  :L17
  .packed-switch 1
    :L14
    :L14
    :L13
    :L14
    :L13
    :L13
    :L14
    :L13
    :L13
    :L13
    :L14
    :L13
    :L12
    :L13
    :L13
  .end packed-switch
.end method

.method public static a(Lcom/baidu/trace/model/TraceLocation;)V
  .registers 5
    invoke-virtual { p0 }, Lcom/baidu/trace/model/TraceLocation;->getLatitude()D
    move-result-wide v0
    invoke-virtual { p0 }, Lcom/baidu/trace/model/TraceLocation;->getLongitude()D
    move-result-wide v2
    invoke-static { v0, v1, v2, v3 }, Lcom/baidu/trace/TraceJniInterface;->wgsToBaidu(DD)[D
    move-result-object v0
    if-eqz v0, :L1
    const/4 v1, 2
    array-length v2, v0
    if-ne v1, v2, :L1
    const/4 v1, 0
    aget-wide v1, v0, v1
    invoke-virtual { p0, v1, v2 }, Lcom/baidu/trace/model/TraceLocation;->setLatitude(D)V
    const/4 v1, 1
    aget-wide v1, v0, v1
    invoke-virtual { p0, v1, v2 }, Lcom/baidu/trace/model/TraceLocation;->setLongitude(D)V
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
  :L0
    invoke-virtual { p0, v0 }, Lcom/baidu/trace/model/TraceLocation;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    return-void
  :L1
    sget-object v0, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
    goto :L0
.end method

.method public static a(III)Z
  .registers 3
    if-lt p0, p1, :L0
    if-gt p0, p2, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
  .registers 4
    const-string v0, "activity"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/app/ActivityManager;
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    const/16 v1, 128
    invoke-virtual { p0, v1 }, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;
    move-result-object p0
    if-nez p0, :L1
    return v0
  :L1
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager$RunningServiceInfo;
    iget-object v1, v1, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;
    invoke-virtual { v1 }, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    const/4 p0, 1
    return p0
  :L3
    return v0
.end method

.method public static a(Lcom/baidu/trace/model/LatLng;)Z
  .registers 6
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    iget-wide v1, p0, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v1, v2 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v1
    const-wide v3, 4640537203540230144L
    cmpl-double v1, v3, v1
    if-lez v1, :L1
    iget-wide v1, p0, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-static { v1, v2 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v1
    const-wide v3, 4636033603912859648L
    cmpl-double p0, v3, v1
    if-lez p0, :L1
    const/4 p0, 1
    return p0
  :L1
    return v0
.end method

.method public static a(Ljava/lang/String;)Z
  .registers 2
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
    sget-object v0, Lcom/baidu/trace/b/g;->f:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    return p0
.end method

.method public static a(Ljava/util/List;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;)Z"
    }
  .end annotation
  .registers 11
    const/4 v0, 0
    if-eqz p0, :L11
    if-nez p1, :L0
    goto :L11
  :L0
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v2
    add-int v3, v1, v2
    if-eqz v1, :L11
    if-nez v2, :L1
    goto :L11
  :L1
    move v4, v0
    move v5, v4
  :L2
    if-ge v4, v1, :L7
    invoke-interface { p0, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Landroid/net/wifi/ScanResult;
    iget-object v6, v6, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;
    if-nez v6, :L3
    goto :L6
  :L3
    move v7, v0
  :L4
    if-ge v7, v2, :L6
    invoke-interface { p1, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Landroid/net/wifi/ScanResult;
    iget-object v8, v8, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;
    invoke-virtual { v6, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L5
    add-int/lit8 v5, v5, 1
    goto :L6
  :L5
    add-int/lit8 v7, v7, 1
    goto :L4
  :L6
    add-int/lit8 v4, v4, 1
    goto :L2
  :L7
    const/4 p0, 1
    shl-int/lit8 p1, v5, 1
    int-to-float v4, v3
    const/high16 v5, 16128
    mul-float/2addr v4, v5
    float-to-int v4, v4
    const/4 v5, 5
    if-le v1, v5, :L10
    if-gt v2, v5, :L8
    goto :L10
  :L8
    if-le p1, v4, :L9
    return p0
  :L9
    return v0
  :L10
    if-ne p1, v3, :L11
    return p0
  :L11
    return v0
.end method

.method public static b()J
  .registers 4
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    const-wide/16 v2, 1000
    div-long/2addr v0, v2
    return-wide v0
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 1
  :L0
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/b/g;->c:Ljava/lang/String;
  :L1
    sget-object p0, Lcom/baidu/trace/b/g;->c:Ljava/lang/String;
    return-object p0
.end method

.method public static b(Ljava/lang/String;)Z
  .registers 2
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return p0
  :L0
    sget-object v0, Lcom/baidu/trace/b/g;->e:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result p0
    return p0
.end method

.method public static c(Ljava/lang/String;)J
  .catch Ljava/text/ParseException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
    sget-object v0, Lcom/baidu/trace/b/g;->g:Ljava/text/SimpleDateFormat;
    invoke-virtual { v0, p0 }, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/util/Date;->getTime()J
    move-result-wide v0
    const-wide/16 v2, 1000
    div-long/2addr v0, v2
  :L1
    return-wide v0
  :L2
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public static c()Ljava/lang/String;
  .registers 1
    const-string v0, ""
    return-object v0
.end method

.method public static c(Landroid/content/Context;)Z
  .registers 3
    sget-object v0, Lcom/baidu/trace/b/g;->j:Landroid/net/wifi/WifiManager;
    if-nez v0, :L0
    const-string/jumbo v0, "wifi"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/net/wifi/WifiManager;
    sput-object p0, Lcom/baidu/trace/b/g;->j:Landroid/net/wifi/WifiManager;
  :L0
    sget-object p0, Lcom/baidu/trace/b/g;->j:Landroid/net/wifi/WifiManager;
    invoke-virtual { p0 }, Landroid/net/wifi/WifiManager;->startScan()Z
    sget-object p0, Lcom/baidu/trace/b/g;->j:Landroid/net/wifi/WifiManager;
    invoke-virtual { p0 }, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/b/g;->h:Ljava/util/List;
    sget-object p0, Lcom/baidu/trace/b/g;->i:Ljava/util/List;
    const/4 v0, 0
    if-eqz p0, :L2
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result p0
    if-nez p0, :L1
    goto :L2
  :L1
    sget-object p0, Lcom/baidu/trace/b/g;->h:Ljava/util/List;
    sget-object v1, Lcom/baidu/trace/b/g;->i:Ljava/util/List;
    invoke-static { p0, v1 }, Lcom/baidu/trace/b/g;->a(Ljava/util/List;Ljava/util/List;)Z
    move-result p0
    if-eqz p0, :L2
    const/4 p0, 1
    return p0
  :L2
    sget-object p0, Lcom/baidu/trace/b/g;->h:Ljava/util/List;
    sput-object p0, Lcom/baidu/trace/b/g;->i:Ljava/util/List;
    return v0
.end method

.method public static d()Ljava/lang/String;
  .registers 3
    invoke-static { }, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;
    move-result-object v0
    new-instance v1, Ljava/text/SimpleDateFormat;
    const-string/jumbo v2, "yyyy-MM-dd HH:mm:ss"
    invoke-direct { v1, v2 }, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/util/Calendar;->getTime()Ljava/util/Date;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static d(Landroid/content/Context;)Z
  .registers 2
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static e(Landroid/content/Context;)Z
  .registers 5
    const-string v0, "android.permission.ACCESS_WIFI_STATE"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
    const-string v3, "android.permission.CHANGE_WIFI_STATE"
    invoke-virtual { p0, v3 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L2
    move p0, v1
    goto :L3
  :L2
    move p0, v2
  :L3
    if-eqz v0, :L5
    if-nez p0, :L4
    goto :L5
  :L4
    return v1
  :L5
    return v2
.end method

.method public static f(Landroid/content/Context;)Z
  .registers 5
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"
    invoke-virtual { p0, v3 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    move-result p0
    if-nez p0, :L2
    move p0, v1
    goto :L3
  :L2
    move p0, v2
  :L3
    if-eqz v0, :L5
    if-nez p0, :L4
    goto :L5
  :L4
    return v1
  :L5
    return v2
.end method
