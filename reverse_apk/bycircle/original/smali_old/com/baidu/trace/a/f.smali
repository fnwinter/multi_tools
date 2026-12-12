.class public final Lcom/baidu/trace/a/f;
.super Ljava/lang/Thread;

.field private a:Landroid/content/Context;

.field private b:Landroid/os/Handler;

.field private c:Z

.field private d:I

.method static bridge synthetic \u002d$$Nest$fgetb(Lcom/baidu/trace/a/f;)Landroid/os/Handler;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/a/f;->b:Landroid/os/Handler;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetd(Lcom/baidu/trace/a/f;)I
  .registers 1
    iget p0, p0, Lcom/baidu/trace/a/f;->d:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fputc(Lcom/baidu/trace/a/f;Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/a/f;->c:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/a/f;->c:Z
    const/16 v0, 10
    iput v0, p0, Lcom/baidu/trace/a/f;->d:I
    iput-object p1, p0, Lcom/baidu/trace/a/f;->a:Landroid/content/Context;
    iput-object p2, p0, Lcom/baidu/trace/a/f;->b:Landroid/os/Handler;
    return-void
.end method

.method public final a()V
  .registers 2
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/a/f;->c:Z
    return-void
.end method

.method public final b()V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L1 } :L1
  .registers 3
    invoke-static { }, Lcom/baidu/trace/a/a;->e()V
    iget v0, p0, Lcom/baidu/trace/a/f;->d:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/baidu/trace/a/f;->d:I
    const-wide/16 v0, 6000
  :L0
    invoke-static { v0, v1 }, Lcom/baidu/trace/a/f;->sleep(J)V
  :L1
    return-void
.end method

.method public final run()V
  .registers 3
  :L0
    iget-boolean v0, p0, Lcom/baidu/trace/a/f;->c:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/a/f;->a:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    new-instance v0, Lcom/baidu/trace/a/g;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/a/g;-><init>(Lcom/baidu/trace/a/f;)V
    sget v1, Lcom/baidu/trace/a/a$a;->a:I
    invoke-static { v1, v0 }, Lcom/baidu/trace/a/a;->a(ILcom/baidu/trace/a/e;)V
    goto :L0
  :L1
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/a/f;->c:Z
    iget-object v0, p0, Lcom/baidu/trace/a/f;->b:Landroid/os/Handler;
    if-eqz v0, :L0
    const/16 v1, 19
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
    goto :L0
  :L2
    return-void
.end method
