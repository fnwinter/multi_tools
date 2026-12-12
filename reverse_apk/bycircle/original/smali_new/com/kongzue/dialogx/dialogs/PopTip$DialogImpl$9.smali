.class Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/PopTip;",
    ">;"
  }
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
  .line 652
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    return-void
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/PopTip;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "animProgress"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 672
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-nez p1, :L0
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object p1
    goto :L1
  :L0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
  :L1
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
    if-nez p2, :L2
    sget p2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    goto :L3
  :L2
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip;->exitAnimResId:I
  :L3
    invoke-static { p1, p2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 673
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2100(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long p2, v0, v2
    if-eqz p2, :L4
  .line 674
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2200(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  :L4
    const/4 p2, 1
  .line 676
    invoke-virtual { p1, p2 }, Landroid/view/animation/Animation;->setFillAfter(Z)V
  .line 677
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { p2, p1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 679
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    const/4 v0, 0
  .line 680
    invoke-virtual { p2, v0 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
  .line 681
    invoke-virtual { p2, v0 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 682
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2300(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
    cmp-long v0, v0, v2
    if-nez v0, :L5
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
    goto :L6
  :L5
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2400(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
  :L6
    invoke-virtual { p2, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 684
    new-instance p2, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p2, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9$1;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;)V
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 689
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2600(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v4
    cmp-long v1, v4, v2
    if-nez v1, :L7
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v1
    goto :L8
  :L7
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2700(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v1
  :L8
  .line 684
    invoke-virtual { p2, v0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public bridge synthetic doExitAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "dialog",
      "animProgress"
    }
  .end annotation
  .registers 3
  .line 652
    check-cast p1, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->doExitAnim(Lcom/kongzue/dialogx/dialogs/PopTip;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/PopTip;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "animProgress"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/dialogs/PopTip;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 655
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
    if-nez p2, :L0
    sget p2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    goto :L1
  :L0
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip;->enterAnimResId:I
  :L1
    invoke-static { p1, p2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 656
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v0, 16384
    invoke-direct { p2, v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { p1, p2 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 657
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1700(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long p2, v0, v2
    if-eqz p2, :L2
  .line 658
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1800(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  :L2
    const/4 p2, 1
  .line 660
    invoke-virtual { p1, p2 }, Landroid/view/animation/Animation;->setFillAfter(Z)V
  .line 661
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxBody:Landroid/widget/LinearLayout;
    invoke-virtual { p2, p1 }, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 663
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
  .line 664
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$1900(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
    cmp-long v0, v0, v2
    if-nez v0, :L3
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
    goto :L4
  :L3
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopTip;->access$2000(Lcom/kongzue/dialogx/dialogs/PopTip;)J
    move-result-wide v0
  :L4
    invoke-virtual { p2, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/high16 p2, 16256
  .line 665
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { p2 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
  .line 666
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 p2, 0
  .line 667
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    return-void
.end method

.method public bridge synthetic doShowAnim(Ljava/lang/Object;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "dialog",
      "animProgress"
    }
  .end annotation
  .registers 3
  .line 652
    check-cast p1, Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$9;->doShowAnim(Lcom/kongzue/dialogx/dialogs/PopTip;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
