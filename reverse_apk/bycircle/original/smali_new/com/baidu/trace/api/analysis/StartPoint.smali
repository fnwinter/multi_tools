.class public Lcom/baidu/trace/api/analysis/StartPoint;
.super Lcom/baidu/trace/model/Point;

.field private h:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StartPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StartPoint;->h:Ljava/lang/String;
    return-void
.end method

.method public getAddress()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/StartPoint;->h:Ljava/lang/String;
    return-object v0
.end method

.method public setAddress(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StartPoint;->h:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 8
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/StartPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v1, p0, Lcom/baidu/trace/api/analysis/StartPoint;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/StartPoint;->d:J
    iget-object v4, p0, Lcom/baidu/trace/api/analysis/StartPoint;->h:Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "StartPoint [location="
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, ", coordType="
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", address="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
