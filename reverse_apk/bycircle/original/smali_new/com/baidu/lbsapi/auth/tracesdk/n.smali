.class Lcom/baidu/lbsapi/auth/tracesdk/n;
.super Ljava/lang/Thread;

.field a:Landroid/os/Handler;

.field private b:Ljava/lang/Object;

.field private c:Z

.method constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->b:Ljava/lang/Object;
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->c:Z
    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
  .registers 2
    invoke-direct { p0, p1 }, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V
    const/4 p1, 0
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
    new-instance p1, Ljava/lang/Object;
    invoke-direct { p1 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->b:Ljava/lang/Object;
    const/4 p1, 0
    iput-boolean p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->c:Z
    return-void
.end method

.method public a()V
  .registers 2
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L0
    const-string v0, "Looper thread quit()"
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L0
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
    invoke-virtual { v0 }, Landroid/os/Handler;->getLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Looper;->quit()V
    return-void
.end method

.method public b()V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L6 } :L2
  .registers 3
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->b:Ljava/lang/Object;
    monitor-enter v0
  :L0
    iget-boolean v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->c:Z
    if-nez v1, :L5
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->b:Ljava/lang/Object;
    invoke-virtual { v1 }, Ljava/lang/Object;->wait()V
  :L1
    goto :L5
  :L2
    move-exception v1
    goto :L7
  :L3
    move-exception v1
  :L4
    invoke-virtual { v1 }, Ljava/lang/InterruptedException;->printStackTrace()V
  :L5
    monitor-exit v0
  :L6
    return-void
  :L7
    monitor-exit v0
    throw v1
.end method

.method public c()V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->b:Ljava/lang/Object;
    monitor-enter v0
    const/4 v1, 1
  :L0
    iput-boolean v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->c:Z
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->b:Ljava/lang/Object;
    invoke-virtual { v1 }, Ljava/lang/Object;->notifyAll()V
    monitor-exit v0
  :L1
    return-void
  :L2
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method public run()V
  .registers 4
    invoke-static { }, Landroid/os/Looper;->prepare()V
    new-instance v0, Landroid/os/Handler;
    invoke-direct { v0 }, Landroid/os/Handler;-><init>()V
    iput-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/n;->a:Landroid/os/Handler;
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L0
    const-string v0, "new Handler() finish!!"
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L0
    invoke-static { }, Landroid/os/Looper;->loop()V
    sget-boolean v0, Lcom/baidu/lbsapi/auth/tracesdk/a;->a:Z
    if-eqz v0, :L1
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "LooperThread run() thread id:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Thread;->getId()J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
  :L1
    return-void
.end method
