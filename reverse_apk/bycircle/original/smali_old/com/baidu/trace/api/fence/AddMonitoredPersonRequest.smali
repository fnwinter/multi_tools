.class public Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:I

.field private b:Ljava/lang/String;

.field private c:Lcom/baidu/trace/api/fence/FenceType;

.method private constructor <init>(IJILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 7
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput p4, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->a:I
    iput-object p5, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->b:Ljava/lang/String;
    iput-object p6, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public static buildServerRequest(IJILjava/lang/String;)Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;
  .registers 13
    new-instance v7, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;
    sget-object v6, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v7
    move v1, p0
    move-wide v2, p1
    move v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v6 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;-><init>(IJILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    return-object v7
.end method

.method public getFenceId()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->a:I
    return v0
.end method

.method public getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public getMonitoredPerson()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->b:Ljava/lang/String;
    return-object v0
.end method

.method public setFenceId(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->a:I
    return-void
.end method

.method public setFenceType(Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public setMonitoredPerson(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->b:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 9
    iget v0, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->serviceId:J
    iget v3, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->a:I
    iget-object v4, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->b:Ljava/lang/String;
    iget-object v5, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->c:Lcom/baidu/trace/api/fence/FenceType;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "AddMonitoredPersonRequest [tag = "
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", serviceId = "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceId = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType = "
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
