.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/PopMenu;",
    ">;"
  }
.end annotation

.field selectMenuIndex:I

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 474
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    const/4 p1, -1
  .line 476
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->selectMenuIndex:I
    return-void
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/PopMenu;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 677
    sget-wide v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overrideExitDuration:J
    const-wide/16 v2, -1
    cmp-long p1, v0, v2
    if-eqz p1, :L0
  .line 678
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    sget-wide v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overrideExitDuration:J
    invoke-static { p1, v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2702(Lcom/kongzue/dialogx/dialogs/PopMenu;J)J
  :L0
  .line 680
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
    if-nez p1, :L1
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object p1
    goto :L2
  :L1
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object p1
  :L2
    sget v0, Lcom/kongzue/dialogx/R$anim;->anim_dialogx_default_exit:I
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
  .line 681
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2800(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v0
    cmp-long v0, v0, v2
    if-eqz v0, :L3
  .line 682
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2900(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  :L3
  .line 684
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 686
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
  .line 687
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
  .line 688
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 689
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$3000(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v4
    cmp-long v1, v4, v2
    if-nez v1, :L4
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v4
    goto :L5
  :L4
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$3100(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v4
  :L5
    invoke-virtual { v0, v4, v5 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    const/4 v0, 2
  .line 691
    new-array v0, v0, [F
    fill-array-data v0, :L8
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 692
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$3200(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v4
    cmp-long v1, v4, v2
    if-nez v1, :L6
    invoke-virtual { p1 }, Landroid/view/animation/Animation;->getDuration()J
    move-result-wide v1
    goto :L7
  :L6
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$3300(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v1
  :L7
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 693
    new-instance p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$4;
    invoke-direct { p1, p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$4;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { v0, p1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 699
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L8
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
  .line 474
    check-cast p1, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->doExitAnim(Lcom/kongzue/dialogx/dialogs/PopMenu;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/PopMenu;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/PopMenu;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 16
  .line 480
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1800(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long p1, v0, v2
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$1900(Lcom/kongzue/dialogx/dialogs/PopMenu;)J
    move-result-wide v0
    goto :L2
  :L0
    sget-wide v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overrideEnterDuration:J
    cmp-long p1, v0, v2
    if-nez p1, :L1
    const-wide/16 v0, 150
    goto :L2
  :L1
    sget-wide v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->overrideEnterDuration:J
  :L2
  .line 482
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    const/4 v2, -1
    const/4 v3, 2
    const/4 v4, 0
    if-eqz p1, :L34
  .line 484
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2000(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
    move-result p1
  .line 485
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    const/4 v5, 1
    iput v5, p2, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 487
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-boolean p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/high16 v6, 16384
    if-eqz p2, :L5
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->isCanScroll()Z
    move-result p2
    if-nez p2, :L5
  .line 488
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    instance-of p2, p2, Landroid/widget/TextView;
    if-eqz p2, :L4
  .line 489
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    check-cast p2, Landroid/widget/TextView;
    invoke-virtual { p2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p2
  .line 490
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
    invoke-interface { v7 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v7
  :L3
    invoke-interface { v7 }, Ljava/util/Iterator;->hasNext()Z
    move-result v8
    if-eqz v8, :L4
    invoke-interface { v7 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/CharSequence;
  .line 491
    invoke-virtual { v8 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-static { v9, p2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v9
    if-eqz v9, :L3
  .line 492
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
    invoke-interface { p2, v8 }, Ljava/util/List;->indexOf(Ljava/lang/Object;)I
    move-result p2
    iput p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->selectMenuIndex:I
  :L4
  .line 498
    iget p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->selectMenuIndex:I
    if-eq p2, v2, :L5
  .line 499
    new-array p2, v3, [I
  .line 500
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
    move-result-object v7
    iget v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->selectMenuIndex:I
    invoke-virtual { v7, v8 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getChildAt(I)Landroid/view/View;
    move-result-object v7
    if-eqz v7, :L5
  .line 501
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v7 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
    move-result-object v7
    iget v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->selectMenuIndex:I
    invoke-virtual { v7, v8 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getChildAt(I)Landroid/view/View;
    move-result-object v7
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
  .line 502
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v8 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/PopMenuListView;
    move-result-object v8
    iget v9, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->selectMenuIndex:I
    invoke-virtual { v8, v9 }, Lcom/kongzue/dialogx/util/views/PopMenuListView;->getChildAt(I)Landroid/view/View;
    move-result-object v8
    invoke-virtual { v8, p2 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 503
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v8 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v8
    iget-object v9, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v9, v9, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v9, v9, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
    aget v9, v9, v5
    int-to-float v9, v9
    iget-object v10, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v10, v10, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v10, v10, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v10 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v10
    int-to-float v10, v10
    div-float/2addr v10, v6
    add-float/2addr v9, v10
    aget p2, p2, v5
    int-to-float p2, p2
    iget-object v10, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v10 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v10
    invoke-virtual { v10 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v10
    sub-float/2addr p2, v10
    sub-float/2addr v9, p2
    int-to-float p2, v7
    div-float/2addr p2, v6
    sub-float/2addr v9, p2
    invoke-virtual { v8, v9 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
  :L5
  .line 509
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
    aget p2, p2, v4
  .line 510
    iget-object v7, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v7, v7, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseViewLoc:[I
    aget v7, v7, v5
  .line 512
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu;->alignGravity:I
    if-eq v8, v2, :L31
  .line 513
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/16 v9, 16
    invoke-virtual { v8, v9 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v8
    if-eqz v8, :L6
  .line 514
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v8
    div-int/2addr v8, v3
    add-int/2addr v8, v7
    iget-object v9, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v9 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v9
    invoke-virtual { v9 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v9
    div-int/2addr v9, v3
    sub-int/2addr v8, v9
    invoke-static { v4, v8 }, Ljava/lang/Math;->max(II)I
    move-result v8
    goto :L7
  :L6
    move v8, v4
  :L7
  .line 516
    iget-object v9, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v9, v9, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v9, v5 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v5
    if-eqz v5, :L10
  .line 517
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 518
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v5
    if-lez v5, :L8
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v5
    div-int/2addr v5, v3
    iget-object v9, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v9, v9, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v9 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v9
    div-int/2addr v9, v3
    sub-int/2addr v5, v9
    goto :L9
  :L8
    move v5, v4
  :L9
    add-int/2addr v5, p2
  .line 517
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
    goto :L11
  :L10
    move v5, v4
  :L11
  .line 521
    iget-object v9, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v9, v9, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/16 v10, 17
    invoke-virtual { v9, v10 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v9
    if-eqz v9, :L14
  .line 522
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 523
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v5
    if-lez v5, :L12
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v5
    div-int/2addr v5, v3
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v8 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v8
    div-int/2addr v8, v3
    sub-int/2addr v5, v8
    goto :L13
  :L12
    move v5, v4
  :L13
    add-int/2addr v5, p2
  .line 522
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 525
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v8
    div-int/2addr v8, v3
    add-int/2addr v8, v7
    iget-object v9, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v9 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v9
    invoke-virtual { v9 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v9
    div-int/2addr v9, v3
    sub-int/2addr v8, v9
    invoke-static { v4, v8 }, Ljava/lang/Math;->max(II)I
    move-result v8
  :L14
  .line 527
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-boolean v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu;->overlayBaseView:Z
    const/16 v9, 80
    const/4 v10, 5
    const/4 v11, 3
    const/16 v12, 48
    if-eqz v3, :L20
  .line 529
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3, v12 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v3
    if-eqz v3, :L15
  .line 530
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v3
    sub-int v3, v7, v3
    iget-object v8, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v8, v8, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v8 }, Landroid/view/View;->getHeight()I
    move-result v8
    add-int/2addr v8, v3
  :L15
  .line 532
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3, v11 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v3
    if-eqz v3, :L16
    move v5, p2
  :L16
  .line 535
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3, v10 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v3
    if-eqz v3, :L19
  .line 536
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v3
    if-lez v3, :L17
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu;->width:I
    sub-int/2addr v3, v5
    goto :L18
  :L17
    move v3, v4
  :L18
    add-int v5, p2, v3
  :L19
  .line 538
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p2, v9 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result p2
    if-eqz p2, :L24
    goto :L25
  :L20
  .line 542
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3, v12 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v3
    if-eqz v3, :L21
  .line 543
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v3
    sub-int v3, v7, v3
    invoke-static { v4, v3 }, Ljava/lang/Math;->max(II)I
    move-result v8
  :L21
  .line 545
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3, v11 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v3
    if-eqz v3, :L22
  .line 546
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v3
    sub-int v3, p2, v3
    invoke-static { v4, v3 }, Ljava/lang/Math;->max(II)I
    move-result v5
  :L22
  .line 548
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v3, v10 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result v3
    if-eqz v3, :L23
  .line 549
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getWidth()I
    move-result v3
    add-int/2addr p2, v3
    invoke-static { v4, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
    move v5, p2
  :L23
  .line 551
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p2, v9 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isAlignGravity(I)Z
    move-result p2
    if-eqz p2, :L24
  .line 552
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->baseView:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getHeight()I
    move-result p2
    add-int/2addr v7, p2
    invoke-static { v4, v7 }, Ljava/lang/Math;->max(II)I
    move-result v7
    goto :L25
  :L24
    move v7, v8
  :L25
  .line 555
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-boolean p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->offScreen:Z
    if-nez p2, :L29
    if-gez v5, :L26
    move v5, v4
  :L26
  .line 559
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result p2
    add-int/2addr p2, v5
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getWidth()I
    move-result v3
    if-le p2, v3, :L27
  .line 560
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getWidth()I
    move-result p2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v3
    sub-int/2addr p2, v3
    move v5, p2
  :L27
    if-gez v7, :L28
    move v7, v4
  :L28
  .line 565
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result p2
    add-int/2addr p2, v7
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result v3
    if-le p2, v3, :L29
  .line 566
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$000(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getHeight()I
    move-result p2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getHeight()I
    move-result v3
    sub-int v7, p2, v3
  :L29
    if-eqz v5, :L30
  .line 570
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    int-to-float v3, v5
    invoke-virtual { p2, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setX(F)V
  :L30
    if-eqz v7, :L31
  .line 571
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    int-to-float v3, v7
    invoke-virtual { p2, v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setY(F)V
  :L31
  .line 575
    new-instance p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;
    invoke-direct { p2, p0, p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$1;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;I)V
  .line 612
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v3, v6 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { p2, v3 }, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V
  .line 613
    invoke-virtual { p2, v0, v1 }, Landroid/view/animation/Animation;->setDuration(J)V
  .line 614
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v0
    invoke-virtual { v0, p2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V
  .line 615
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p2
    invoke-virtual { p2, v4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setVisibility(I)V
  .line 618
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object p2
    if-eqz p2, :L37
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 619
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object p2
    if-eqz p2, :L37
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
  .line 620
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackground()Z
    move-result p2
    if-eqz p2, :L37
  .line 622
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getResources()Landroid/content/res/Resources;
    move-result-object p2
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurForwardColorRes(Z)I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p2
  .line 623
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    new-instance v1, Lcom/kongzue/dialogx/util/views/BlurView;
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v3 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v3
    const/4 v5, 0
    invoke-direct { v1, v3, v5 }, Lcom/kongzue/dialogx/util/views/BlurView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2202(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;Lcom/kongzue/dialogx/util/views/BlurView;)Lcom/kongzue/dialogx/util/views/BlurView;
  .line 624
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getWidth()I
    move-result v1
    invoke-direct { v0, v1, p1 }, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V
  .line 625
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object p1
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2300(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
    move-result v1
    if-ne v1, v2, :L32
    goto :L33
  :L32
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$2400(Lcom/kongzue/dialogx/dialogs/PopMenu;)I
    move-result p2
  :L33
    invoke-virtual { p1, p2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOverlayColor(I)V
  .line 626
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object p1
    const-string p2, "blurView"
    invoke-virtual { p1, p2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setTag(Ljava/lang/Object;)V
  .line 627
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object p1
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getStyle()Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;->blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;->blurBackgroundRoundRadiusPx()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setRadiusPx(F)V
  .line 628
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$2200(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/BlurView;
    move-result-object p2
    invoke-virtual { p1, p2, v4, v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    goto/16 :L37
  :L34
  .line 632
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v5, 13
  .line 633
    invoke-virtual { p1, v5 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 634
    iget-object v5, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v5, v5, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v5 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v5
    if-ne v5, v2, :L35
    goto :L36
  :L35
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getWidth()I
    move-result v2
  :L36
    iput v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 635
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/high16 v5, 16968
    invoke-virtual { v2, v5 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dip2px(F)I
    move-result v2
    iput v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I
  .line 636
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { v2, v5 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dip2px(F)I
    move-result v2
    iput v2, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I
  .line 637
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { v2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object v2
    invoke-virtual { v2, p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 638
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    const/4 v2, 0
    invoke-virtual { p1, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setAlpha(F)V
  .line 640
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    const/high16 v5, 16800
    invoke-virtual { v2, v5 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dip2px(F)I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { p1, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setElevation(F)V
  .line 642
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    invoke-virtual { p1, v4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setVisibility(I)V
  .line 643
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/high16 v2, 16256
    invoke-virtual { p1, v2 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
  .line 644
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->access$100(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    move-result-object p1
    new-instance v2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;
    invoke-direct { v2, p0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$2;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;)V
    invoke-virtual { p1, v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->post(Ljava/lang/Runnable;)Z
  .line 663
    new-array p1, v3, [F
    fill-array-data p1, :L38
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 664
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 665
    new-instance v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$3;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8$3;-><init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 671
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  :L37
    return-void
  :L38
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
  .line 474
    check-cast p1, Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$8;->doShowAnim(Lcom/kongzue/dialogx/dialogs/PopMenu;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
