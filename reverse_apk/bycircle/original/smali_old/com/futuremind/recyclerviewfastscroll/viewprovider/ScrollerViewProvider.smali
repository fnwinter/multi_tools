.class public abstract Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
.super Ljava/lang/Object;
.source "ScrollerViewProvider.java"

.field private bubbleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;

.field private handleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;

.field private scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->bubbleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->provideBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    iput-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->bubbleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
  :L0
  .line 71
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->bubbleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    return-object v0
.end method

.method public abstract getBubbleOffset()I
.end method

.method protected getContext()Landroid/content/Context;
  .registers 2
  .line 26
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-virtual { v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
.end method

.method protected getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
  .registers 2
  .line 65
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->handleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->provideHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    iput-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->handleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
  :L0
  .line 66
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->handleBehavior:Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    return-object v0
.end method

.method protected getScroller()Lcom/futuremind/recyclerviewfastscroll/FastScroller;
  .registers 2
  .line 30
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    return-object v0
.end method

.method public onHandleGrabbed()V
  .registers 2
  .line 75
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onHandleGrabbed()V
  :L0
  .line 76
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onHandleGrabbed()V
  :L1
    return-void
.end method

.method public onHandleReleased()V
  .registers 2
  .line 80
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onHandleReleased()V
  :L0
  .line 81
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onHandleReleased()V
  :L1
    return-void
.end method

.method public onScrollFinished()V
  .registers 2
  .line 90
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onScrollFinished()V
  :L0
  .line 91
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onScrollFinished()V
  :L1
    return-void
.end method

.method public onScrollStarted()V
  .registers 2
  .line 85
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onScrollStarted()V
  :L0
  .line 86
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->getBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
    move-result-object v0
    invoke-interface { v0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;->onScrollStarted()V
  :L1
    return-void
.end method

.method protected abstract provideBubbleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
.end method

.method public abstract provideBubbleTextView()Landroid/widget/TextView;
.end method

.method public abstract provideBubbleView(Landroid/view/ViewGroup;)Landroid/view/View;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "container"
    }
  .end annotation
.end method

.method protected abstract provideHandleBehavior()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ViewBehavior;
.end method

.method public abstract provideHandleView(Landroid/view/ViewGroup;)Landroid/view/View;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "container"
    }
  .end annotation
.end method

.method public setFastScroller(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scroller"
    }
  .end annotation
  .registers 2
  .line 22
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    return-void
.end method
