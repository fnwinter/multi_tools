.class public final Lcom/baidu/trace/a/j;
.super Ljava/lang/Thread;

.field private a:Landroid/content/Context;

.field private b:Landroid/os/Handler;

.field private c:[B

.field private d:Lcom/baidu/trace/b/h$a;

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;[BLcom/baidu/trace/b/h$a;)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/a/j;->a:Landroid/content/Context;
    iput-object p2, p0, Lcom/baidu/trace/a/j;->b:Landroid/os/Handler;
    iput-object p3, p0, Lcom/baidu/trace/a/j;->c:[B
    iput-object p4, p0, Lcom/baidu/trace/a/j;->d:Lcom/baidu/trace/b/h$a;
    return-void
.end method

.method public final run()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/a/j;->a:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/baidu/trace/a/j;->c:[B
    if-eqz v0, :L3
    array-length v0, v0
    if-lez v0, :L3
    iget-object v0, p0, Lcom/baidu/trace/a/j;->d:Lcom/baidu/trace/b/h$a;
    if-eqz v0, :L2
    sget-object v0, Lcom/baidu/trace/b/h$a;->a:Lcom/baidu/trace/b/h$a;
    iget-object v1, p0, Lcom/baidu/trace/a/j;->d:Lcom/baidu/trace/b/h$a;
    if-ne v0, v1, :L0
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sput v0, Lcom/baidu/trace/bi;->a:I
    goto :L1
  :L0
    sget-object v0, Lcom/baidu/trace/b/h$a;->b:Lcom/baidu/trace/b/h$a;
    iget-object v1, p0, Lcom/baidu/trace/a/j;->d:Lcom/baidu/trace/b/h$a;
    if-ne v0, v1, :L1
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    sput v0, Lcom/baidu/trace/bi;->b:I
  :L1
    iget-object v0, p0, Lcom/baidu/trace/a/j;->d:Lcom/baidu/trace/b/h$a;
    invoke-static { v0 }, Lcom/baidu/trace/bi;->a(Lcom/baidu/trace/b/h$a;)V
  :L2
    iget-object v0, p0, Lcom/baidu/trace/a/j;->c:[B
    iget-object v1, p0, Lcom/baidu/trace/a/j;->b:Landroid/os/Handler;
    invoke-static { v0, v1 }, Lcom/baidu/trace/a/a;->a([BLandroid/os/Handler;)V
  :L3
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/a/j;->c:[B
    return-void
  :L4
    iget-object v0, p0, Lcom/baidu/trace/a/j;->b:Landroid/os/Handler;
    if-eqz v0, :L5
    const/16 v1, 19
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
  :L5
    return-void
.end method
