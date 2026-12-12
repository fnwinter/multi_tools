.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$3:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$3"
    }
  .end annotation
  .registers 2
  .line 639
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1$1;->this$3:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 642
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1$1;->this$3:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
    const/4 v1, -1
    if-le v0, v1, :L0
  .line 643
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1$1;->this$3:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
  :L0
    return-void
.end method
