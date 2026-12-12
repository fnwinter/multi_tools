.class public Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:I

.field private b:I

.field private c:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private d:Lcom/baidu/trace/api/fence/FenceType;

.method public constructor <init>(IILjava/lang/String;IILjava/util/List;Lcom/baidu/trace/api/fence/FenceType;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "II",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Lcom/baidu/trace/api/fence/FenceType;",
      ")V"
    }
  .end annotation
  .registers 8
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput p4, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->a:I
    iput p5, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->b:I
    iput-object p6, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->c:Ljava/util/List;
    iput-object p7, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->d:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iget p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->a:I
    iput p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->a:I
    iput-object p4, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->d:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->d:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public getMonitoredPerson()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->c:Ljava/util/List;
    return-object v0
.end method

.method public getPageSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->b:I
    return v0
.end method

.method public getTotalSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->a:I
    return v0
.end method

.method public setFenceType(Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->d:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public setMonitoredPerson(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->c:Ljava/util/List;
    return-void
.end method

.method public setPageSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->b:I
    return-void
.end method

.method public setTotalSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->a:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 10
    iget v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->message:Ljava/lang/String;
    iget v3, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->a:I
    iget v4, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->b:I
    iget-object v5, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->d:Lcom/baidu/trace/api/fence/FenceType;
    iget-object v6, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->c:Ljava/util/List;
    if-eqz v6, :L1
    invoke-interface { v6 }, Ljava/util/List;->isEmpty()Z
    move-result v6
    if-eqz v6, :L0
    goto :L1
  :L0
    iget-object v6, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->c:Ljava/util/List;
    invoke-virtual { v6 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v6
    goto :L2
  :L1
    const-string v6, "null"
  :L2
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "ListMonitoredPersonResponse [tag = "
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, ", status = "
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", totalSize = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageSize = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
