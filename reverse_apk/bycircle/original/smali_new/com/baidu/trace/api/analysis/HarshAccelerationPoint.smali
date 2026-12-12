.class public Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
.super Lcom/baidu/trace/model/Point;

.field private h:D

.field private i:D

.field private j:D

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JDDD)V
  .registers 11
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->a:Lcom/baidu/trace/model/LatLng;
    iput-object p2, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->b:Lcom/baidu/trace/model/CoordType;
    iput-wide p3, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->d:J
    iput-wide p5, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->h:D
    iput-wide p7, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->i:D
    iput-wide p9, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->j:D
    return-void
.end method

.method public getAcceleration()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->h:D
    return-wide v0
.end method

.method public getEndSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->j:D
    return-wide v0
.end method

.method public getInitialSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->i:D
    return-wide v0
.end method

.method public setAcceleration(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->h:D
    return-void
.end method

.method public setEndSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->j:D
    return-void
.end method

.method public setInitialSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->i:D
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 13
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v1, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->d:J
    iget-wide v4, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->h:D
    iget-wide v6, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->i:D
    iget-wide v8, p0, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->j:D
    new-instance v10, Ljava/lang/StringBuilder;
    const-string v11, "HarshAccelerationPoint [location="
    invoke-direct { v10, v11 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v10, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v10, ", coordType="
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", acceleration="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", initialSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", endSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
