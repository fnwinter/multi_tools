.class Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->doDismiss(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 748
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 751
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification;->me:Lcom/kongzue/dialogx/dialogs/PopNotification;
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8$1;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$8;)V
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
