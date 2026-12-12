.class public final Lcom/baidu/trace/api/entity/EntityListRequest;
.super Lcom/baidu/trace/api/entity/CommonRequest;

.field private f:Lcom/baidu/trace/model/CoordType;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/api/entity/CommonRequest;-><init>()V
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v0, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->f:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/entity/CommonRequest;-><init>(IJ)V
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->f:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(IJLcom/baidu/trace/api/entity/FilterCondition;Lcom/baidu/trace/model/CoordType;II)V
  .registers 8
    invoke-direct/range { p0 .. p7 }, Lcom/baidu/trace/api/entity/CommonRequest;-><init>(IJLcom/baidu/trace/api/entity/FilterCondition;Lcom/baidu/trace/model/CoordType;II)V
    move-object p1, p0
    sget-object p2, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p2, p1, Lcom/baidu/trace/api/entity/EntityListRequest;->f:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->f:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final setCoordTypeOutput(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->f:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 10
    iget v0, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->serviceId:J
    iget-object v3, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->f:Lcom/baidu/trace/model/CoordType;
    iget-object v4, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->a:Lcom/baidu/trace/api/entity/FilterCondition;
    iget v5, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->d:I
    iget v6, p0, Lcom/baidu/trace/api/entity/EntityListRequest;->e:I
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "EntityListRequest [tag="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, ", serviceId="
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", coordTypeOutput="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", filterCondition="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageIndex="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageSize="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
