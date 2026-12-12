.class Lcom/kongzue/dialogx/dialogs/MessageDialog$5;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog;->hideWithExitAnim()V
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

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 1207
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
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
  .line 1210
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 1211
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L0
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L0
  .line 1212
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->getDialogView()Landroid/view/View;
    move-result-object p1
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L0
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
  .line 1207
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$5;->run(Ljava/lang/Float;)V
    return-void
.end method
