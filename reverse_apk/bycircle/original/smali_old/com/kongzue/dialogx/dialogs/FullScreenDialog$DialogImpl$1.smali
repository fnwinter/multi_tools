.class Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;
.super Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 165
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;-><init>()V
    return-void
.end method

.method public onDismiss()V
  .registers 3
  .line 179
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$502(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .line 180
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 181
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->access$602(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;)Lcom/kongzue/dialogx/util/FullScreenDialogTouchEventInterceptor;
  .line 182
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
  .line 183
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 184
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$700(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 185
    invoke-static { }, Ljava/lang/System;->gc()V
    return-void
.end method

.method public onShow()V
  .registers 3
  .line 168
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$102(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .line 169
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$202(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Z)Z
  .line 171
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$300(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 172
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$400(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  .line 174
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->me:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
    return-void
.end method
