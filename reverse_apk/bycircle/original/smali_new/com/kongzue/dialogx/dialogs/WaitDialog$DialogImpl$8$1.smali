.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 633
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 636
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 637
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->refreshView()V
  .line 638
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-wide v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->tipShowDuration:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L0
  .line 639
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1$1;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;)V
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-wide v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog;->tipShowDuration:J
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
    return-void
.end method
