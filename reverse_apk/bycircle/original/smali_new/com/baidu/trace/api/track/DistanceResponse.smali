.class public final Lcom/baidu/trace/api/track/DistanceResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:Ljava/lang/String;

.field private b:D

.field private c:D

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;D)V
  .registers 7
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/DistanceResponse;->a:Ljava/lang/String;
    iput-wide p5, p0, Lcom/baidu/trace/api/track/DistanceResponse;->b:D
    return-void
.end method

.method public final getDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/DistanceResponse;->b:D
    return-wide v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/DistanceResponse;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getLowSpeedDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/DistanceResponse;->c:D
    return-wide v0
.end method

.method public final setDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/DistanceResponse;->b:D
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/DistanceResponse;->a:Ljava/lang/String;
    return-void
.end method

.method public final setLowSpeedDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/DistanceResponse;->c:D
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 11
    iget v0, p0, Lcom/baidu/trace/api/track/DistanceResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/track/DistanceResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/track/DistanceResponse;->message:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/track/DistanceResponse;->a:Ljava/lang/String;
    iget-wide v4, p0, Lcom/baidu/trace/api/track/DistanceResponse;->b:D
    iget-wide v6, p0, Lcom/baidu/trace/api/track/DistanceResponse;->c:D
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "DistanceResponse [tag="
    invoke-direct { v8, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, ", status="
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", entityName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", distance="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", lowSpeedDistance="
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
