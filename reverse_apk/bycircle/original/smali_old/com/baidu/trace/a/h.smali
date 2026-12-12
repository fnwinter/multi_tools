.class public final Lcom/baidu/trace/a/h;
.super Ljava/lang/Thread;

.field private a:Landroid/content/Context;

.field private b:Landroid/os/Handler;

.field private c:Z

.field private d:Ljava/io/DataInputStream;

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/a/h;->c:Z
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/h;->d:Ljava/io/DataInputStream;
    iput-object p1, p0, Lcom/baidu/trace/a/h;->a:Landroid/content/Context;
    iput-object p2, p0, Lcom/baidu/trace/a/h;->b:Landroid/os/Handler;
    return-void
.end method

.method public final a()V
  .registers 2
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/a/h;->c:Z
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/Exception; { :L1 .. :L4 } :L5
  .registers 3
  :L0
    iget-boolean v0, p0, Lcom/baidu/trace/a/h;->c:Z
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/baidu/trace/a/h;->a:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L7
  :L1
    invoke-static { }, Lcom/baidu/trace/a/a;->c()Ljava/io/DataInputStream;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/a/h;->d:Ljava/io/DataInputStream;
    if-eqz v0, :L3
    invoke-static { v0 }, Lcom/baidu/trace/bg;->a(Ljava/io/DataInputStream;)Z
    move-result v0
    if-eqz v0, :L2
    goto :L3
  :L2
    new-instance v0, Ljava/lang/Exception;
    invoke-direct { v0 }, Ljava/lang/Exception;-><init>()V
    throw v0
  :L3
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/h;->d:Ljava/io/DataInputStream;
  :L4
    goto :L0
  :L5
    iget-boolean v0, p0, Lcom/baidu/trace/a/h;->c:Z
    if-nez v0, :L6
    return-void
  :L6
    iput-boolean v1, p0, Lcom/baidu/trace/a/h;->c:Z
    iget-object v0, p0, Lcom/baidu/trace/a/h;->b:Landroid/os/Handler;
    if-eqz v0, :L0
    const/4 v1, 4
    goto :L8
  :L7
    iput-boolean v1, p0, Lcom/baidu/trace/a/h;->c:Z
    iget-object v0, p0, Lcom/baidu/trace/a/h;->b:Landroid/os/Handler;
    if-eqz v0, :L0
    const/16 v1, 19
  :L8
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
    goto :L0
  :L9
    return-void
.end method
