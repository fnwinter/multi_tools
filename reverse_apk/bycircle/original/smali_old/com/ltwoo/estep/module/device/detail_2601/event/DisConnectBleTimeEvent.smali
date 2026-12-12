.class public Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;
.super Ljava/lang/Object;
.source "DisConnectBleTimeEvent.java"

.field public time:J

.method public constructor <init>(J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "time"
    }
  .end annotation
  .registers 3
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 7
    iput-wide p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;->time:J
    return-void
.end method

.method public getTime()J
  .registers 3
  .line 11
    iget-wide v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;->time:J
    return-wide v0
.end method

.method public setTime(J)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "time"
    }
  .end annotation
  .registers 3
  .line 15
    iput-wide p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;->time:J
    return-void
.end method
