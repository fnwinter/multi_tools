.class public final Lcom/baidu/trace/api/track/LatestPointRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:Lcom/baidu/trace/model/ProcessOption;

.field private c:Lcom/baidu/trace/model/CoordType;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v0, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->c:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->c:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/track/LatestPointRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;Lcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;)V
  .registers 7
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/api/track/LatestPointRequest;-><init>(IJLjava/lang/String;)V
    iput-object p5, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->b:Lcom/baidu/trace/model/ProcessOption;
    iput-object p6, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->c:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->c:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getProcessOption()Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->b:Lcom/baidu/trace/model/ProcessOption;
    return-object v0
.end method

.method public final setCoordTypeOutput(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->c:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setProcessOption(Lcom/baidu/trace/model/ProcessOption;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->b:Lcom/baidu/trace/model/ProcessOption;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget v0, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->serviceId:J
    iget-object v3, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->a:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->b:Lcom/baidu/trace/model/ProcessOption;
    iget-object v5, p0, Lcom/baidu/trace/api/track/LatestPointRequest;->c:Lcom/baidu/trace/model/CoordType;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "LatestPointRequest [tag="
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
    const-string v1, ", processOption="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", coordTypeOutput="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
