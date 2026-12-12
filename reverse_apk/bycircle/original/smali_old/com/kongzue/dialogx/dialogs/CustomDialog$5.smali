.class Lcom/kongzue/dialogx/dialogs/CustomDialog$5;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog;->hideWithExitAnim()V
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

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 751
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run(Ljava/lang/Float;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animProgress"
    }
  .end annotation
  .registers 3
  .line 754
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 755
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L0
  .line 756
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  :L0
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L1
  .line 759
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L1
  .line 760
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogView()Landroid/view/View;
    move-result-object p1
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-void
.end method

.method public bridge synthetic run(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "animProgress"
    }
  .end annotation
  .registers 2
  .line 751
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$5;->run(Ljava/lang/Float;)V
    return-void
.end method
