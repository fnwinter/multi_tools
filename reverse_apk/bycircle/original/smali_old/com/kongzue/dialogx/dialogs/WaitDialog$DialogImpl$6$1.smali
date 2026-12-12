.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/kongzue/dialogx/util/ObjectRunnable<",
    "Ljava/lang/Float;",
    ">;"
  }
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 505
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run(Ljava/lang/Float;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 4
  .line 508
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L0
  .line 509
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  :L0
  .line 511
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L2
  .line 512
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz p1, :L1
  .line 513
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setVisibility(I)V
  :L1
  .line 515
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getWaitDialogView()Landroid/view/View;
    move-result-object p1
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$3900(Landroid/view/View;)V
  :L2
    return-void
.end method

.method public bridge synthetic run(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 505
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$6$1;->run(Ljava/lang/Float;)V
    return-void
.end method
