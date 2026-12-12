.class Lcom/kongzue/dialogx/dialogs/PopTip$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip;->moveUp()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopTip;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopTip;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 744
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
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
  .line 747
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2800(Lcom/kongzue/dialogx/dialogs/PopTip;)Z
    move-result v0
    if-nez v0, :L0
    goto :L2
  :L0
  .line 751
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$2;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    if-eqz v0, :L1
  .line 752
    invoke-virtual { v0 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result v1
    if-eqz v1, :L1
  .line 753
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setY(F)V
  :L1
    return-void
  :L2
  .line 748
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
    return-void
.end method
