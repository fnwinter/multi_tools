.class Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->doShowAnim(Lcom/kongzue/dialogx/dialogs/MessageDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;

.field final synthetic val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
  .line 772
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$1;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$1;->val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;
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
  .line 775
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$1;->val$animProgress:Lcom/kongzue/dialogx/util/ObjectRunnable;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-interface { v0, p1 }, Lcom/kongzue/dialogx/util/ObjectRunnable;->run(Ljava/lang/Object;)V
    return-void
.end method
