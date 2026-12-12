.class Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->doExitAnim(Lcom/kongzue/dialogx/dialogs/PopTip;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 684
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 687
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2500(Lcom/kongzue/dialogx/dialogs/PopTip;)V
    return-void
.end method
