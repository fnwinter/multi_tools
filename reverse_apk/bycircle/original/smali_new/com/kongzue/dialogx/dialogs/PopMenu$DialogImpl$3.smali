.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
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
  .line 337
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 341
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .line 347
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$900(Lcom/kongzue/dialogx/dialogs/PopMenu;)Landroidx/lifecycle/LifecycleRegistry;
    move-result-object v0
    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V
    return-void
.end method
