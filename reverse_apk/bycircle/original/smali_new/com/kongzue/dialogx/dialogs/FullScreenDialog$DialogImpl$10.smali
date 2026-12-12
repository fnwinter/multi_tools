.class Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;
.super Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->getDialogXAnimImpl()Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
    "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 383
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-direct { p0 }, Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;-><init>()V
    return-void
.end method

.method private isMatchParentHeightCustomView()Z
  .registers 4
  .line 397
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    const/4 v1, 0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 398
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->onBindView:Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/OnBindView;->getCustomView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-eqz v0, :L0
  .line 400
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v2, -1
    if-ne v0, v2, :L0
    const/4 v0, 1
    return v0
  :L0
    return v1
.end method

.method public doExitAnim(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 10
  .line 409
    sget p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->overrideExitDuration:I
    if-ltz p1, :L0
  .line 410
    sget p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->overrideExitDuration:I
    int-to-long v0, p1
    goto :L1
  :L0
    const-wide/16 v0, 300
  :L1
  .line 412
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$2200(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long p1, v2, v4
    if-ltz p1, :L2
  .line 413
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->access$2300(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)J
    move-result-wide v0
  :L2
  .line 416
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getY()F
    move-result v2
    iget-object v3, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object v3, v3, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxBkg:Landroid/widget/RelativeLayout;
    invoke-virtual { v3 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result v3
    int-to-float v3, v3
    const/4 v4, 2
    new-array v5, v4, [F
    const/4 v6, 0
    aput v2, v5, v6
    const/4 v2, 1
    aput v3, v5, v2
    const-string/jumbo v2, "y"
    invoke-static { p1, v2, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 417
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 418
    invoke-virtual { p1 }, Landroid/animation/ObjectAnimator;->start()V
  .line 420
    new-array p1, v4, [F
    fill-array-data p1, :L3
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 421
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 422
    new-instance v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10$1;
    invoke-direct { v0, p0, p2 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10$1;-><init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 428
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L3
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
  .line 383
    check-cast p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->doExitAnim(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method

.method public doShowAnim(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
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
      "Lcom/kongzue/dialogx/dialogs/FullScreenDialog;",
      "Lcom/kongzue/dialogx/util/ObjectRunnable<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 386
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxCustom:Landroid/widget/RelativeLayout;
    invoke-virtual { p1 }, Landroid/widget/RelativeLayout;->getHeight()I
    move-result p1
    if-eqz p1, :L1
  .line 387
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->isMatchParentHeightCustomView()Z
    move-result p2
    if-eqz p2, :L0
    goto :L1
  :L0
  .line 392
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-static { p2, p1 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->access$2100(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;I)V
    return-void
  :L1
  .line 390
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->this$1:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    iget-object p2, p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getSafeHeight()F
    move-result p2
    float-to-int p2, p2
    invoke-static { p1, p2 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->access$2100(Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;I)V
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
  .line 383
    check-cast p1, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl$10;->doShowAnim(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;Lcom/kongzue/dialogx/util/ObjectRunnable;)V
    return-void
.end method
