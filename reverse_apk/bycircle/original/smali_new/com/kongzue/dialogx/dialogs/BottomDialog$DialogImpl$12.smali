.class Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 646
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    return-void
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 696
    sget p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->overrideExitDuration:I
    if-ltz p1, :L0
  .line 697
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    sget v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->overrideExitDuration:I
    int-to-long v0, v0
    iput-wide v0, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->exitAnimDurationTemp:J
  :L0
  .line 699
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$4400(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-ltz p1, :L1
  .line 700
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$4500(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
    move-result-wide v0
    iput-wide v0, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->exitAnimDurationTemp:J
  :L1
  .line 703
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->getY()F
    move-result v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v1 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result v1
    int-to-float v1, v1
    const/4 v2, 2
    new-array v3, v2, [F
    const/4 v4, 0
    aput v0, v3, v4
    const/4 v0, 1
    aput v1, v3, v0
    const-string/jumbo v0, "y"
    invoke-static { p1, v0, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 704
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-wide v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->exitAnimDurationTemp:J
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 705
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
  .line 707
    new-array p1, v2, [F
    fill-array-data p1, :L2
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 708
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-wide v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->exitAnimDurationTemp:J
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 709
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12$2;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12$2;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 715
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L2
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
  .line 646
    check-cast p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->doExitAnim(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/BottomDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 12
  .line 652
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->isAllowInterceptTouch()Z
    move-result p1
    const/4 v0, 0
    const/high16 v1, 16256
    const/4 v2, 0
    if-eqz p1, :L2
  .line 653
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    cmpl-float p1, p1, v2
    if-lez p1, :L0
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    cmpg-float p1, p1, v1
    if-gtz p1, :L0
  .line 654
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result p1
    int-to-float p1, p1
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v2 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v1, v2
    goto :L1
  :L0
  .line 655
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    cmpl-float p1, p1, v1
    if-lez p1, :L6
  .line 656
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result p1
    int-to-float p1, p1
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  :L1
    sub-float v2, p1, v1
    goto :L6
  :L2
  .line 659
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    cmpl-float p1, p1, v2
    if-lez p1, :L3
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    cmpg-float p1, p1, v1
    if-gtz p1, :L3
  .line 660
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result p1
    int-to-float p1, p1
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v2 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v1, v2
    goto :L4
  :L3
  .line 661
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
    cmpl-float p1, p1, v1
    if-lez p1, :L5
  .line 662
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result p1
    int-to-float p1, p1
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->bottomDialogMaxHeight:F
  :L4
    sub-float v2, p1, v1
  :L5
  .line 664
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    float-to-int v1, v2
    invoke-virtual { p1, v0, v0, v0, v1 }, Landroid/widget/RelativeLayout;->setPadding(IIII)V
  :L6
  .line 668
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v1 }, Landroid/widget/RelativeLayout;->getY()F
    move-result v1
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v4, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 669
    invoke-virtual { v4 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getUnsafePlace()Landroid/graphics/Rect;
    move-result-object v4
    iget v4, v4, Landroid/graphics/Rect;->top:I
    int-to-float v4, v4
    add-float/2addr v4, v2
    iput v4, v3, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->bkgEnterAimY:F
    const/4 v2, 2
    new-array v3, v2, [F
    aput v1, v3, v0
    const/4 v0, 1
    aput v4, v3, v0
  .line 668
    const-string/jumbo v1, "y"
    invoke-static { p1, v1, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 671
    sget v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->overrideEnterDuration:I
    if-ltz v1, :L7
  .line 672
    sget v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->overrideEnterDuration:I
    int-to-long v3, v1
    goto :L8
  :L7
    const-wide/16 v3, 300
  :L8
  .line 674
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$4200(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
    move-result-wide v5
    const-wide/16 v7, 0
    cmp-long v1, v5, v7
    if-ltz v1, :L9
  .line 675
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->access$4300(Lcom/kongzue/dialogx/dialogs/BottomDialog;)J
    move-result-wide v3
  :L9
  .line 677
    invoke-virtual { p1, v3, v4 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 678
    invoke-virtual { p1, v0 }, Landroid/animation/ObjectAnimator;->setAutoCancel(Z)V
  .line 679
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v1, 16384
    invoke-direct { v0, v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { p1, v0 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 680
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
  .line 683
    new-array p1, v2, [F
    fill-array-data p1, :L10
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 684
    invoke-virtual { p1, v3, v4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 685
    new-instance v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12$1;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12$1;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 691
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L10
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
  .line 646
    check-cast p1, Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$12;->doShowAnim(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
