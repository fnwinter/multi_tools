.class final Lcom/baidu/trace/bj;
.super Ljava/lang/Thread;

.field private synthetic a:Lcom/baidu/trace/b/h$a;

.method constructor <init>(Lcom/baidu/trace/b/h$a;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/bj;->a:Lcom/baidu/trace/b/h$a;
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
    goto :L7
  :L3
    monitor-exit p0
  :L4
    sget-object v0, Lcom/baidu/trace/b/h$a;->a:Lcom/baidu/trace/b/h$a;
    iget-object v1, p0, Lcom/baidu/trace/bj;->a:Lcom/baidu/trace/b/h$a;
    if-ne v0, v1, :L5
    sget v0, Lcom/baidu/trace/bi;->a:I
    if-lez v0, :L6
    invoke-static { }, Lcom/baidu/trace/a/a;->e()V
    return-void
  :L5
    sget-object v0, Lcom/baidu/trace/b/h$a;->b:Lcom/baidu/trace/b/h$a;
    iget-object v1, p0, Lcom/baidu/trace/bj;->a:Lcom/baidu/trace/b/h$a;
    if-ne v0, v1, :L6
    sget v0, Lcom/baidu/trace/bi;->b:I
    if-lez v0, :L6
    invoke-static { }, Lcom/baidu/trace/a/a;->e()V
  :L6
    return-void
  :L7
    monitor-exit p0
    throw v0
.end method
