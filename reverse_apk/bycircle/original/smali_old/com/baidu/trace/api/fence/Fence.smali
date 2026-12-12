.class public abstract Lcom/baidu/trace/api/fence/Fence;
.super Ljava/lang/Object;

.field protected a:J

.field protected b:Ljava/lang/String;

.field protected c:Ljava/lang/String;

.field protected d:I

.field protected e:Lcom/baidu/trace/api/fence/FenceType;

.method protected constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected constructor <init>(JLjava/lang/String;Ljava/lang/String;ILcom/baidu/trace/api/fence/FenceType;)V
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/Fence;->a:J
    iput-object p3, p0, Lcom/baidu/trace/api/fence/Fence;->b:Ljava/lang/String;
    iput-object p6, p0, Lcom/baidu/trace/api/fence/Fence;->e:Lcom/baidu/trace/api/fence/FenceType;
    iput p5, p0, Lcom/baidu/trace/api/fence/Fence;->d:I
    iput-object p4, p0, Lcom/baidu/trace/api/fence/Fence;->c:Ljava/lang/String;
    return-void
.end method

.method public getDenoise()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/Fence;->d:I
    return v0
.end method

.method public getFenceId()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/Fence;->a:J
    return-wide v0
.end method

.method public getFenceName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/Fence;->b:Ljava/lang/String;
    return-object v0
.end method

.method public getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/Fence;->e:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public getMonitoredPerson()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/Fence;->c:Ljava/lang/String;
    return-object v0
.end method

.method public setDenoise(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/Fence;->d:I
    return-void
.end method

.method public setFenceId(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/Fence;->a:J
    return-void
.end method

.method public setFenceName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/Fence;->b:Ljava/lang/String;
    return-void
.end method

.method public setMonitoredPerson(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/Fence;->c:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 9
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/Fence;->a:J
    iget-object v2, p0, Lcom/baidu/trace/api/fence/Fence;->b:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/fence/Fence;->c:Ljava/lang/String;
    iget v4, p0, Lcom/baidu/trace/api/fence/Fence;->d:I
    iget-object v5, p0, Lcom/baidu/trace/api/fence/Fence;->e:Lcom/baidu/trace/api/fence/FenceType;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "Fence [fenceId="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson= "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", denoise="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType="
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
