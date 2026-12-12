.class final Lcom/baidu/trace/b/a$a;
.super Landroid/os/Handler;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/b/a;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "a"
.end annotation

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
  .registers 2
    invoke-super { p0, p1 }, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V
    return-void
.end method
