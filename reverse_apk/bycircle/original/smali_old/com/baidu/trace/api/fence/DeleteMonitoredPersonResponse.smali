.class public Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:Lcom/baidu/trace/api/fence/FenceType;

.method public constructor <init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput-object p4, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;->a:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;->a:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public setFenceType(Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;->a:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 7
    iget v0, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;->message:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;->a:Lcom/baidu/trace/api/fence/FenceType;
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "DeleteMonitoredPersonResponse [tag = "
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v4, ", status = "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
