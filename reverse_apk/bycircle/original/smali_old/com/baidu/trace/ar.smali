.class final Lcom/baidu/trace/ar;
.super Ljava/lang/Object;
.implements Landroid/location/GpsStatus$Listener;

.field private synthetic a:Lcom/baidu/trace/ap;

.method constructor <init>(Lcom/baidu/trace/ap;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/ar;->a:Lcom/baidu/trace/ap;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final onGpsStatusChanged(I)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ar;->a:Lcom/baidu/trace/ap;
    invoke-static { v0 }, Lcom/baidu/trace/ap;->\u002d$$Nest$fgetb(Lcom/baidu/trace/ap;)Landroid/location/LocationManager;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/location/LocationManager;->getGpsStatus(Landroid/location/GpsStatus;)Landroid/location/GpsStatus;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/trace/ar;->a:Lcom/baidu/trace/ap;
    invoke-static { v1, p1, v0 }, Lcom/baidu/trace/ap;->\u002d$$Nest$ma(Lcom/baidu/trace/ap;ILandroid/location/GpsStatus;)V
  :L1
    return-void
  :L2
    iget-object p1, p0, Lcom/baidu/trace/ar;->a:Lcom/baidu/trace/ap;
    const/4 v0, 1
    invoke-static { p1, v0 }, Lcom/baidu/trace/ap;->\u002d$$Nest$fputd(Lcom/baidu/trace/ap;I)V
    return-void
.end method
