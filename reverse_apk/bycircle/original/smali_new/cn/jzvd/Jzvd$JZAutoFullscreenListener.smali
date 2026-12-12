.class public Lcn/jzvd/Jzvd$JZAutoFullscreenListener;
.super Ljava/lang/Object;
.implements Landroid/hardware/SensorEventListener;
.source "Jzvd.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcn/jzvd/Jzvd;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "JZAutoFullscreenListener"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 1101
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "sensor",
      "accuracy"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "event"
    }
  .end annotation
  .registers 7
  .line 1104
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F
    const/4 v1, 0
    aget v0, v0, v1
  .line 1105
    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F
    const/4 v2, 1
    aget v1, v1, v2
  .line 1106
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F
    const/4 v1, 2
    aget p1, p1, v1
    const/high16 p1, -16064
    cmpg-float p1, v0, p1
    if-ltz p1, :L0
    const/high16 p1, 16704
    cmpl-float p1, v0, p1
    if-lez p1, :L2
  :L0
  .line 1109
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    sget-wide v3, Lcn/jzvd/Jzvd;->lastAutoFullscreenTime:J
    sub-long/2addr v1, v3
    const-wide/16 v3, 2000
    cmp-long p1, v1, v3
    if-lez p1, :L2
  .line 1110
    sget-object p1, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    if-eqz p1, :L1
    sget-object p1, Lcn/jzvd/Jzvd;->CURRENT_JZVD:Lcn/jzvd/Jzvd;
    invoke-virtual { p1, v0 }, Lcn/jzvd/Jzvd;->autoFullscreen(F)V
  :L1
  .line 1111
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    sput-wide v0, Lcn/jzvd/Jzvd;->lastAutoFullscreenTime:J
  :L2
    return-void
.end method
