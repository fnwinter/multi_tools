.class public Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:I

.field private b:Lcom/baidu/trace/api/fence/FenceType;

.field private c:I

.field private d:I

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    return-void
.end method

.method public getFenceId()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->a:I
    return v0
.end method

.method public getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->b:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public getPageIndex()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->c:I
    return v0
.end method

.method public getPageSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->d:I
    return v0
.end method

.method public setFenceId(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->a:I
    return-void
.end method

.method public setFenceType(Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->b:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public setPageIndex(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->c:I
    return-void
.end method

.method public setPageSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->d:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 10
    iget v0, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->serviceId:J
    iget v3, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->a:I
    iget-object v4, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->b:Lcom/baidu/trace/api/fence/FenceType;
    iget v5, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->c:I
    iget v6, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->d:I
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "ListMonitoredPersonRequest [tag = "
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, ", serviceId = "
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceId = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageIndex = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageSize = "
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
