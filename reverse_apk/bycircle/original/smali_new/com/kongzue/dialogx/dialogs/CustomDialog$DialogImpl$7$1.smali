.class Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;->run()V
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

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 413
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;->this$2:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;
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
  .line 417
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 418
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;->this$2:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L0
  .line 419
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;->this$2:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  :L0
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L2
  .line 422
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;->this$2:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;->this$2:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setVisibility(I)V
  :L1
  .line 423
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;->this$2:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$1100(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Landroid/view/View;
    move-result-object p1
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$1200(Landroid/view/View;)V
  :L2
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
  .line 413
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$7$1;->run(Ljava/lang/Float;)V
    return-void
.end method
