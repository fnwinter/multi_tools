.class final Lcom/baidu/trace/an;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:I

.field private synthetic b:Lcom/baidu/trace/api/fence/OnFenceListener;

.field private synthetic c:Lcom/baidu/trace/model/BaseResponse;

.method constructor <init>(ILcom/baidu/trace/api/fence/OnFenceListener;Lcom/baidu/trace/model/BaseResponse;)V
  .registers 4
    iput p1, p0, Lcom/baidu/trace/an;->a:I
    iput-object p2, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iput-object p3, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 3
    iget v0, p0, Lcom/baidu/trace/an;->a:I
    packed-switch v0, :L8
    goto :L7
  :L0
    iget-object v0, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iget-object v1, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    check-cast v1, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onHistoryAlarmCallback(Lcom/baidu/trace/api/fence/HistoryAlarmResponse;)V
    goto :L7
  :L1
    iget-object v0, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iget-object v1, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    check-cast v1, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onMonitoredStatusByLocationCallback(Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;)V
    return-void
  :L2
    iget-object v0, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iget-object v1, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    check-cast v1, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onMonitoredStatusCallback(Lcom/baidu/trace/api/fence/MonitoredStatusResponse;)V
    return-void
  :L3
    iget-object v0, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iget-object v1, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    check-cast v1, Lcom/baidu/trace/api/fence/FenceListResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onFenceListCallback(Lcom/baidu/trace/api/fence/FenceListResponse;)V
    return-void
  :L4
    iget-object v0, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iget-object v1, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    check-cast v1, Lcom/baidu/trace/api/fence/DeleteFenceResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onDeleteFenceCallback(Lcom/baidu/trace/api/fence/DeleteFenceResponse;)V
    return-void
  :L5
    iget-object v0, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iget-object v1, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    check-cast v1, Lcom/baidu/trace/api/fence/UpdateFenceResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onUpdateFenceCallback(Lcom/baidu/trace/api/fence/UpdateFenceResponse;)V
    return-void
  :L6
    iget-object v0, p0, Lcom/baidu/trace/an;->b:Lcom/baidu/trace/api/fence/OnFenceListener;
    iget-object v1, p0, Lcom/baidu/trace/an;->c:Lcom/baidu/trace/model/BaseResponse;
    check-cast v1, Lcom/baidu/trace/api/fence/CreateFenceResponse;
    invoke-interface { v0, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onCreateFenceCallback(Lcom/baidu/trace/api/fence/CreateFenceResponse;)V
  :L7
    return-void
  :L8
  .packed-switch 1
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method
