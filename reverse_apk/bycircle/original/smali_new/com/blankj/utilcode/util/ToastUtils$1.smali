.class Lcom/blankj/utilcode/util/ToastUtils$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ToastUtils;->cancel()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 457
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 460
    invoke-static { }, Lcom/blankj/utilcode/util/ToastUtils;->access$000()Ljava/lang/ref/WeakReference;
    move-result-object v0
    if-eqz v0, :L1
  .line 461
    invoke-static { }, Lcom/blankj/utilcode/util/ToastUtils;->access$000()Ljava/lang/ref/WeakReference;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/ToastUtils$IToast;
    if-eqz v0, :L0
  .line 463
    invoke-interface { v0 }, Lcom/blankj/utilcode/util/ToastUtils$IToast;->cancel()V
  :L0
    const/4 v0, 0
  .line 465
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ToastUtils;->access$002(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
  :L1
    return-void
.end method
