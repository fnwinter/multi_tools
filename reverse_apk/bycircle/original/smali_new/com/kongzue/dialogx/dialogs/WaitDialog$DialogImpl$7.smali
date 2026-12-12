.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 526
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    return-void
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/WaitDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 567
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-nez p1, :L0
  .line 568
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object p1
  :L0
    if-nez p1, :L1
    return-void
  :L1
  .line 571
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
  .line 572
    sget v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideExitAnimRes:I
    if-eqz v1, :L2
  .line 573
    sget v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideExitAnimRes:I
  :L2
  .line 575
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customExitAnimResId:I
    if-eqz v1, :L3
  .line 576
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customExitAnimResId:I
  :L3
  .line 578
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 579
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
  .line 580
    sget v2, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideExitDuration:I
    if-ltz v2, :L4
  .line 581
    sget v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideExitDuration:I
    int-to-long v0, v0
  :L4
  .line 583
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$4200(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
    move-result-wide v2
    const-wide/16 v4, -1
    cmp-long v2, v2, v4
    if-eqz v2, :L5
  .line 584
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$4300(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
    move-result-wide v0
  :L5
  .line 586
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 587
    new-instance v2, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { p1, v2 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 588
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 590
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 v2, 0
  .line 591
    invoke-virtual { p1, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    new-instance v2, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
  .line 592
    invoke-virtual { p1, v2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 593
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    const/4 p1, 2
  .line 595
    new-array p1, p1, [F
    fill-array-data p1, :L6
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 596
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 597
    new-instance v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7$2;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7$2;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 603
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L6
  .array-data 4
    0t 0t -128t 63t
    0t 0t 0t 0t
  .end array-data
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
  .line 526
    check-cast p1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->doExitAnim(Lcom/kongzue/dialogx/dialogs/WaitDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/WaitDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 529
    sget p1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
  .line 530
    sget v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideEnterAnimRes:I
    if-eqz v0, :L0
  .line 531
    sget p1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideEnterAnimRes:I
  :L0
  .line 533
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customEnterAnimResId:I
    if-eqz v0, :L1
  .line 534
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->customEnterAnimResId:I
  :L1
  .line 536
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 537
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
  .line 538
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { p1, v2 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 539
    sget v2, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideEnterDuration:I
    if-ltz v2, :L2
  .line 540
    sget v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->overrideEnterDuration:I
    int-to-long v0, v0
  :L2
  .line 542
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$4000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-ltz v2, :L3
  .line 543
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$4100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)J
    move-result-wide v0
  :L3
  .line 545
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 546
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
    const/4 p1, 2
  .line 548
    new-array p1, p1, [F
    fill-array-data p1, :L4
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 549
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 550
    new-instance v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7$1;
    invoke-direct { v2, p0, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7$1;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 556
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  .line 558
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 559
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/high16 p2, 16256
  .line 560
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { p2 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
  .line 561
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 p2, 0
  .line 562
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    return-void
  :L4
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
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
  .line 526
    check-cast p1, Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$7;->doShowAnim(Lcom/kongzue/dialogx/dialogs/WaitDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
