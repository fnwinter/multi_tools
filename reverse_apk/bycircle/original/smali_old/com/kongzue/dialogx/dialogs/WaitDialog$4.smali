.class Lcom/kongzue/dialogx/dialogs/WaitDialog$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog;->doDismiss()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 698
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$4;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 701
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$4;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L0
  .line 702
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$4;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
  :L0
    return-void
.end method
