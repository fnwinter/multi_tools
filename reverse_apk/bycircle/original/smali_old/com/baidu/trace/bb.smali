.class final Lcom/baidu/trace/bb;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Lcom/baidu/trace/am;

.field private synthetic b:J

.field private synthetic c:Lcom/baidu/trace/az;

.method constructor <init>(Lcom/baidu/trace/az;Lcom/baidu/trace/am;J)V
  .registers 5
    iput-object p1, p0, Lcom/baidu/trace/bb;->c:Lcom/baidu/trace/az;
    iput-object p2, p0, Lcom/baidu/trace/bb;->a:Lcom/baidu/trace/am;
    iput-wide p3, p0, Lcom/baidu/trace/bb;->b:J
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 9
    new-instance v1, Lcom/baidu/trace/model/LatLng;
    iget-object v0, p0, Lcom/baidu/trace/bb;->a:Lcom/baidu/trace/am;
    iget v0, v0, Lcom/baidu/trace/am;->i:I
    int-to-double v2, v0
    const-wide v4, 4693401172847886336L
    div-double/2addr v2, v4
    iget-object v0, p0, Lcom/baidu/trace/bb;->a:Lcom/baidu/trace/am;
    iget v0, v0, Lcom/baidu/trace/am;->h:I
    int-to-double v6, v0
    div-double/2addr v6, v4
    invoke-direct { v1, v2, v3, v6, v7 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    iget-object v0, p0, Lcom/baidu/trace/bb;->c:Lcom/baidu/trace/az;
    iget-wide v2, p0, Lcom/baidu/trace/bb;->b:J
    sget-object v4, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
    iget-object v5, p0, Lcom/baidu/trace/bb;->a:Lcom/baidu/trace/am;
    iget-short v5, v5, Lcom/baidu/trace/am;->d:S
    int-to-double v5, v5
    invoke-static/range { v0 .. v6 }, Lcom/baidu/trace/az;->\u002d$$Nest$ma(Lcom/baidu/trace/az;Lcom/baidu/trace/model/LatLng;JLcom/baidu/trace/model/CoordType;D)V
    return-void
.end method
