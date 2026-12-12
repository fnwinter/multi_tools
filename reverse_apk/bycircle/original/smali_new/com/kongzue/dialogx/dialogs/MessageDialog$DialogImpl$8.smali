.class Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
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

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 729
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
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
  .line 732
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L0
  .line 733
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  :L0
  .line 735
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L2
  .line 736
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz p1, :L1
  .line 737
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setVisibility(I)V
  :L1
  .line 739
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogView:Landroid/view/View;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6000(Landroid/view/View;)V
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
  .line 729
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$8;->run(Ljava/lang/Float;)V
    return-void
.end method
