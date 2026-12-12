.class Lcom/kongzue/dialogx/dialogs/PopNotification$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification;->moveUp(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopNotification;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 860
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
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
  .registers 4
  .line 863
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$3500(Lcom/kongzue/dialogx/dialogs/PopNotification;)Z
    move-result v0
    if-nez v0, :L0
    goto :L2
  :L0
  .line 867
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v0
    if-eqz v0, :L1
  .line 868
    invoke-virtual { v0 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result v1
    if-eqz v1, :L1
  .line 869
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setY(F)V
  :L1
    return-void
  :L2
  .line 864
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
    return-void
.end method
