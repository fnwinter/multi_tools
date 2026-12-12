.class public Lcom/youth/banner/itemdecoration/MarginDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "MarginDecoration.java"

.field private mMarginPx:I

.method public constructor <init>(I)V
  .registers 2
  .line 17
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V
  .line 18
    iput p1, p0, Lcom/youth/banner/itemdecoration/MarginDecoration;->mMarginPx:I
    return-void
.end method

.method private requireLinearLayoutManager(Landroidx/recyclerview/widget/RecyclerView;)Landroidx/recyclerview/widget/LinearLayoutManager;
  .registers 3
  .line 35
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p1
  .line 36
    instance-of v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager;
    if-eqz v0, :L0
  .line 37
    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;
    return-object p1
  :L0
  .line 39
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "The layoutManager must be LinearLayoutManager"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 5
  .line 24
    invoke-direct { p0, p3 }, Lcom/youth/banner/itemdecoration/MarginDecoration;->requireLinearLayoutManager(Landroidx/recyclerview/widget/RecyclerView;)Landroidx/recyclerview/widget/LinearLayoutManager;
    move-result-object p2
  .line 25
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getOrientation()I
    move-result p2
    const/4 p3, 1
    if-ne p2, p3, :L0
  .line 26
    iget p2, p0, Lcom/youth/banner/itemdecoration/MarginDecoration;->mMarginPx:I
    iput p2, p1, Landroid/graphics/Rect;->top:I
  .line 27
    iget p2, p0, Lcom/youth/banner/itemdecoration/MarginDecoration;->mMarginPx:I
    iput p2, p1, Landroid/graphics/Rect;->bottom:I
    goto :L1
  :L0
  .line 29
    iget p2, p0, Lcom/youth/banner/itemdecoration/MarginDecoration;->mMarginPx:I
    iput p2, p1, Landroid/graphics/Rect;->left:I
  .line 30
    iget p2, p0, Lcom/youth/banner/itemdecoration/MarginDecoration;->mMarginPx:I
    iput p2, p1, Landroid/graphics/Rect;->right:I
  :L1
    return-void
.end method
