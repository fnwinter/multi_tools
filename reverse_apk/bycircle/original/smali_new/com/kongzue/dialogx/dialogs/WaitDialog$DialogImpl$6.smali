.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;

.field final synthetic val$v:Landroid/view/View;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$1",
      "val$v"
    }
  .end annotation
  .registers 3
  .line 501
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->val$v:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 504
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->val$v:Landroid/view/View;
    if-eqz v0, :L0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setEnabled(Z)V
  :L0
  .line 505
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
