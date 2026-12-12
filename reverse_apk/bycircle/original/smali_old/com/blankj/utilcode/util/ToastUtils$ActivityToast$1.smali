.class Lcom/blankj/utilcode/util/ToastUtils$ActivityToast$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ToastUtils.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->show(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;

.method constructor <init>(Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;)V
  .registers 2
  .line 687
    iput-object p1, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast$1;->this$0:Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 690
    iget-object v0, p0, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast$1;->this$0:Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/ToastUtils$ActivityToast;->cancel()V
    return-void
.end method
