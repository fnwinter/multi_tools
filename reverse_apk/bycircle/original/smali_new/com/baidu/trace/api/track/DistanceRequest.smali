.class public final Lcom/baidu/trace/api/track/DistanceRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:J

.field private c:J

.field private d:Z

.field private e:Lcom/baidu/trace/model/ProcessOption;

.field private f:Lcom/baidu/trace/api/track/SupplementMode;

.field private g:D

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    iput-object p4, p0, Lcom/baidu/trace/api/track/DistanceRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;)V
  .registers 12
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/DistanceRequest;->a:Ljava/lang/String;
    iput-wide p5, p0, Lcom/baidu/trace/api/track/DistanceRequest;->b:J
    iput-wide p7, p0, Lcom/baidu/trace/api/track/DistanceRequest;->c:J
    iput-boolean p9, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    iput-object p10, p0, Lcom/baidu/trace/api/track/DistanceRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    iput-object p11, p0, Lcom/baidu/trace/api/track/DistanceRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;D)V
  .registers 14
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/DistanceRequest;->a:Ljava/lang/String;
    iput-wide p5, p0, Lcom/baidu/trace/api/track/DistanceRequest;->b:J
    iput-wide p7, p0, Lcom/baidu/trace/api/track/DistanceRequest;->c:J
    iput-boolean p9, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    iput-object p10, p0, Lcom/baidu/trace/api/track/DistanceRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    iput-object p11, p0, Lcom/baidu/trace/api/track/DistanceRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    iput-wide p12, p0, Lcom/baidu/trace/api/track/DistanceRequest;->g:D
    return-void
.end method

.method public final getEndTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->c:J
    return-wide v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getLowSpeedThreshold()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->g:D
    return-wide v0
.end method

.method public final getProcessOption()Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    return-object v0
.end method

.method public final getStartTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->b:J
    return-wide v0
.end method

.method public final getSupplementMode()Lcom/baidu/trace/api/track/SupplementMode;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    return-object v0
.end method

.method public final isProcessed()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    return v0
.end method

.method public final setEndTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->c:J
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setLowSpeedThreshold(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->g:D
    return-void
.end method

.method public final setProcessOption(Lcom/baidu/trace/model/ProcessOption;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    return-void
.end method

.method public final setProcessed(Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    return-void
.end method

.method public final setStartTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->b:J
    return-void
.end method

.method public final setSupplementMode(Lcom/baidu/trace/api/track/SupplementMode;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 16
    iget v0, p0, Lcom/baidu/trace/api/track/DistanceRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/track/DistanceRequest;->serviceId:J
    iget-object v3, p0, Lcom/baidu/trace/api/track/DistanceRequest;->a:Ljava/lang/String;
    iget-wide v4, p0, Lcom/baidu/trace/api/track/DistanceRequest;->b:J
    iget-wide v6, p0, Lcom/baidu/trace/api/track/DistanceRequest;->c:J
    iget-boolean v8, p0, Lcom/baidu/trace/api/track/DistanceRequest;->d:Z
    iget-object v9, p0, Lcom/baidu/trace/api/track/DistanceRequest;->e:Lcom/baidu/trace/model/ProcessOption;
    iget-object v10, p0, Lcom/baidu/trace/api/track/DistanceRequest;->f:Lcom/baidu/trace/api/track/SupplementMode;
    iget-wide v11, p0, Lcom/baidu/trace/api/track/DistanceRequest;->g:D
    new-instance v13, Ljava/lang/StringBuilder;
    const-string v14, "DistanceRequest [tag="
    invoke-direct { v13, v14 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v13, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v13, ", serviceId="
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", entityName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", startTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", endTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isProcessed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", processOption="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", supplementMode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", lowSpeedThreshold="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11, v12 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
