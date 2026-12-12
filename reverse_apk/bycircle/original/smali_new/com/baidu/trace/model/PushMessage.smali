.class public final Lcom/baidu/trace/model/PushMessage;
.super Ljava/lang/Object;

.field private a:Ljava/lang/String;

.field private b:Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getFenceAlarmPushInfo()Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/PushMessage;->b:Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;
    return-object v0
.end method

.method public final getMessage()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/PushMessage;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final setFenceAlarmPushInfo(Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/PushMessage;->b:Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;
    return-void
.end method

.method public final setMessage(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/PushMessage;->a:Ljava/lang/String;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/model/PushMessage;->b:Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "PushMessage [fenceAlarmPushInfo="
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
