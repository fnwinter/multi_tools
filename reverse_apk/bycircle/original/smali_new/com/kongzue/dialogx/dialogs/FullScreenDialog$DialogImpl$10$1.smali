.class Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10$1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->doExitAnim(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;

.field final synthetic val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
  .line 422
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10$1;->this$2:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10$1;->val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 3
  .line 425
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10$1;->val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-interface { v0, p1 }, Lcom/kongzue/dialogx/util/ObjectRunnable;->run(Ljava/lang/Object;)V
    return-void
.end method
