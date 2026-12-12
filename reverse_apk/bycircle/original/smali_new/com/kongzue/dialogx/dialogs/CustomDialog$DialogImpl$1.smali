.class Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;
.super Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 179
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;-><init>()V
    return-void
.end method

.method public onDismiss()V
  .registers 3
  .line 195
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$402(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .line 196
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 197
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 v1, 0
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
  .line 198
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 199
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$500(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 200
    invoke-static { }, Ljava/lang/System;->gc()V
    return-void
.end method

.method public onShow()V
  .registers 3
  .line 182
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$002(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .line 183
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$102(Lcom/kongzue/dialogx/dialogs/CustomDialog;Z)Z
  .line 185
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$200(Lcom/kongzue/dialogx/dialogs/CustomDialog;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 187
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 188
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$300(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .line 190
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setVisibility(I)V
    return-void
.end method
