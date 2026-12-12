.class public final Lcom/baidu/trace/api/track/LatestPointResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:Ljava/lang/String;

.field private b:Lcom/baidu/trace/api/track/LatestPoint;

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

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/api/track/LatestPoint;D)V
  .registers 8
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->a:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->b:Lcom/baidu/trace/api/track/LatestPoint;
    iput-wide p6, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->c:D
    return-void
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getLatestPoint()Lcom/baidu/trace/api/track/LatestPoint;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->b:Lcom/baidu/trace/api/track/LatestPoint;
    return-object v0
.end method

.method public final getLimitSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->c:D
    return-wide v0
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->a:Ljava/lang/String;
    return-void
.end method

.method public final setLatestPoint(Lcom/baidu/trace/api/track/LatestPoint;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->b:Lcom/baidu/trace/api/track/LatestPoint;
    return-void
.end method

.method public final setLimitSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->c:D
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 10
    iget v0, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->message:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->a:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->b:Lcom/baidu/trace/api/track/LatestPoint;
    iget-wide v5, p0, Lcom/baidu/trace/api/track/LatestPointResponse;->c:D
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "LatestPointResponse [tag="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, ", status="
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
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
    const-string v1, ", latestPoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", limitSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
