.class Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->doExitAnim(Lcom/kongzue/dialogx/dialogs/PopNotification;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;

.field final synthetic val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$2",
      "val$animProgress"
    }
  .end annotation
  .registers 3
  .line 798
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9$1;->this$2:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9$1;->val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 801
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9$1;->val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;
    const/4 v1, 0
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/kongzue/dialogx/util/ObjectRunnable;->run(Ljava/lang/Object;)V
    return-void
.end method
