.class public final Lcom/baidu/trace/a/i;
.super Ljava/lang/Thread;

.field private a:Landroid/os/Handler;

.field private b:Z

.method public constructor <init>(Landroid/os/Handler;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/a/i;->b:Z
    iput-object p1, p0, Lcom/baidu/trace/a/i;->a:Landroid/os/Handler;
    return-void
.end method

.method public final a()V
  .registers 2
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/a/i;->b:Z
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
    const-wide/16 v0, 15000
  :L0
    invoke-virtual { p0, v0, v1 }, Ljava/lang/Object;->wait(J)V
  :L1
    goto :L3
  :L2
    move-exception v0
    goto :L6
  :L3
    monitor-exit p0
  :L4
    iget-object v0, p0, Lcom/baidu/trace/a/i;->a:Landroid/os/Handler;
    if-eqz v0, :L5
    iget-boolean v1, p0, Lcom/baidu/trace/a/i;->b:Z
    if-eqz v1, :L5
    const/16 v1, 24
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  :L5
    return-void
  :L6
    monitor-exit p0
    throw v0
.end method
