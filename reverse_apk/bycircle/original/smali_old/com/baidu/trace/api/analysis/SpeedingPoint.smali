.class public Lcom/baidu/trace/api/analysis/SpeedingPoint;
.super Lcom/baidu/trace/model/Point;

.field private h:D

.field private i:D

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JDD)V
  .registers 9
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->a:Lcom/baidu/trace/model/LatLng;
    iput-object p2, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->b:Lcom/baidu/trace/model/CoordType;
    iput-wide p3, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->d:J
    iput-wide p5, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->h:D
    iput-wide p7, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->i:D
    return-void
.end method

.method public getActualSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->h:D
    return-wide v0
.end method

.method public getLimitSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->i:D
    return-wide v0
.end method

.method public setActualSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->h:D
    return-void
.end method

.method public setLimitSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->i:D
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 11
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v1, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->d:J
    iget-wide v4, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->h:D
    iget-wide v6, p0, Lcom/baidu/trace/api/analysis/SpeedingPoint;->i:D
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "SpeedingPoint [location="
    invoke-direct { v8, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, ", coordType="
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", actualSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", limitSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
