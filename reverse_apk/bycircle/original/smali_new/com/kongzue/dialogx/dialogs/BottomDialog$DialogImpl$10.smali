.class Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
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

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 602
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run(Ljava/lang/Float;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animatedValue"
    }
  .end annotation
  .registers 4
  .line 605
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz v0, :L0
  .line 606
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  :L0
  .line 608
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L2
  .line 609
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    if-eqz p1, :L1
  .line 610
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setVisibility(I)V
  :L1
  .line 612
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3700(Lcom/kongzue/dialogx/dialogs/BottomDialog;)Landroid/view/View;
    move-result-object p1
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$3800(Landroid/view/View;)V
  :L2
    return-void
.end method

.method public bridge synthetic run(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "animatedValue"
    }
  .end annotation
  .registers 2
  .line 602
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$10;->run(Ljava/lang/Float;)V
    return-void
.end method
