.class public final Lcom/baidu/trace/api/fence/FenceAlarmInfo;
.super Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;-><init>()V
    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/api/fence/MonitoredAction;Lcom/baidu/trace/api/fence/AlarmPoint;Lcom/baidu/trace/api/fence/AlarmPoint;)V
  .registers 8
    invoke-direct/range { p0 .. p7 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;-><init>(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/api/fence/MonitoredAction;Lcom/baidu/trace/api/fence/AlarmPoint;Lcom/baidu/trace/api/fence/AlarmPoint;)V
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 10
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->a:J
    iget-object v2, p0, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->b:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->c:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->d:Lcom/baidu/trace/api/fence/MonitoredAction;
    iget-object v5, p0, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->e:Lcom/baidu/trace/api/fence/AlarmPoint;
    iget-object v6, p0, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->f:Lcom/baidu/trace/api/fence/AlarmPoint;
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "FenceAlarmInfo [fenceId="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredAction="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", currentPoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", prePoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
