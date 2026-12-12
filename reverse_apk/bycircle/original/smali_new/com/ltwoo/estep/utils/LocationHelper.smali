.class public final Lcom/ltwoo/estep/utils/LocationHelper;
.super Ljava/lang/Object;
.source "LocationHelper.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J$\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u00052\u0014\u0010\u000f\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0011\u0012\u0004\u0012\u00020\r0\u0010R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0012"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/LocationHelper;",
    "",
    "<init>",
    "()V",
    "appContext",
    "Landroid/content/Context;",
    "locationManager",
    "Landroid/location/LocationManager;",
    "getLocationManager",
    "()Landroid/location/LocationManager;",
    "locationManager$delegate",
    "Lkotlin/Lazy;",
    "getLocation",
    "",
    "context",
    "callback",
    "Lkotlin/Function1;",
    "Landroid/location/Location;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/utils/LocationHelper;

.field private static appContext:Landroid/content/Context;

.field private final static locationManager$delegate:Lkotlin/Lazy;

.method public static synthetic $r8$lambda$pv69VERiD845GgsPQGS1ceX3SCU()Landroid/location/LocationManager;
  .registers 1
    invoke-static { }, Lcom/ltwoo/estep/utils/LocationHelper;->locationManager_delegate$lambda$0()Landroid/location/LocationManager;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/utils/LocationHelper;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/LocationHelper;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/utils/LocationHelper;->INSTANCE:Lcom/ltwoo/estep/utils/LocationHelper;
  .line 15
    new-instance v0, Lcom/ltwoo/estep/utils/LocationHelper$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/LocationHelper$$ExternalSyntheticLambda0;-><init>()V
    invoke-static { v0 }, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/utils/LocationHelper;->locationManager$delegate:Lkotlin/Lazy;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static synthetic access$getLocationManager(Lcom/ltwoo/estep/utils/LocationHelper;)Landroid/location/LocationManager;
  .registers 1
  .line 12
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/LocationHelper;->getLocationManager()Landroid/location/LocationManager;
    move-result-object p0
    return-object p0
.end method

.method private final getLocationManager()Landroid/location/LocationManager;
  .registers 2
  .line 15
    sget-object v0, Lcom/ltwoo/estep/utils/LocationHelper;->locationManager$delegate:Lkotlin/Lazy;
    invoke-interface { v0 }, Lkotlin/Lazy;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/location/LocationManager;
    return-object v0
.end method

.method private final static locationManager_delegate$lambda$0()Landroid/location/LocationManager;
  .registers 2
  .line 16
    sget-object v0, Lcom/ltwoo/estep/utils/LocationHelper;->appContext:Landroid/content/Context;
    if-nez v0, :L0
    const-string v0, "appContext"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    const-string v1, "location"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type android.location.LocationManager"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Landroid/location/LocationManager;
    return-object v0
.end method

.method public final getLocation(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Landroid/location/Location;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L5 .. :L9 } :L10
  .registers 13
    const-string v0, "network"
    const-string v1, "context"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v1, "callback"
    invoke-static { p2, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 20
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    const-string v1, "getApplicationContext(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sput-object p1, Lcom/ltwoo/estep/utils/LocationHelper;->appContext:Landroid/content/Context;
    const/4 v1, 0
    if-nez p1, :L0
  .line 22
    invoke-interface { p2, v1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
  :L0
  .line 27
    const-string v2, "appContext"
    if-nez p1, :L1
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, v1
  :L1
  .line 28
    const-string v3, "android.permission.ACCESS_FINE_LOCATION"
  .line 26
    invoke-static { p1, v3 }, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result p1
    if-eqz p1, :L3
  .line 30
    sget-object p1, Lcom/ltwoo/estep/utils/LocationHelper;->appContext:Landroid/content/Context;
    if-nez p1, :L2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, v1
  :L2
  .line 31
    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"
  .line 29
    invoke-static { p1, v2 }, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result p1
    if-eqz p1, :L3
  .line 34
    invoke-interface { p2, v1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
  :L3
  .line 39
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/LocationHelper;->getLocationManager()Landroid/location/LocationManager;
    move-result-object p1
    const-string v2, "gps"
    invoke-virtual { p1, v2 }, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;
    move-result-object p1
    if-eqz p1, :L4
  .line 41
    invoke-interface { p2, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
  :L4
  .line 45
    new-instance p1, Lcom/ltwoo/estep/utils/LocationHelper$getLocation$listener$1;
    invoke-direct { p1, p2 }, Lcom/ltwoo/estep/utils/LocationHelper$getLocation$listener$1;-><init>(Lkotlin/jvm/functions/Function1;)V
  :L5
  .line 63
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/LocationHelper;->getLocationManager()Landroid/location/LocationManager;
    move-result-object v3
    invoke-virtual { v3, v2 }, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L6
    move-object v4, v2
    goto :L7
  :L6
  .line 64
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/LocationHelper;->getLocationManager()Landroid/location/LocationManager;
    move-result-object v2
    invoke-virtual { v2, v0 }, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L8
    move-object v4, v0
  :L7
  .line 72
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/LocationHelper;->getLocationManager()Landroid/location/LocationManager;
    move-result-object v3
    move-object v8, p1
    check-cast v8, Landroid/location/LocationListener;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v9
    const-wide/16 v5, 0
    const/4 v7, 0
    invoke-virtual/range { v3 .. v9 }, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V
    return-void
  :L8
  .line 66
    invoke-interface { p2, v1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    return-void
  :L10
  .line 74
    invoke-interface { p2, v1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
