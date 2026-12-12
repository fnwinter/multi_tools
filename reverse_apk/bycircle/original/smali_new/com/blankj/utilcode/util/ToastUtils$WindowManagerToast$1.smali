.class Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->show(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;

.method constructor <init>(Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;)V
  .registers 2
  .line 634
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast$1;->this$0:Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 637
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast$1;->this$0:Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/ToastUtils$WindowManagerToast;->cancel()V
    return-void
.end method
