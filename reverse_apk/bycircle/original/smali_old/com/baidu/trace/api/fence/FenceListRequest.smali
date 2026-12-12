.class public final Lcom/baidu/trace/api/fence/FenceListRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.field private c:Lcom/baidu/trace/model/CoordType;

.field private d:Lcom/baidu/trace/api/fence/FenceType;

.field private e:I

.field private f:I

.method private constructor <init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/model/CoordType;",
      "Lcom/baidu/trace/api/fence/FenceType;",
      "II)V"
    }
  .end annotation
  .registers 10
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p4, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->a:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->b:Ljava/util/List;
    iput-object p6, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->c:Lcom/baidu/trace/model/CoordType;
    iput-object p7, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->d:Lcom/baidu/trace/api/fence/FenceType;
    iput p8, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->e:I
    iput p9, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->f:I
    return-void
.end method

.method public static buildLocalRequest(IJLjava/lang/String;Ljava/util/List;)Lcom/baidu/trace/api/fence/FenceListRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;)",
      "Lcom/baidu/trace/api/fence/FenceListRequest;"
    }
  .end annotation
  .registers 16
    new-instance v10, Lcom/baidu/trace/api/fence/FenceListRequest;
    sget-object v6, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    sget-object v7, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v8, 0
    const/4 v9, 0
    move-object v0, v10
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/fence/FenceListRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;II)V
    return-object v10
.end method

.method public static buildServerRequest(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/FenceListRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/model/CoordType;",
      ")",
      "Lcom/baidu/trace/api/fence/FenceListRequest;"
    }
  .end annotation
  .registers 17
    new-instance v10, Lcom/baidu/trace/api/fence/FenceListRequest;
    sget-object v7, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v8, 0
    const/4 v9, 0
    move-object v0, v10
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object/from16 v6, p5
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/fence/FenceListRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;II)V
    return-object v10
.end method

.method public static buildServerRequest(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/CoordType;II)Lcom/baidu/trace/api/fence/FenceListRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/model/CoordType;",
      "II)",
      "Lcom/baidu/trace/api/fence/FenceListRequest;"
    }
  .end annotation
  .registers 19
    new-instance v10, Lcom/baidu/trace/api/fence/FenceListRequest;
    sget-object v7, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v10
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object/from16 v6, p5
    move/from16 v8, p6
    move/from16 v9, p7
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/fence/FenceListRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;II)V
    return-object v10
.end method

.method public final getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->c:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final getFenceIds()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->b:Ljava/util/List;
    return-object v0
.end method

.method public final getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->d:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public final getMonitoredPerson()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getPageIndex()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->e:I
    return v0
.end method

.method public final getPageSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->f:I
    return v0
.end method

.method public final setCoordTypeOutput(Lcom/baidu/trace/model/CoordType;)V
  .registers 4
    sget-object v0, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    iget-object v1, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->d:Lcom/baidu/trace/api/fence/FenceType;
    if-ne v0, v1, :L0
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->c:Lcom/baidu/trace/model/CoordType;
  :L0
    return-void
.end method

.method public final setFenceIds(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->b:Ljava/util/List;
    return-void
.end method

.method public final setMonitoredPerson(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setPageIndex(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->e:I
    return-void
.end method

.method public final setPageSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->f:I
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 12
    iget v0, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->serviceId:J
    iget-object v3, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->a:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->b:Ljava/util/List;
    iget-object v5, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->c:Lcom/baidu/trace/model/CoordType;
    iget-object v6, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->d:Lcom/baidu/trace/api/fence/FenceType;
    iget v7, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->e:I
    iget v8, p0, Lcom/baidu/trace/api/fence/FenceListRequest;->f:I
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v10, "FenceListRequest [tag="
    invoke-direct { v9, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v9, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v9, ", serviceId="
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceIds="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", coordTypeOutput="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "pageIndex="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageSize="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
