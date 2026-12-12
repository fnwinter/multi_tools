.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;
.super Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 295
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;-><init>()V
    return-void
.end method

.method public onDismiss()V
  .registers 3
  .line 308
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$702(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .line 309
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onDismiss(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 310
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v1, 0
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuListAdapter:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
  .line 311
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
  .line 312
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
  .line 313
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iput-object v1, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogLifecycleCallback:Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
  .line 314
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$800(Lcom/kongzue/dialogx/dialogs/PopMenu;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 315
    invoke-static { }, Ljava/lang/System;->gc()V
    return-void
.end method

.method public onShow()V
  .registers 3
  .line 298
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v1, 1
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$302(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .line 299
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$402(Lcom/kongzue/dialogx/dialogs/PopMenu;Z)Z
  .line 300
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$500(Lcom/kongzue/dialogx/dialogs/PopMenu;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
  .line 301
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$600(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .line 302
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getDialogLifecycleCallback()Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;->onShow(Lcom/kongzue/dialogx/interfaces/BaseDialog;)V
  .line 303
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
    return-void
.end method
