.class public Lcom/baidu/trace/api/track/CacheTrackInfo;
.super Ljava/lang/Object;

.field private a:Ljava/lang/String;

.field private b:I

.field private c:J

.field private d:J

.field private e:D

.method public constructor <init>()V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IJJ)V
  .registers 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    iput-object p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->a:Ljava/lang/String;
    iput p2, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->b:I
    iput-wide p3, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->c:J
    iput-wide p5, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->d:J
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IJJD)V
  .registers 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->a:Ljava/lang/String;
    iput p2, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->b:I
    iput-wide p3, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->c:J
    iput-wide p5, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->d:J
    iput-wide p7, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JJ)V
  .registers 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, 0
    iput-wide v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    iput-object p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->a:Ljava/lang/String;
    iput-wide p2, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->c:J
    iput-wide p4, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->d:J
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JJD)V
  .registers 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->a:Ljava/lang/String;
    iput-wide p2, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->c:J
    iput-wide p4, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->d:J
    iput-wide p6, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    return-void
.end method

.method public getCacheDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    return-wide v0
.end method

.method public getEndTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->d:J
    return-wide v0
.end method

.method public getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->a:Ljava/lang/String;
    return-object v0
.end method

.method public getStartTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->c:J
    return-wide v0
.end method

.method public getTotal()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->b:I
    return v0
.end method

.method public setCacheDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    return-void
.end method

.method public setEndTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->d:J
    return-void
.end method

.method public setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->a:Ljava/lang/String;
    return-void
.end method

.method public setStartTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->c:J
    return-void
.end method

.method public setTotal(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->b:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 11
    iget-object v0, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->a:Ljava/lang/String;
    iget v1, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->b:I
    iget-wide v2, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->c:J
    iget-wide v4, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->d:J
    iget-wide v6, p0, Lcom/baidu/trace/api/track/CacheTrackInfo;->e:D
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "CacheTrackInfo [entityName="
    invoke-direct { v8, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, ", total="
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", startTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", endTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", cacheDistance="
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
