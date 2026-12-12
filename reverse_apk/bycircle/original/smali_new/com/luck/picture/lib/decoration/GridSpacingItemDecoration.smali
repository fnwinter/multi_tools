.class public Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "GridSpacingItemDecoration.java"

.field private final includeEdge:Z

.field private final spacing:I

.field private final spanCount:I

.method public constructor <init>(IIZ)V
  .registers 4
  .line 21
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V
  .line 22
    iput p1, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spanCount:I
  .line 23
    iput p2, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spacing:I
  .line 24
    iput-boolean p3, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->includeEdge:Z
    return-void
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 7
  .line 29
    invoke-virtual { p3, p2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I
    move-result p2
  .line 30
    iget p3, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spanCount:I
    rem-int p4, p2, p3
  .line 31
    iget-boolean v0, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->includeEdge:Z
    if-eqz v0, :L0
  .line 32
    iget v0, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spacing:I
    mul-int v1, p4, v0
    div-int/2addr v1, p3
    sub-int/2addr v0, v1
    iput v0, p1, Landroid/graphics/Rect;->left:I
    add-int/lit8 p4, p4, 1
  .line 33
    iget p3, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spacing:I
    mul-int/2addr p4, p3
    iget p3, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spanCount:I
    div-int/2addr p4, p3
    iput p4, p1, Landroid/graphics/Rect;->right:I
    goto :L1
  :L0
  .line 35
    iget v0, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spacing:I
    mul-int/2addr v0, p4
    div-int/2addr v0, p3
    iput v0, p1, Landroid/graphics/Rect;->left:I
  .line 36
    iget p3, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spacing:I
    add-int/lit8 p4, p4, 1
    mul-int/2addr p4, p3
    iget v0, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spanCount:I
    div-int/2addr p4, v0
    sub-int/2addr p3, p4
    iput p3, p1, Landroid/graphics/Rect;->right:I
  :L1
  .line 38
    iget p3, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spanCount:I
    if-ge p2, p3, :L2
  .line 39
    iget p2, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spacing:I
    iput p2, p1, Landroid/graphics/Rect;->top:I
  :L2
  .line 41
    iget p2, p0, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;->spacing:I
    iput p2, p1, Landroid/graphics/Rect;->bottom:I
    return-void
.end method
