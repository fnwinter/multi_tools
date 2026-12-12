.class public Lcom/baidu/trace/api/analysis/StayPoint;
.super Lcom/baidu/trace/model/Point;

.field private h:J

.field private i:J

.field private j:I

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(JJILcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
  .registers 8
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/StayPoint;->h:J
    iput-wide p3, p0, Lcom/baidu/trace/api/analysis/StayPoint;->i:J
    iput p5, p0, Lcom/baidu/trace/api/analysis/StayPoint;->j:I
    iput-object p6, p0, Lcom/baidu/trace/api/analysis/StayPoint;->a:Lcom/baidu/trace/model/LatLng;
    iput-object p7, p0, Lcom/baidu/trace/api/analysis/StayPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public getDuration()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/StayPoint;->j:I
    return v0
.end method

.method public getEndTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/StayPoint;->i:J
    return-wide v0
.end method

.method public getLocation()Lcom/baidu/trace/model/LatLng;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/StayPoint;->a:Lcom/baidu/trace/model/LatLng;
    return-object v0
.end method

.method public getStartTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/StayPoint;->h:J
    return-wide v0
.end method

.method public setDuration(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPoint;->j:I
    return-void
.end method

.method public setEndTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/StayPoint;->i:J
    return-void
.end method

.method public setLocation(Lcom/baidu/trace/model/LatLng;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StayPoint;->a:Lcom/baidu/trace/model/LatLng;
    return-void
.end method

.method public setStartTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/StayPoint;->h:J
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 10
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/StayPoint;->h:J
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/StayPoint;->i:J
    iget v4, p0, Lcom/baidu/trace/api/analysis/StayPoint;->j:I
    iget-object v5, p0, Lcom/baidu/trace/api/analysis/StayPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v6, p0, Lcom/baidu/trace/api/analysis/StayPoint;->b:Lcom/baidu/trace/model/CoordType;
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "StayPoint [startTime="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", endTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", duration="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", location="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", coordType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
