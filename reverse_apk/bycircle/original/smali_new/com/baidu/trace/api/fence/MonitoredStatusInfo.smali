.class public final Lcom/baidu/trace/api/fence/MonitoredStatusInfo;
.super Ljava/lang/Object;

.field private a:J

.field private b:Lcom/baidu/trace/api/fence/MonitoredStatus;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    sget-object v0, Lcom/baidu/trace/api/fence/MonitoredStatus;->unknown:Lcom/baidu/trace/api/fence/MonitoredStatus;
    iput-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->b:Lcom/baidu/trace/api/fence/MonitoredStatus;
    return-void
.end method

.method public constructor <init>(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    sget-object v0, Lcom/baidu/trace/api/fence/MonitoredStatus;->unknown:Lcom/baidu/trace/api/fence/MonitoredStatus;
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->a:J
    iput-object p3, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->b:Lcom/baidu/trace/api/fence/MonitoredStatus;
    return-void
.end method

.method public final getFenceId()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->a:J
    return-wide v0
.end method

.method public final getMonitoredStatus()Lcom/baidu/trace/api/fence/MonitoredStatus;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->b:Lcom/baidu/trace/api/fence/MonitoredStatus;
    return-object v0
.end method

.method public final setFenceId(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->a:J
    return-void
.end method

.method public final setMonitoredStatus(Lcom/baidu/trace/api/fence/MonitoredStatus;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->b:Lcom/baidu/trace/api/fence/MonitoredStatus;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 6
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->a:J
    iget-object v2, p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->b:Lcom/baidu/trace/api/fence/MonitoredStatus;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "MonitoredStatusInfo [fenceId="
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredStatus="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
