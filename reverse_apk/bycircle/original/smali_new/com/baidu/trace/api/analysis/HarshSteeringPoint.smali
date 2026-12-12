.class public Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
.super Lcom/baidu/trace/model/Point;

.field private h:D

.field private i:Lcom/baidu/trace/api/analysis/TurnType;

.field private j:D

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JDLcom/baidu/trace/api/analysis/TurnType;D)V
  .registers 10
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->a:Lcom/baidu/trace/model/LatLng;
    iput-object p2, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->b:Lcom/baidu/trace/model/CoordType;
    iput-wide p3, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->d:J
    iput-wide p5, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->h:D
    iput-object p7, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->i:Lcom/baidu/trace/api/analysis/TurnType;
    iput-wide p8, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->j:D
    return-void
.end method

.method public getCentripetalAcceleration()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->h:D
    return-wide v0
.end method

.method public getTurnSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->j:D
    return-wide v0
.end method

.method public getTurnType()Lcom/baidu/trace/api/analysis/TurnType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->i:Lcom/baidu/trace/api/analysis/TurnType;
    return-object v0
.end method

.method public setCentripetalAcceleration(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->h:D
    return-void
.end method

.method public setTurnSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->j:D
    return-void
.end method

.method public setTurnType(Lcom/baidu/trace/api/analysis/TurnType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->i:Lcom/baidu/trace/api/analysis/TurnType;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 12
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v1, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->d:J
    iget-wide v4, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->h:D
    iget-object v6, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->i:Lcom/baidu/trace/api/analysis/TurnType;
    iget-wide v7, p0, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->j:D
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v10, "HarshSteeringPoint [location="
    invoke-direct { v9, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v9, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v9, ", coordType="
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", centripetalAcceleration="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", turnType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", turnSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7, v8 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
