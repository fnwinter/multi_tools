.class final Lcom/baidu/trace/aq;
.super Landroid/location/GnssStatus$Callback;

.field private synthetic a:Lcom/baidu/trace/ap;

.method constructor <init>(Lcom/baidu/trace/ap;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/aq;->a:Lcom/baidu/trace/ap;
    invoke-direct { p0 }, Landroid/location/GnssStatus$Callback;-><init>()V
    return-void
.end method

.method public final onFirstFix(I)V
  .registers 2
    invoke-super { p0, p1 }, Landroid/location/GnssStatus$Callback;->onFirstFix(I)V
    return-void
.end method

.method public final onSatelliteStatusChanged(Landroid/location/GnssStatus;)V
  .registers 6
    invoke-super { p0, p1 }, Landroid/location/GnssStatus$Callback;->onSatelliteStatusChanged(Landroid/location/GnssStatus;)V
    if-nez p1, :L0
    return-void
  :L0
    invoke-virtual { p1 }, Landroid/location/GnssStatus;->getSatelliteCount()I
    move-result v0
    iget-object v1, p0, Lcom/baidu/trace/aq;->a:Lcom/baidu/trace/ap;
    const/4 v2, 0
    invoke-static { v1, v2 }, Lcom/baidu/trace/ap;->\u002d$$Nest$fputd(Lcom/baidu/trace/ap;I)V
  :L1
    if-ge v2, v0, :L3
    invoke-virtual { p1, v2 }, Landroid/location/GnssStatus;->usedInFix(I)Z
    move-result v1
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/baidu/trace/aq;->a:Lcom/baidu/trace/ap;
    invoke-static { v1 }, Lcom/baidu/trace/ap;->\u002d$$Nest$fgetd(Lcom/baidu/trace/ap;)I
    move-result v3
    add-int/lit8 v3, v3, 1
    invoke-static { v1, v3 }, Lcom/baidu/trace/ap;->\u002d$$Nest$fputd(Lcom/baidu/trace/ap;I)V
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    return-void
.end method

.method public final onStarted()V
  .registers 1
    invoke-super { p0 }, Landroid/location/GnssStatus$Callback;->onStarted()V
    return-void
.end method

.method public final onStopped()V
  .registers 1
    invoke-super { p0 }, Landroid/location/GnssStatus$Callback;->onStopped()V
    return-void
.end method
