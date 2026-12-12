.class public final Lcom/baidu/trace/api/entity/UpdateEntityRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 7
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->a:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->b:Ljava/lang/String;
    iput-object p6, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->c:Ljava/util/Map;
    return-void
.end method

.method public final getColumns()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->c:Ljava/util/Map;
    return-object v0
.end method

.method public final getEntityDesc()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->b:Ljava/lang/String;
    return-object v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final setColumns(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->c:Ljava/util/Map;
    return-void
.end method

.method public final setEntityDesc(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->b:Ljava/lang/String;
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget v0, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->serviceId:J
    iget-object v3, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->a:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->b:Ljava/lang/String;
    iget-object v5, p0, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->c:Ljava/util/Map;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "UpdateEntityRequest [tag="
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
    const-string v1, ", entityDesc="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", columns="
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
