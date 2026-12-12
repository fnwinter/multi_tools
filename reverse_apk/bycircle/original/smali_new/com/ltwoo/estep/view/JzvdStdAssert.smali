.class public Lcom/ltwoo/estep/view/JzvdStdAssert;
.super Lcn/jzvd/JzvdStd;
.source "JzvdStdAssert.java"

.method public static synthetic $r8$lambda$gyHCn4jpP0agNT\u002d_bLRV9O2Qdbo(Lcom/ltwoo/estep/view/JzvdStdAssert;)V
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/JzvdStdAssert;->lambda$dissmissControlView$0()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 2
  .line 12
    invoke-direct { p0, p1 }, Lcn/jzvd/JzvdStd;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 3
  .line 22
    invoke-direct { p0, p1, p2 }, Lcn/jzvd/JzvdStd;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private synthetic lambda$dissmissControlView$0()V
  .registers 3
  .line 47
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->bottomContainer:Landroid/view/ViewGroup;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 48
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->topContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 49
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->startButton:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
.end method

.method public changeUiToComplete()V
  .registers 3
  .line 27
    invoke-super { p0 }, Lcn/jzvd/JzvdStd;->changeUiToComplete()V
  .line 28
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->bottomContainer:Landroid/view/ViewGroup;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 29
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  .line 30
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->loadingProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setVisibility(I)V
    return-void
.end method

.method public changeUiToPreparing()V
  .registers 3
  .line 35
    invoke-super { p0 }, Lcn/jzvd/JzvdStd;->changeUiToPreparing()V
  .line 36
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->bottomContainer:Landroid/view/ViewGroup;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 37
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  .line 38
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->loadingProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setVisibility(I)V
    return-void
.end method

.method public dissmissControlView()V
  .registers 3
  .line 43
    iget v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->state:I
    if-eqz v0, :L0
    iget v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->state:I
    const/16 v1, 8
    if-eq v0, v1, :L0
    iget v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->state:I
    const/4 v1, 7
    if-eq v0, v1, :L0
  .line 46
    new-instance v0, Lcom/ltwoo/estep/view/JzvdStdAssert$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/JzvdStdAssert$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/view/JzvdStdAssert;)V
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/view/JzvdStdAssert;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method

.method public onPrepared()V
  .registers 3
    const/4 v0, 4
  .line 57
    iput v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->state:I
  .line 58
    iget-boolean v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->preloading:Z
    if-nez v0, :L0
  .line 59
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->mediaInterface:Lcn/jzvd/JZMediaInterface;
    invoke-virtual { v0 }, Lcn/jzvd/JZMediaInterface;->start()V
    const/4 v0, 0
  .line 60
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->preloading:Z
  :L0
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/JzvdStdAssert;->onStatePlaying()V
  .line 63
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->fullscreenButton:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 64
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->bottomContainer:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 65
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->bottomProgressBar:Landroid/widget/ProgressBar;
    invoke-virtual { v0, v1 }, Landroid/widget/ProgressBar;->setVisibility(I)V
    return-void
.end method

.method public onStateAutoComplete()V
  .registers 1
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/JzvdStdAssert;->startVideoAfterPreloading()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "v",
      "event"
    }
  .end annotation
  .registers 3
    const/4 p1, 0
    return p1
.end method

.method public updateStartImage()V
  .registers 3
  .line 17
    invoke-super { p0 }, Lcn/jzvd/JzvdStd;->updateStartImage()V
  .line 18
    iget-object v0, p0, Lcom/ltwoo/estep/view/JzvdStdAssert;->startButton:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
.end method
