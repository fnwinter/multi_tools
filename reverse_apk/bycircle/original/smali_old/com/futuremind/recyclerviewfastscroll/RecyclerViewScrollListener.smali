.class public Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "RecyclerViewScrollListener.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener$ScrollerListener;
  }
.end annotation

.field listeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener$ScrollerListener;",
      ">;"
    }
  .end annotation
.end field

.field oldScrollState:I

.field private final scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;

.method public constructor <init>(Lcom/futuremind/recyclerviewfastscroll/FastScroller;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "scroller"
    }
  .end annotation
  .registers 3
  .line 19
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V
  .line 16
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->listeners:Ljava/util/List;
    const/4 v0, 0
  .line 17
    iput v0, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->oldScrollState:I
  .line 20
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    return-void
.end method

.method public addScrollerListener(Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener$ScrollerListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "listener"
    }
  .end annotation
  .registers 3
  .line 24
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->listeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public notifyListeners(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "relativePos"
    }
  .end annotation
  .registers 4
  .line 63
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->listeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener$ScrollerListener;
    invoke-interface { v1, p1 }, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener$ScrollerListener;->onScroll(F)V
    goto :L0
  :L1
    return-void
.end method

.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "recyclerView",
      "newScrollState"
    }
  .end annotation
  .registers 3
  .line 29
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    if-nez p2, :L0
  .line 30
    iget p1, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->oldScrollState:I
    if-eqz p1, :L0
  .line 31
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getViewProvider()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->onScrollFinished()V
    goto :L1
  :L0
    if-eqz p2, :L1
  .line 32
    iget p1, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->oldScrollState:I
    if-nez p1, :L1
  .line 33
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->getViewProvider()Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/ScrollerViewProvider;->onScrollStarted()V
  :L1
  .line 35
    iput p2, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->oldScrollState:I
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "rv",
      "dx",
      "dy"
    }
  .end annotation
  .registers 4
  .line 40
    iget-object p2, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-virtual { p2 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->shouldUpdateHandlePosition()Z
    move-result p2
    if-eqz p2, :L0
  .line 41
    invoke-virtual { p0, p1 }, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->updateHandlePosition(Landroidx/recyclerview/widget/RecyclerView;)V
  :L0
    return-void
.end method

.method updateHandlePosition(Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rv"
    }
  .end annotation
  .registers 4
  .line 47
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-virtual { v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->isVertical()Z
    move-result v0
    if-eqz v0, :L0
  .line 48
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollOffset()I
    move-result v0
  .line 49
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollExtent()I
    move-result v1
  .line 50
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeVerticalScrollRange()I
    move-result p1
    goto :L1
  :L0
  .line 53
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollOffset()I
    move-result v0
  .line 54
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollExtent()I
    move-result v1
  .line 55
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->computeHorizontalScrollRange()I
    move-result p1
  :L1
    int-to-float v0, v0
    sub-int/2addr p1, v1
    int-to-float p1, p1
    div-float/2addr v0, p1
  .line 58
    iget-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->scroller:Lcom/futuremind/recyclerviewfastscroll/FastScroller;
    invoke-virtual { p1, v0 }, Lcom/futuremind/recyclerviewfastscroll/FastScroller;->setScrollerPosition(F)V
  .line 59
    invoke-virtual { p0, v0 }, Lcom/futuremind/recyclerviewfastscroll/RecyclerViewScrollListener;->notifyListeners(F)V
    return-void
.end method
