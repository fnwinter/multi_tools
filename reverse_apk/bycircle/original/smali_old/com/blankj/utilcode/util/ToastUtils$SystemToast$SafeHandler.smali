.class Lcom/blankj/utilcode/util/ToastUtils$SystemToast$SafeHandler;
.super Landroid/os/Handler;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/ToastUtils$SystemToast;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "SafeHandler"
.end annotation

.field private impl:Landroid/os/Handler;

.method constructor <init>(Landroid/os/Handler;)V
  .registers 2
  .line 562
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
  .line 563
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$SystemToast$SafeHandler;->impl:Landroid/os/Handler;
    return-void
.end method

.method public dispatchMessage(Landroid/os/Message;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 574
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$SystemToast$SafeHandler;->impl:Landroid/os/Handler;
    invoke-virtual { v0, p1 }, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V
  :L1
    goto :L3
  :L2
    move-exception p1
  .line 576
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 3
  .line 568
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$SystemToast$SafeHandler;->impl:Landroid/os/Handler;
    invoke-virtual { v0, p1 }, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V
    return-void
.end method
