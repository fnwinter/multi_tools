.class Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "PopNotification.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/PopNotification;",
    ">;"
  }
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
  .line 766
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    return-void
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/PopNotification;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 786
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-nez p1, :L0
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$500(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object p1
    goto :L1
  :L0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
  :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
    if-nez v0, :L2
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_exit:I
    goto :L3
  :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification;->exitAnimResId:I
  :L3
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 787
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2800(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    if-eqz v0, :L4
  .line 788
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2900(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  :L4
    const/4 v0, 1
  .line 790
    invoke-virtual { p1, v0 }, Landroid/view/animation/Animation;->setFillAfter(Z)V
  .line 791
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V
  .line 793
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$500(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
  .line 794
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
  .line 795
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 796
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$3000(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v4
    cmp-long v1, v4, v2
    if-nez v1, :L5
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v4
    goto :L6
  :L5
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$3100(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v4
  :L6
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 798
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9$1;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 803
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$3200(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v4
    cmp-long p2, v4, v2
    if-nez p2, :L7
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide p1
    goto :L8
  :L7
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$3300(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide p1
  :L8
  .line 798
    invoke-static { v0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$3400(Ljava/lang/Runnable;J)V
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
  .line 766
    check-cast p1, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->doExitAnim(Lcom/kongzue/dialogx/dialogs/PopNotification;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/PopNotification;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/PopNotification;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 769
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget p2, p2, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
    if-nez p2, :L0
    sget p2, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_notification_enter:I
    goto :L1
  :L0
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    iget p2, p2, Lcom/kongzue/dialogx/dialogs/PopNotification;->enterAnimResId:I
  :L1
    invoke-static { p1, p2 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 770
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v0, 16384
    invoke-direct { p2, v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { p1, p2 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 771
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2400(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long p2, v0, v2
    if-eqz p2, :L2
  .line 772
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2500(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  :L2
    const/4 p2, 1
  .line 774
    invoke-virtual { p1, p2 }, Landroid/view/animation/Animation;->setFillAfter(Z)V
  .line 775
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$900(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Landroid/view/ViewGroup;
    move-result-object p2
    invoke-virtual { p2, p1 }, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V
  .line 777
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->access$500(Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
  .line 778
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2600(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v0
    cmp-long v0, v0, v2
    if-nez v0, :L3
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
    goto :L4
  :L3
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopNotification;->access$2700(Lcom/kongzue/dialogx/dialogs/PopNotification;)J
    move-result-wide v0
  :L4
    invoke-virtual { p2, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/high16 p2, 16256
  .line 779
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { p2 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
  .line 780
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/4 p2, 0
  .line 781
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
  .line 766
    check-cast p1, Lcom/kongzue/dialogx/dialogs/PopNotification;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopNotification$DialogImpl$9;->doShowAnim(Lcom/kongzue/dialogx/dialogs/PopNotification;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
