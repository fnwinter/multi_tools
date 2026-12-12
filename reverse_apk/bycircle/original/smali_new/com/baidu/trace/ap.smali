.class public final Lcom/baidu/trace/ap;
.super Ljava/lang/Object;
.implements Landroid/location/LocationListener;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/ap$a;
  }
.end annotation

.field protected static a:I = -1

.field private b:Landroid/location/LocationManager;

.field private c:Landroid/location/Location;

.field private d:I

.field private e:F

.field private f:I

.field private g:J

.field private h:Landroid/content/Context;

.field private i:Lcom/baidu/trace/ap$a;

.field private j:Landroid/location/GnssStatus$Callback;

.field private final k:Landroid/location/GpsStatus$Listener;

.method static bridge synthetic \u002d$$Nest$fgetb(Lcom/baidu/trace/ap;)Landroid/location/LocationManager;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetd(Lcom/baidu/trace/ap;)I
  .registers 1
    iget p0, p0, Lcom/baidu/trace/ap;->d:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fputd(Lcom/baidu/trace/ap;I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/ap;->d:I
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$ma(Lcom/baidu/trace/ap;ILandroid/location/GpsStatus;)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/ap;->a(ILandroid/location/GpsStatus;)V
    return-void
.end method

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .catch Ljava/lang/SecurityException; { :L0 .. :L1 } :L10
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L9
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L4
  .catch Ljava/lang/SecurityException; { :L2 .. :L3 } :L10
  .catch Ljava/lang/SecurityException; { :L4 .. :L5 } :L10
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L9
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L10
  .catch Ljava/lang/SecurityException; { :L5 .. :L6 } :L10
  .catch Ljava/lang/SecurityException; { :L7 .. :L8 } :L10
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L9
  .registers 5
    const-string v0, "gps"
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/trace/ap;->d:I
    const/high16 v2, 16672
    iput v2, p0, Lcom/baidu/trace/ap;->e:F
    iput v1, p0, Lcom/baidu/trace/ap;->f:I
    const-wide/16 v1, 0
    iput-wide v1, p0, Lcom/baidu/trace/ap;->g:J
    new-instance v1, Lcom/baidu/trace/aq;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/aq;-><init>(Lcom/baidu/trace/ap;)V
    iput-object v1, p0, Lcom/baidu/trace/ap;->j:Landroid/location/GnssStatus$Callback;
    new-instance v1, Lcom/baidu/trace/ar;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/ar;-><init>(Lcom/baidu/trace/ap;)V
    iput-object v1, p0, Lcom/baidu/trace/ap;->k:Landroid/location/GpsStatus$Listener;
    iput-object p1, p0, Lcom/baidu/trace/ap;->h:Landroid/content/Context;
    const/4 v1, 0
  :L0
    const-string v2, "location"
    invoke-virtual { p1, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/location/LocationManager;
    iput-object p1, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    if-eqz p1, :L7
    invoke-virtual { p1 }, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L7
    iget-object p1, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    invoke-virtual { p1 }, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1, v0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
  :L1
    if-nez p1, :L2
    goto :L7
  :L2
    iget-object p1, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    iget-object v2, p0, Lcom/baidu/trace/ap;->j:Landroid/location/GnssStatus$Callback;
    invoke-virtual { p1, v2 }, Landroid/location/LocationManager;->registerGnssStatusCallback(Landroid/location/GnssStatus$Callback;)Z
  :L3
    goto :L5
  :L4
    iget-object p1, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    iget-object v2, p0, Lcom/baidu/trace/ap;->j:Landroid/location/GnssStatus$Callback;
    invoke-virtual { p1, v2 }, Landroid/location/LocationManager;->unregisterGnssStatusCallback(Landroid/location/GnssStatus$Callback;)V
  :L5
    iget-object p1, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    const-string v1, "force_xtra_injection"
    new-instance v2, Landroid/os/Bundle;
    invoke-direct { v2 }, Landroid/os/Bundle;-><init>()V
    invoke-virtual { p1, v0, v1, v2 }, Landroid/location/LocationManager;->sendExtraCommand(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z
  :L6
    goto :L10
  :L7
    iput-object v1, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
  :L8
    goto :L10
  :L9
    iput-object v1, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
  :L10
    new-instance p1, Lcom/baidu/trace/ap$a;
    invoke-direct { p1, p0 }, Lcom/baidu/trace/ap$a;-><init>(Lcom/baidu/trace/ap;)V
    iput-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    return-void
.end method

.method private a(ILandroid/location/GpsStatus;)V
  .registers 5
    if-eqz p2, :L2
    const/4 v0, 4
    if-ne p1, v0, :L2
    invoke-virtual { p2 }, Landroid/location/GpsStatus;->getMaxSatellites()I
    move-result p1
    invoke-virtual { p2 }, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;
    move-result-object p2
    invoke-interface { p2 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p2
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/ap;->d:I
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    if-gt v0, p1, :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/location/GpsSatellite;
    invoke-virtual { v1 }, Landroid/location/GpsSatellite;->usedInFix()Z
    move-result v1
    if-eqz v1, :L1
    iget v1, p0, Lcom/baidu/trace/ap;->d:I
    add-int/lit8 v1, v1, 1
    iput v1, p0, Lcom/baidu/trace/ap;->d:I
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return-void
.end method

.method protected final a()F
  .registers 2
    iget v0, p0, Lcom/baidu/trace/ap;->e:F
    return v0
.end method

.method protected final a(F)V
  .registers 4
    const/4 v0, 0
    cmpg-float v1, p1, v0
    if-gez v1, :L0
    move p1, v0
  :L0
    iput p1, p0, Lcom/baidu/trace/ap;->e:F
    return-void
.end method

.method protected final a(ILjava/lang/String;)V
  .registers 5
    sput p1, Lcom/baidu/trace/ap;->a:I
    new-instance v0, Landroid/content/Intent;
    const-string v1, "com.baidu.trace.action.GPS_STATUS"
    invoke-direct { v0, v1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v1, "statusCode"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    const-string p1, "statusMessage"
    invoke-virtual { v0, p1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    iget-object p1, p0, Lcom/baidu/trace/ap;->h:Landroid/content/Context;
    invoke-virtual { p1, v0 }, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    return-void
.end method

.method protected final a(Lcom/baidu/trace/am;I)V
  .registers 10
    iget-object v0, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L4
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v3
    iget-wide v5, p0, Lcom/baidu/trace/ap;->g:J
    sub-long/2addr v3, v5
    int-to-long v5, p2
    cmp-long p2, v3, v5
    if-gez p2, :L4
    iget p2, p0, Lcom/baidu/trace/ap;->d:I
    if-eqz p2, :L0
    goto :L1
  :L0
    move p2, v2
  :L1
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Integer;->byteValue()B
    move-result p2
    iput-byte p2, p1, Lcom/baidu/trace/am;->c:B
    iget-object p2, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget p2, p2, Lcom/baidu/trace/ap$a;->b:I
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Integer;->shortValue()S
    move-result p2
    iput-short p2, p1, Lcom/baidu/trace/am;->d:S
    iget-object p2, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget p2, p2, Lcom/baidu/trace/ap$a;->e:I
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Integer;->shortValue()S
    move-result p2
    iput-short p2, p1, Lcom/baidu/trace/am;->g:S
    iget-object p2, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget p2, p2, Lcom/baidu/trace/ap$a;->c:I
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Integer;->byteValue()B
    move-result p2
    iput-byte p2, p1, Lcom/baidu/trace/am;->e:B
    iget-object p2, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget p2, p2, Lcom/baidu/trace/ap$a;->g:I
    iput p2, p1, Lcom/baidu/trace/am;->i:I
    iget-object p2, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget p2, p2, Lcom/baidu/trace/ap$a;->f:I
    iput p2, p1, Lcom/baidu/trace/am;->h:I
    iget-object p2, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget p2, p2, Lcom/baidu/trace/ap$a;->d:I
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Integer;->shortValue()S
    move-result p2
    iput-short p2, p1, Lcom/baidu/trace/am;->f:S
    iget-byte p2, p1, Lcom/baidu/trace/am;->c:B
    if-lez p2, :L2
    iget p2, p1, Lcom/baidu/trace/am;->i:I
    if-eqz p2, :L2
    iget p2, p1, Lcom/baidu/trace/am;->h:I
    if-eqz p2, :L2
    goto :L3
  :L2
    move v2, v1
  :L3
    iput-boolean v2, p1, Lcom/baidu/trace/am;->a:Z
    iget-object p2, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-wide v2, p2, Lcom/baidu/trace/ap$a;->a:J
    iput-wide v2, p1, Lcom/baidu/trace/am;->b:J
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-wide p1, p1, Lcom/baidu/trace/ap$a;->a:J
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "G-GPS local time is: "
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1, p2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    sget p1, Lcom/baidu/trace/ap;->a:I
    if-eqz p1, :L5
    const-string/jumbo p1, "\u5df2\u901a\u8fc7GPS\u5b9a\u4f4d"
    invoke-virtual { p0, v1, p1 }, Lcom/baidu/trace/ap;->a(ILjava/lang/String;)V
    return-void
  :L4
    iput-boolean v1, p1, Lcom/baidu/trace/am;->a:Z
    sget p1, Lcom/baidu/trace/ap;->a:I
    if-eq v2, p1, :L5
    const-string/jumbo p1, "\u6b63\u5728\u641c\u7d22GPS"
    invoke-virtual { p0, v2, p1 }, Lcom/baidu/trace/ap;->a(ILjava/lang/String;)V
  :L5
    return-void
.end method

.method protected final a(I)Z
  .catch Ljava/lang/Exception; { :L2 .. :L6 } :L12
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L8
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L12
  .catch Ljava/lang/Exception; { :L10 .. :L11 } :L13
  .registers 10
    iget-object v0, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    const-string v2, "gps"
    invoke-virtual { v0, v2 }, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
    sget p1, Lcom/baidu/trace/ap;->a:I
    const/4 v0, 2
    if-eq v0, p1, :L1
    const-string/jumbo p1, "\u5df2\u5173\u95edGPS"
    invoke-virtual { p0, v0, p1 }, Lcom/baidu/trace/ap;->a(ILjava/lang/String;)V
  :L1
    return v1
  :L2
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    if-nez v0, :L5
    iget-object v0, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    invoke-virtual { v0, v2 }, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;
    move-result-object v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    invoke-virtual { v0, v2 }, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;
    move-result-object v0
    goto :L4
  :L3
    new-instance v0, Landroid/location/Location;
    invoke-direct { v0, v2 }, Landroid/location/Location;-><init>(Ljava/lang/String;)V
  :L4
    iput-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
  :L5
    iget v0, p0, Lcom/baidu/trace/ap;->f:I
  :L6
    if-eq p1, v0, :L12
  :L7
    iget-object v0, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    invoke-virtual { v0, p0 }, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
  :L8
    iget-object v2, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getProvider()Ljava/lang/String;
    move-result-object v3
    int-to-long v4, p1
    iget v6, p0, Lcom/baidu/trace/ap;->e:F
  :L9
    move-object v7, p0
  :L10
    invoke-virtual/range { v2 .. v7 }, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    iput p1, v7, Lcom/baidu/trace/ap;->f:I
  :L11
    goto :L13
  :L12
    move-object v7, p0
  :L13
    iget-object p1, v7, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    const/4 v0, 1
    if-eqz p1, :L14
    return v0
  :L14
    sget p1, Lcom/baidu/trace/ap;->a:I
    if-eq v0, p1, :L15
    const-string/jumbo p1, "\u6b63\u5728\u641c\u7d22GPS"
    invoke-virtual { p0, v0, p1 }, Lcom/baidu/trace/ap;->a(ILjava/lang/String;)V
  :L15
    return v1
.end method

.method protected final b()V
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/ap;->b:Landroid/location/LocationManager;
    if-eqz v0, :L0
    invoke-virtual { v0, p0 }, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V
  :L0
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/ap;->f:I
    const/4 v0, -1
    sput v0, Lcom/baidu/trace/ap;->a:I
    return-void
.end method

.method public final onLocationChanged(Landroid/location/Location;)V
  .registers 11
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/baidu/trace/ap;->g:J
    if-eqz p1, :L21
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    if-nez v0, :L0
    goto/16 :L19
  :L0
    invoke-virtual { p1 }, Landroid/location/Location;->getTime()J
    move-result-wide v1
    invoke-virtual { v0 }, Landroid/location/Location;->getTime()J
    move-result-wide v3
    sub-long/2addr v1, v3
    const-wide/32 v3, 120000
    cmp-long v3, v1, v3
    const/4 v4, 1
    const/4 v5, 0
    if-lez v3, :L1
    move v3, v4
    goto :L2
  :L1
    move v3, v5
  :L2
    const-wide/32 v6, -120000
    cmp-long v6, v1, v6
    if-gez v6, :L3
    move v6, v4
    goto :L4
  :L3
    move v6, v5
  :L4
    const-wide/16 v7, 0
    cmp-long v1, v1, v7
    if-lez v1, :L5
    move v1, v4
    goto :L6
  :L5
    move v1, v5
  :L6
    if-eqz v3, :L7
    goto :L19
  :L7
    if-nez v6, :L21
    invoke-virtual { p1 }, Landroid/location/Location;->getAccuracy()F
    move-result v2
    invoke-virtual { v0 }, Landroid/location/Location;->getAccuracy()F
    move-result v3
    sub-float/2addr v2, v3
    float-to-int v2, v2
    if-lez v2, :L8
    move v3, v4
    goto :L9
  :L8
    move v3, v5
  :L9
    if-gez v2, :L10
    move v6, v4
    goto :L11
  :L10
    move v6, v5
  :L11
    const/16 v7, 200
    if-le v2, v7, :L12
    move v2, v4
    goto :L13
  :L12
    move v2, v5
  :L13
    invoke-virtual { p1 }, Landroid/location/Location;->getProvider()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Landroid/location/Location;->getProvider()Ljava/lang/String;
    move-result-object v0
    if-nez v7, :L15
    if-nez v0, :L14
    goto :L16
  :L14
    move v4, v5
    goto :L16
  :L15
    invoke-virtual { v7, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
  :L16
    if-eqz v6, :L17
    goto :L19
  :L17
    if-eqz v1, :L18
    if-nez v3, :L18
    goto :L19
  :L18
    if-eqz v1, :L21
    if-nez v2, :L21
    if-eqz v4, :L21
  :L19
    iput-object p1, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    if-nez p1, :L20
    new-instance p1, Lcom/baidu/trace/ap$a;
    invoke-direct { p1, p0 }, Lcom/baidu/trace/ap$a;-><init>(Lcom/baidu/trace/ap;)V
    iput-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
  :L20
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getTime()J
    move-result-wide v0
    iput-wide v0, p1, Lcom/baidu/trace/ap$a;->a:J
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getAccuracy()F
    move-result v0
    float-to-int v0, v0
    iput v0, p1, Lcom/baidu/trace/ap$a;->b:I
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getBearing()F
    move-result v0
    const/high16 v1, 16384
    div-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p1, Lcom/baidu/trace/ap$a;->c:I
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getSpeed()F
    move-result v0
    const/high16 v1, 17332
    mul-float/2addr v0, v1
    float-to-int v0, v0
    iput v0, p1, Lcom/baidu/trace/ap$a;->d:I
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getAltitude()D
    move-result-wide v0
    double-to-int v0, v0
    iput v0, p1, Lcom/baidu/trace/ap$a;->e:I
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getLongitude()D
    move-result-wide v0
    const-wide v2, 4693401172847886336L
    mul-double/2addr v0, v2
    double-to-int v0, v0
    iput v0, p1, Lcom/baidu/trace/ap$a;->f:I
    iget-object p1, p0, Lcom/baidu/trace/ap;->i:Lcom/baidu/trace/ap$a;
    iget-object v0, p0, Lcom/baidu/trace/ap;->c:Landroid/location/Location;
    invoke-virtual { v0 }, Landroid/location/Location;->getLatitude()D
    move-result-wide v0
    mul-double/2addr v0, v2
    double-to-int v0, v0
    iput v0, p1, Lcom/baidu/trace/ap$a;->g:I
  :L21
    return-void
.end method

.method public final onProviderDisabled(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method public final onProviderEnabled(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method public final onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
  .registers 4
    return-void
.end method
