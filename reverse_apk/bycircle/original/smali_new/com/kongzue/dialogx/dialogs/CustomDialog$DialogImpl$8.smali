.class Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 434
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    return-void
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "customDialog",
      "animProgress"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 509
    sget p1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
  .line 510
    sget v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideExitAnimRes:I
    if-eqz v0, :L0
  .line 511
    sget p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideExitAnimRes:I
  :L0
  .line 513
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    if-eqz v0, :L1
  .line 514
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
  :L1
  .line 517
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    goto :L3
  :L2
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
  :L3
    invoke-static { v0, p1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 518
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v1
    iput-wide v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->exitAnimDurationTemp:J
  .line 519
    sget v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideExitDuration:I
    if-ltz v0, :L4
  .line 520
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    sget v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideExitDuration:I
    int-to-long v1, v1
    iput-wide v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->exitAnimDurationTemp:J
  :L4
  .line 522
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$1500(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-ltz v0, :L5
  .line 523
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$1600(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
    move-result-wide v1
    iput-wide v1, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->exitAnimDurationTemp:J
  :L5
  .line 525
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-wide v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->exitAnimDurationTemp:J
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 526
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
    const/4 p1, 2
  .line 528
    new-array p1, p1, [F
    fill-array-data p1, :L6
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 529
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-wide v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->exitAnimDurationTemp:J
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 530
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8$2;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8$2;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 536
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
      "customDialog",
      "animProgress"
    }
  .end annotation
  .registers 3
  .line 434
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->doExitAnim(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "customDialog",
      "animProgress"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 438
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
    if-ne p1, v0, :L6
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    if-ne p1, v0, :L6
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->baseView:Landroid/view/View;
    if-nez p1, :L6
  .line 441
    sget-object p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$6;->$SwitchMap$com$kongzue$dialogx$dialogs$CustomDialog$ALIGN:[I
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->align:Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$ALIGN;->ordinal()I
    move-result v0
    aget p1, p1, v0
    packed-switch p1, :L12
  :L0
    goto :L5
  :L1
  .line 453
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_bottom_enter:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  .line 454
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_bottom_exit:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    goto :L5
  :L2
  .line 467
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_right_enter:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  .line 468
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_right_exit:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    goto :L5
  :L3
  .line 460
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_left_enter:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  .line 461
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_left_exit:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
    goto :L5
  :L4
  .line 446
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_top_enter:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  .line 447
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_top_exit:I
    iput v0, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->exitAnimResId:I
  :L5
  .line 471
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 472
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v1, 16384
    invoke-direct { v0, v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { p1, v0 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
    goto :L9
  :L6
  .line 474
    sget p1, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_enter:I
  .line 475
    sget v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideEnterAnimRes:I
    if-eqz v0, :L7
  .line 476
    sget p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideEnterAnimRes:I
  :L7
  .line 478
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
    if-eqz v0, :L8
  .line 479
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->enterAnimResId:I
  :L8
  .line 481
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-static { v0, p1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  :L9
  .line 483
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v0
  .line 484
    sget v2, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideEnterDuration:I
    if-ltz v2, :L10
  .line 485
    sget v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->overrideEnterDuration:I
    int-to-long v0, v0
  :L10
  .line 487
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$1300(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-ltz v2, :L11
  .line 488
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->access$1400(Lcom/kongzue/dialogx/dialogs/CustomDialog;)J
    move-result-wide v0
  :L11
  .line 490
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 491
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setVisibility(I)V
  .line 492
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxCustom:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 494
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget v2, v2, Lcom/kongzue/dialogx/dialogs/CustomDialog;->maskColor:I
    invoke-virtual { p1, v2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBackgroundColor(I)V
    const/4 p1, 2
  .line 496
    new-array p1, p1, [F
    fill-array-data p1, :L13
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 497
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 498
    new-instance v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8$1;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8$1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 504
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L12
  .packed-switch 1
    :L4
    :L3
    :L4
    :L4
    :L4
    :L2
    :L1
    :L3
    :L1
    :L1
    :L1
    :L2
    :L0
    :L3
    :L3
    :L2
    :L2
  .end packed-switch
  :L13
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
      "customDialog",
      "animProgress"
    }
  .end annotation
  .registers 3
  .line 434
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$8;->doShowAnim(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
