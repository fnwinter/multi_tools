.class public final Lcom/baidu/trace/api/track/QueryCacheTrackRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:Z

.field private c:S

.field private d:J

.field private e:J

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    iput-short v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    iput-short p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    iput-short p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    iput-object p4, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;ZS)V
  .registers 7
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->a:Ljava/lang/String;
    iput-boolean p5, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    iput-short p6, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;ZSJJ)V
  .registers 11
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->a:Ljava/lang/String;
    iput-boolean p5, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    iput-short p6, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    iput-wide p7, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->d:J
    iput-wide p9, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->e:J
    return-void
.end method

.method public final getEndTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->e:J
    return-wide v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getRadiusThreshold()S
  .registers 2
    iget-short v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    return v0
.end method

.method public final getStartTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->d:J
    return-wide v0
.end method

.method public final isQueryCacheDistance()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    return v0
.end method

.method public final setEndTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->e:J
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setQueryCacheDistance(Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    return-void
.end method

.method public final setRadiusThreshold(S)V
  .registers 2
    iput-short p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    return-void
.end method

.method public final setStartTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->d:J
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget v0, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->serviceId:J
    iget-object v3, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->a:Ljava/lang/String;
    iget-boolean v4, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->b:Z
    iget-short v5, p0, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->c:S
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "QueryCacheTrackRequest [tag="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", serviceId="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", entityName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isQueryCacheDistance = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", radiusThreshold = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
