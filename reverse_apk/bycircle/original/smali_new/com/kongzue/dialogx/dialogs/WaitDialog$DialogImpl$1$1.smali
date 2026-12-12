.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;->onShow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 338
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 341
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 343
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1$1;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .line 350
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$1900(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  .line 351
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 353
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$2000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
    return-void
.end method
