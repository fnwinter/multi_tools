.class Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;
.super Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 478
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;-><init>()V
    return-void
.end method

.method public onDismiss()V
  .registers 3
  .line 491
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    if-eqz v0, :L0
    sget-object v0, Lcom/kongzue/dialogx/dialogs/PopTip;->popTipList:Ljava/util/List;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L0
  .line 492
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$602(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .line 493
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 494
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v1, 0
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
  .line 495
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$700(Lcom/kongzue/dialogx/dialogs/PopTip;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 496
    invoke-static { }, Ljava/lang/System;->gc()V
    return-void
.end method

.method public onShow()V
  .registers 3
  .line 481
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$202(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .line 482
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$302(Lcom/kongzue/dialogx/dialogs/PopTip;Z)Z
  .line 483
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$400(Lcom/kongzue/dialogx/dialogs/PopTip;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 484
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setAlpha(F)V
  .line 485
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$500(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  .line 486
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
    return-void
.end method
