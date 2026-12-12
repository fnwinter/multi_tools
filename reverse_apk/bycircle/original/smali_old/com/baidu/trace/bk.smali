.class final Lcom/baidu/trace/bk;
.super Ljava/lang/Thread;

.field private synthetic a:Landroid/os/Handler;

.method constructor <init>(Landroid/os/Handler;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/bk;->a:Landroid/os/Handler;
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
    const-wide/16 v0, 10000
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
    sget v0, Lcom/baidu/trace/bn;->f:I
    if-lez v0, :L5
    iget-object v0, p0, Lcom/baidu/trace/bk;->a:Landroid/os/Handler;
    if-eqz v0, :L5
    const/16 v1, 141
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    iput v1, v0, Landroid/os/Message;->arg1:I
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  :L5
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/bn;->f:I
    return-void
  :L6
    monitor-exit p0
    throw v0
.end method
