.class Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$8;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->doDismiss(Landroid/view/View;)V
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
  .line 641
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 644
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;->doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
