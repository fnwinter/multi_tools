.class public Lcom/ltwoo/estep/module/movement/TrackReceiver;
.super Landroid/content/BroadcastReceiver;
.source "TrackReceiver.java"

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.method public constructor <init>(Landroid/os/PowerManager$WakeLock;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "wakeLock"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
  .line 18
    iput-object p1, p0, Lcom/ltwoo/estep/module/movement/TrackReceiver;->wakeLock:Landroid/os/PowerManager$WakeLock;
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "intent"
    }
  .end annotation
  .registers 4
  .line 24
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object p1
  .line 26
    const-string v0, "android.intent.action.SCREEN_OFF"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 27
    iget-object p1, p0, Lcom/ltwoo/estep/module/movement/TrackReceiver;->wakeLock:Landroid/os/PowerManager$WakeLock;
    if-eqz p1, :L3
    invoke-virtual { p1 }, Landroid/os/PowerManager$WakeLock;->isHeld()Z
    move-result p1
    if-nez p1, :L3
  .line 28
    iget-object p1, p0, Lcom/ltwoo/estep/module/movement/TrackReceiver;->wakeLock:Landroid/os/PowerManager$WakeLock;
    invoke-virtual { p1 }, Landroid/os/PowerManager$WakeLock;->acquire()V
    return-void
  :L0
  .line 30
    const-string v0, "android.intent.action.SCREEN_ON"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "android.intent.action.USER_PRESENT"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 34
    const-string v0, "com.baidu.trace.action.GPS_STATUS"
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L3
  .line 35
    const-string p1, "statusCode"
    const/4 v0, 0
    invoke-virtual { p2, p1, v0 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p1
  .line 36
    const-string v0, "statusMessage"
    invoke-virtual { p2, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  .line 37
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    filled-new-array { p1, p2 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "GPS status, statusCode:%d, statusMessage:%s"
    invoke-static { p2, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    const-string p2, "TrackReceiver"
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L2
  .line 31
    iget-object p1, p0, Lcom/ltwoo/estep/module/movement/TrackReceiver;->wakeLock:Landroid/os/PowerManager$WakeLock;
    if-eqz p1, :L3
    invoke-virtual { p1 }, Landroid/os/PowerManager$WakeLock;->isHeld()Z
    move-result p1
    if-eqz p1, :L3
  .line 32
    iget-object p1, p0, Lcom/ltwoo/estep/module/movement/TrackReceiver;->wakeLock:Landroid/os/PowerManager$WakeLock;
    invoke-virtual { p1 }, Landroid/os/PowerManager$WakeLock;->release()V
  :L3
    return-void
.end method
