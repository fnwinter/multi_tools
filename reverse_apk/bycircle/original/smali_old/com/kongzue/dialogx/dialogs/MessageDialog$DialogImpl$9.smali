.class Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 748
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    return-void
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/MessageDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 783
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6500(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->exitAnimResId()I
    move-result p1
    if-nez p1, :L0
    sget p1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    goto :L1
  :L0
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6600(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->exitAnimResId()I
    move-result p1
  :L1
  .line 784
    sget v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideExitAnimRes:I
    if-eqz v0, :L2
  .line 785
    sget p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideExitAnimRes:I
  :L2
  .line 787
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customExitAnimResId:I
    if-eqz v0, :L3
  .line 788
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customExitAnimResId:I
  :L3
  .line 790
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 791
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
  .line 792
    new-instance v2, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    invoke-virtual { p1, v2 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 793
    sget v2, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideExitDuration:I
    if-ltz v2, :L4
  .line 794
    sget v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideExitDuration:I
    int-to-long v0, v0
  :L4
  .line 796
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6700(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-ltz v2, :L5
  .line 797
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6800(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
    move-result-wide v0
  :L5
  .line 799
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 800
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
    const/4 p1, 2
  .line 802
    new-array p1, p1, [F
    fill-array-data p1, :L6
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 803
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 804
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$2;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$2;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 810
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
  .line 748
    check-cast p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->doExitAnim(Lcom/kongzue/dialogx/dialogs/MessageDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/MessageDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/MessageDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 751
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6100(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->enterAnimResId()I
    move-result p1
    if-nez p1, :L0
    sget p1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    goto :L1
  :L0
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6200(Lcom/kongzue/dialogx/dialogs/MessageDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->enterAnimResId()I
    move-result p1
  :L1
  .line 752
    sget v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideEnterAnimRes:I
    if-eqz v0, :L2
  .line 753
    sget p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideEnterAnimRes:I
  :L2
  .line 755
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customEnterAnimResId:I
    if-eqz v0, :L3
  .line 756
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->customEnterAnimResId:I
  :L3
  .line 758
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 759
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
  .line 760
    sget v2, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideEnterDuration:I
    if-ltz v2, :L4
  .line 761
    sget v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->overrideEnterDuration:I
    int-to-long v0, v0
  :L4
  .line 763
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6300(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-ltz v2, :L5
  .line 764
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$6400(Lcom/kongzue/dialogx/dialogs/MessageDialog;)J
    move-result-wide v0
  :L5
  .line 766
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 767
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-virtual { p1, v2 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 768
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
    const/4 p1, 2
  .line 770
    new-array p1, p1, [F
    fill-array-data p1, :L6
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 771
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 772
    new-instance v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$1;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9$1;-><init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 778
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L6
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
  .line 748
    check-cast p1, Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$9;->doShowAnim(Lcom/kongzue/dialogx/dialogs/MessageDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
