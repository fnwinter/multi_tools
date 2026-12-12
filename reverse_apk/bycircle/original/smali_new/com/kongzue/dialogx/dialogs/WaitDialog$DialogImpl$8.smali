.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;

.field final synthetic val$tip:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$1",
      "val$tip"
    }
  .end annotation
  .registers 3
  .line 611
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->val$tip:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 614
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->val$tip:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ordinal()I
    move-result v1
    iput v1, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showType:I
  .line 615
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    if-nez v0, :L0
    goto/16 :L6
  :L0
  .line 616
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$6;->$SwitchMap$com$kongzue$dialogx$dialogs$WaitDialog$TYPE:[I
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->val$tip:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L7
    const/4 v1, 2
    if-eq v0, v1, :L3
    const/4 v1, 3
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L1
    goto :L4
  :L1
  .line 627
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    invoke-interface { v0 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->error()V
    goto :L4
  :L2
  .line 624
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    invoke-interface { v0 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->warning()V
    goto :L4
  :L3
  .line 621
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    invoke-interface { v0 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->success()V
  :L4
  .line 631
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxProgress:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->getVisibility()I
    move-result v0
    if-nez v0, :L5
  .line 633
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    new-instance v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$1;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;)V
    invoke-interface { v0, v1 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->whenShowTick(Ljava/lang/Runnable;)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    return-void
  :L5
  .line 651
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 652
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->refreshView()V
  .line 653
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-wide v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->tipShowDuration:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L6
  .line 654
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8$2;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;)V
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-wide v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->tipShowDuration:J
    invoke-static { v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$4400(Ljava/lang/Runnable;J)V
  :L6
    return-void
  :L7
  .line 618
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->progressView:Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
    invoke-interface { v0 }, Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;->loading()V
    return-void
.end method
