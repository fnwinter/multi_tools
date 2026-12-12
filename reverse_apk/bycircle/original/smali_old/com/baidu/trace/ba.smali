.class final Lcom/baidu/trace/ba;
.super Lcom/baidu/trace/api/entity/OnEntityListener;

.field private synthetic a:Lcom/baidu/trace/az;

.method constructor <init>(Lcom/baidu/trace/az;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/ba;->a:Lcom/baidu/trace/az;
    invoke-direct { p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;-><init>()V
    return-void
.end method

.method public final onReceiveLocation(Lcom/baidu/trace/model/TraceLocation;)V
  .registers 10
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getStatus()I
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getLongitude()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    const-wide v2, 4591870180066957722L
    cmpg-double v0, v0, v2
    if-ltz v0, :L4
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getLatitude()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    cmpg-double v0, v0, v2
    if-ltz v0, :L4
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getRadius()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    cmpg-double v0, v0, v2
    if-gez v0, :L1
    goto :L4
  :L1
    new-instance v2, Lcom/baidu/trace/model/LatLng;
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getLatitude()D
    move-result-wide v0
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getLongitude()D
    move-result-wide v3
    invoke-direct { v2, v0, v1, v3, v4 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getTime()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/trace/b/g;->c(Ljava/lang/String;)J
    move-result-wide v0
    const-wide/16 v3, 0
    cmp-long v3, v0, v3
    if-lez v3, :L2
    goto :L3
  :L2
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide v0
  :L3
    move-wide v3, v0
    iget-object v1, p0, Lcom/baidu/trace/ba;->a:Lcom/baidu/trace/az;
    sget-object v5, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { p1 }, Lcom/baidu/trace/model/TraceLocation;->getRadius()D
    move-result-wide v6
    invoke-static/range { v1 .. v7 }, Lcom/baidu/trace/az;->\u002d$$Nest$ma(Lcom/baidu/trace/az;Lcom/baidu/trace/model/LatLng;JLcom/baidu/trace/model/CoordType;D)V
  :L4
    return-void
.end method
