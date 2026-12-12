.class final Lcom/baidu/trace/a/g;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/a/e;

.field private synthetic a:Lcom/baidu/trace/a/f;

.method constructor <init>(Lcom/baidu/trace/a/f;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/a/g;->a:Lcom/baidu/trace/a/f;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final a()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/a/g;->a:Lcom/baidu/trace/a/f;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/baidu/trace/a/f;->\u002d$$Nest$fputc(Lcom/baidu/trace/a/f;Z)V
    iget-object v0, p0, Lcom/baidu/trace/a/g;->a:Lcom/baidu/trace/a/f;
    invoke-static { v0 }, Lcom/baidu/trace/a/f;->\u002d$$Nest$fgetb(Lcom/baidu/trace/a/f;)Landroid/os/Handler;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
    return-void
.end method

.method public final b()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/a/g;->a:Lcom/baidu/trace/a/f;
    invoke-static { v0 }, Lcom/baidu/trace/a/f;->\u002d$$Nest$fgetd(Lcom/baidu/trace/a/f;)I
    move-result v0
    if-lez v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/a/g;->a:Lcom/baidu/trace/a/f;
    invoke-virtual { v0 }, Lcom/baidu/trace/a/f;->b()V
    return-void
  :L0
    iget-object v0, p0, Lcom/baidu/trace/a/g;->a:Lcom/baidu/trace/a/f;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/baidu/trace/a/f;->\u002d$$Nest$fputc(Lcom/baidu/trace/a/f;Z)V
    iget-object v0, p0, Lcom/baidu/trace/a/g;->a:Lcom/baidu/trace/a/f;
    invoke-static { v0 }, Lcom/baidu/trace/a/f;->\u002d$$Nest$fgetb(Lcom/baidu/trace/a/f;)Landroid/os/Handler;
    move-result-object v0
    const/16 v1, 19
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Message;->sendToTarget()V
    return-void
.end method
