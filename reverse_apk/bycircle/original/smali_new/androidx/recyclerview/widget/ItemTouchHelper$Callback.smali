.class public abstract Landroidx/recyclerview/widget/ItemTouchHelper$Callback;
.super Ljava/lang/Object;
.source "ItemTouchHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/ItemTouchHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Callback"
.end annotation

.field private final static ABS_HORIZONTAL_DIR_FLAGS:I = 789516

.field public final static DEFAULT_DRAG_ANIMATION_DURATION:I = 200

.field public final static DEFAULT_SWIPE_ANIMATION_DURATION:I = 250

.field private final static DRAG_SCROLL_ACCELERATION_LIMIT_TIME_MS:J = 2000L

.field final static RELATIVE_DIR_FLAGS:I = 3158064

.field private final static sDragScrollInterpolator:Landroid/view/animation/Interpolator;

.field private final static sDragViewScrollCapInterpolator:Landroid/view/animation/Interpolator;

.field private mCachedMaxScrollSpeed:I

.method static constructor <clinit>()V
  .registers 1
  .line 1412
    new-instance v0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback$1;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback$1;-><init>()V
    sput-object v0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->sDragScrollInterpolator:Landroid/view/animation/Interpolator;
  .line 1419
    new-instance v0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback$2;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback$2;-><init>()V
    sput-object v0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->sDragViewScrollCapInterpolator:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 1396
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 1432
    iput v0, p0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->mCachedMaxScrollSpeed:I
    return-void
.end method

.method public static convertToRelativeDirection(II)I
  .registers 5
    const v0, 789516
    and-int v1, p0, v0
    if-nez v1, :L0
    return p0
  :L0
    not-int v2, v1
    and-int/2addr p0, v2
    if-nez p1, :L2
    shl-int/lit8 p1, v1, 2
  :L1
    or-int/2addr p0, p1
    return p0
  :L2
    shl-int/lit8 p1, v1, 1
    const v1, -789517
    and-int/2addr v1, p1
    or-int/2addr p0, v1
    and-int/2addr p1, v0
    shl-int/lit8 p1, p1, 2
    goto :L1
.end method

.method public static getDefaultUIUtil()Landroidx/recyclerview/widget/ItemTouchUIUtil;
  .registers 1
  .line 1477
    sget-object v0, Landroidx/recyclerview/widget/ItemTouchUIUtilImpl;->INSTANCE:Landroidx/recyclerview/widget/ItemTouchUIUtil;
    return-object v0
.end method

.method private getMaxDragScroll(Landroidx/recyclerview/widget/RecyclerView;)I
  .registers 4
  .line 1913
    iget v0, p0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->mCachedMaxScrollSpeed:I
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 1914
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget v0, Landroidx/recyclerview/R$dimen;->item_touch_helper_max_drag_scroll_per_frame:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->mCachedMaxScrollSpeed:I
  :L0
  .line 1917
    iget p1, p0, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->mCachedMaxScrollSpeed:I
    return p1
.end method

.method public static makeFlag(II)I
  .registers 2
    mul-int/lit8 p0, p0, 8
    shl-int p0, p1, p0
    return p0
.end method

.method public static makeMovementFlags(II)I
  .registers 4
    const/4 v0, 0
    or-int v1, p1, p0
  .line 1523
    invoke-static { v0, v1 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeFlag(II)I
    move-result v0
    const/4 v1, 1
  .line 1524
    invoke-static { v1, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeFlag(II)I
    move-result p1
    or-int/2addr p1, v0
    const/4 v0, 2
  .line 1525
    invoke-static { v0, p0 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->makeFlag(II)I
    move-result p0
    or-int/2addr p0, p1
    return p0
.end method

.method public canDropOver(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 4
    const/4 p1, 1
    return p1
.end method

.method public chooseDropTarget(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List;II)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;II)",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;"
    }
  .end annotation
  .registers 17
  .line 1814
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    add-int/2addr v0, p3
  .line 1815
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    add-int v1, p4, v1
  .line 1818
    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v2
    sub-int v2, p3, v2
  .line 1819
    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getTop()I
    move-result v3
    sub-int v3, p4, v3
  .line 1820
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v4
    const/4 v5, 0
    const/4 v6, -1
    const/4 v7, 0
  :L0
    if-ge v7, v4, :L5
  .line 1822
    invoke-interface { p2, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-lez v2, :L1
  .line 1824
    iget-object v9, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v9 }, Landroid/view/View;->getRight()I
    move-result v9
    sub-int/2addr v9, v0
    if-gez v9, :L1
  .line 1825
    iget-object v10, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v10 }, Landroid/view/View;->getRight()I
    move-result v10
    iget-object v11, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v11 }, Landroid/view/View;->getRight()I
    move-result v11
    if-le v10, v11, :L1
  .line 1826
    invoke-static { v9 }, Ljava/lang/Math;->abs(I)I
    move-result v9
    if-le v9, v6, :L1
    move-object v5, v8
    move v6, v9
  :L1
    if-gez v2, :L2
  .line 1834
    iget-object v9, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v9 }, Landroid/view/View;->getLeft()I
    move-result v9
    sub-int/2addr v9, p3
    if-lez v9, :L2
  .line 1835
    iget-object v10, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v10 }, Landroid/view/View;->getLeft()I
    move-result v10
    iget-object v11, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v11 }, Landroid/view/View;->getLeft()I
    move-result v11
    if-ge v10, v11, :L2
  .line 1836
    invoke-static { v9 }, Ljava/lang/Math;->abs(I)I
    move-result v9
    if-le v9, v6, :L2
    move-object v5, v8
    move v6, v9
  :L2
    if-gez v3, :L3
  .line 1844
    iget-object v9, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v9 }, Landroid/view/View;->getTop()I
    move-result v9
    sub-int v9, v9, p4
    if-lez v9, :L3
  .line 1845
    iget-object v10, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v10 }, Landroid/view/View;->getTop()I
    move-result v10
    iget-object v11, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v11 }, Landroid/view/View;->getTop()I
    move-result v11
    if-ge v10, v11, :L3
  .line 1846
    invoke-static { v9 }, Ljava/lang/Math;->abs(I)I
    move-result v9
    if-le v9, v6, :L3
    move-object v5, v8
    move v6, v9
  :L3
    if-lez v3, :L4
  .line 1855
    iget-object v9, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v9 }, Landroid/view/View;->getBottom()I
    move-result v9
    sub-int/2addr v9, v1
    if-gez v9, :L4
  .line 1856
    iget-object v10, v8, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v10 }, Landroid/view/View;->getBottom()I
    move-result v10
    iget-object v11, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v11 }, Landroid/view/View;->getBottom()I
    move-result v11
    if-le v10, v11, :L4
  .line 1857
    invoke-static { v9 }, Ljava/lang/Math;->abs(I)I
    move-result v9
    if-le v9, v6, :L4
    move-object v5, v8
    move v6, v9
  :L4
    add-int/lit8 v7, v7, 1
    goto/16 :L0
  :L5
    return-object v5
.end method

.method public clearView(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
  .line 2050
    sget-object p1, Landroidx/recyclerview/widget/ItemTouchUIUtilImpl;->INSTANCE:Landroidx/recyclerview/widget/ItemTouchUIUtil;
    iget-object p2, p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-interface { p1, p2 }, Landroidx/recyclerview/widget/ItemTouchUIUtil;->clearView(Landroid/view/View;)V
    return-void
.end method

.method public convertToAbsoluteDirection(II)I
  .registers 6
    const v0, 3158064
    and-int v1, p1, v0
    if-nez v1, :L0
    return p1
  :L0
    not-int v2, v1
    and-int/2addr p1, v2
    if-nez p2, :L2
    shr-int/lit8 p2, v1, 2
  :L1
    or-int/2addr p1, p2
    return p1
  :L2
    shr-int/lit8 p2, v1, 1
    const v1, -3158065
    and-int/2addr v1, p2
    or-int/2addr p1, v1
    and-int/2addr p2, v0
    shr-int/lit8 p2, p2, 2
    goto :L1
.end method

.method final getAbsoluteMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
  .registers 3
  .line 1604
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->getMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result p2
  .line 1605
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I
    move-result p1
    invoke-virtual { p0, p2, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->convertToAbsoluteDirection(II)I
    move-result p1
    return p1
.end method

.method public getAnimationDuration(Landroidx/recyclerview/widget/RecyclerView;IFF)J
  .registers 5
  .line 2145
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getItemAnimator()Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    move-result-object p1
    const/16 p3, 8
    if-nez p1, :L1
    if-ne p2, p3, :L0
    const-wide/16 p1, 200
    return-wide p1
  :L0
    const-wide/16 p1, 250
    return-wide p1
  :L1
    if-ne p2, p3, :L2
  .line 2150
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->getMoveDuration()J
    move-result-wide p1
    return-wide p1
  :L2
  .line 2151
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->getRemoveDuration()J
    move-result-wide p1
    return-wide p1
.end method

.method public getBoundingBoxMargin()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getMoveThreshold(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)F
  .registers 2
    const/high16 p1, 16128
    return p1
.end method

.method public abstract getMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
.end method

.method public getSwipeEscapeVelocity(F)F
  .registers 2
    return p1
.end method

.method public getSwipeThreshold(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)F
  .registers 2
    const/high16 p1, 16128
    return p1
.end method

.method public getSwipeVelocityThreshold(F)F
  .registers 2
    return p1
.end method

.method hasDragFlag(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 3
  .line 1609
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->getAbsoluteMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result p1
    const/high16 p2, 255
    and-int/2addr p1, p2
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method hasSwipeFlag(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 3
  .line 1615
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->getAbsoluteMovementFlags(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result p1
    const p2, 65280
    and-int/2addr p1, p2
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public interpolateOutOfBoundsScroll(Landroidx/recyclerview/widget/RecyclerView;IIIJ)I
  .registers 11
  .line 2179
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->getMaxDragScroll(Landroidx/recyclerview/widget/RecyclerView;)I
    move-result p1
  .line 2180
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p4
    int-to-float v0, p3
  .line 2181
    invoke-static { v0 }, Ljava/lang/Math;->signum(F)F
    move-result v0
    float-to-int v0, v0
    int-to-float p4, p4
    const/high16 v1, 16256
    mul-float/2addr p4, v1
    int-to-float p2, p2
    div-float/2addr p4, p2
  .line 2183
    invoke-static { v1, p4 }, Ljava/lang/Math;->min(FF)F
    move-result p2
    mul-int/2addr v0, p1
    int-to-float p1, v0
  .line 2184
    sget-object p4, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->sDragViewScrollCapInterpolator:Landroid/view/animation/Interpolator;
  .line 2185
    invoke-interface { p4, p2 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result p2
    mul-float/2addr p1, p2
    float-to-int p1, p1
    const-wide/16 v2, 2000
    cmp-long p2, p5, v2
    if-lez p2, :L0
    goto :L1
  :L0
    long-to-float p2, p5
    const/high16 p4, 17658
    div-float v1, p2, p4
  :L1
    int-to-float p1, p1
  .line 2192
    sget-object p2, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->sDragScrollInterpolator:Landroid/view/animation/Interpolator;
  .line 2193
    invoke-interface { p2, v1 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result p2
    mul-float/2addr p1, p2
    float-to-int p1, p1
    if-nez p1, :L3
    if-lez p3, :L2
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, -1
  :L3
    return p1
.end method

.method public isItemViewSwipeEnabled()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public isLongPressDragEnabled()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
  .registers 16
  .line 2083
    sget-object v0, Landroidx/recyclerview/widget/ItemTouchUIUtilImpl;->INSTANCE:Landroidx/recyclerview/widget/ItemTouchUIUtil;
    iget-object v3, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    move-object v1, p1
    move-object v2, p2
    move v4, p4
    move v5, p5
    move v6, p6
    move v7, p7
    invoke-interface/range { v0 .. v7 }, Landroidx/recyclerview/widget/ItemTouchUIUtil;->onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;FFIZ)V
    return-void
.end method

.method public onChildDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
  .registers 16
  .line 2118
    sget-object v0, Landroidx/recyclerview/widget/ItemTouchUIUtilImpl;->INSTANCE:Landroidx/recyclerview/widget/ItemTouchUIUtil;
    iget-object v3, p3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    move-object v1, p1
    move-object v2, p2
    move v4, p4
    move v5, p5
    move v6, p6
    move v7, p7
    invoke-interface/range { v0 .. v7 }, Landroidx/recyclerview/widget/ItemTouchUIUtil;->onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;FFIZ)V
    return-void
.end method

.method onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List;IFF)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/Canvas;",
      "Landroidx/recyclerview/widget/RecyclerView;",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;",
      ">;IFF)V"
    }
  .end annotation
  .registers 20
  .line 1990
    invoke-interface/range { p4 .. p4 }, Ljava/util/List;->size()I
    move-result v8
    const/4 v0, 0
    move v9, v0
  :L0
    if-ge v9, v8, :L1
    move-object/from16 v10, p4
  .line 1992
    invoke-interface { v10, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;
  .line 1993
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->update()V
  .line 1994
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v11
  .line 1995
    iget-object v3, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget v4, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mX:F
    iget v5, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mY:F
    iget v6, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mActionState:I
    const/4 v7, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    invoke-virtual/range { v0 .. v7 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
  .line 1997
    invoke-virtual { p1, v11 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    add-int/lit8 v9, v9, 1
    goto :L0
  :L1
    if-eqz p3, :L2
  .line 2000
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v8
    const/4 v7, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move/from16 v6, p5
    move/from16 v4, p6
    move/from16 v5, p7
  .line 2001
    invoke-virtual/range { v0 .. v7 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onChildDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
  .line 2002
    invoke-virtual { p1, v8 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L2
    return-void
.end method

.method onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List;IFF)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/Canvas;",
      "Landroidx/recyclerview/widget/RecyclerView;",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;",
      ">;IFF)V"
    }
  .end annotation
  .registers 21
    move-object/from16 v8, p4
  .line 2009
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v9
    const/4 v10, 0
    move v11, v10
  :L0
    if-ge v11, v9, :L1
  .line 2011
    invoke-interface { v8, v11 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;
  .line 2012
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v12
  .line 2013
    iget-object v3, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget v4, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mX:F
    iget v5, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mY:F
    iget v6, v0, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mActionState:I
    const/4 v7, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    invoke-virtual/range { v0 .. v7 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onChildDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
  .line 2015
    invoke-virtual { p1, v12 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    add-int/lit8 v11, v11, 1
    goto :L0
  :L1
    if-eqz p3, :L2
  .line 2018
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v11
    const/4 v7, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object/from16 v3, p3
    move/from16 v6, p5
    move/from16 v4, p6
    move/from16 v5, p7
  .line 2019
    invoke-virtual/range { v0 .. v7 }, Landroidx/recyclerview/widget/ItemTouchHelper$Callback;->onChildDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;FFIZ)V
  .line 2020
    invoke-virtual { p1, v11 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L2
    const/4 v0, 1
    sub-int/2addr v9, v0
  :L3
    if-ltz v9, :L6
  .line 2024
    invoke-interface { v8, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;
  .line 2025
    iget-boolean v2, v1, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mEnded:Z
    if-eqz v2, :L4
    iget-boolean v2, v1, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mIsPendingCleanup:Z
    if-nez v2, :L4
  .line 2026
    invoke-interface { v8, v9 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    goto :L5
  :L4
  .line 2027
    iget-boolean v1, v1, Landroidx/recyclerview/widget/ItemTouchHelper$RecoverAnimation;->mEnded:Z
    if-nez v1, :L5
    move v10, v0
  :L5
    add-int/lit8 v9, v9, -1
    goto :L3
  :L6
    if-eqz v10, :L7
  .line 2032
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L7
    return-void
.end method

.method public abstract onMove(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
.end method

.method public onMoved(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILandroidx/recyclerview/widget/RecyclerView$ViewHolder;III)V
  .registers 9
  .line 1956
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p3
  .line 1957
    instance-of v0, p3, Landroidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler;
    if-eqz v0, :L0
  .line 1958
    check-cast p3, Landroidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler;
    iget-object p1, p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    iget-object p2, p4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-interface { p3, p1, p2, p6, p7 }, Landroidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler;->prepareForDrop(Landroid/view/View;Landroid/view/View;II)V
    return-void
  :L0
  .line 1964
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result p2
    if-eqz p2, :L2
  .line 1965
    iget-object p2, p4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p3, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedLeft(Landroid/view/View;)I
    move-result p2
  .line 1966
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result p6
    if-gt p2, p6, :L1
  .line 1967
    invoke-virtual { p1, p5 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
  :L1
  .line 1969
    iget-object p2, p4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p3, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedRight(Landroid/view/View;)I
    move-result p2
  .line 1970
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result p6
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I
    move-result p7
    sub-int/2addr p6, p7
    if-lt p2, p6, :L2
  .line 1971
    invoke-virtual { p1, p5 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
  :L2
  .line 1975
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result p2
    if-eqz p2, :L4
  .line 1976
    iget-object p2, p4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p3, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I
    move-result p2
  .line 1977
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result p6
    if-gt p2, p6, :L3
  .line 1978
    invoke-virtual { p1, p5 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
  :L3
  .line 1980
    iget-object p2, p4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p3, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedBottom(Landroid/view/View;)I
    move-result p2
  .line 1981
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result p3
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result p4
    sub-int/2addr p3, p4
    if-lt p2, p3, :L4
  .line 1982
    invoke-virtual { p1, p5 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
  :L4
    return-void
.end method

.method public onSelectedChanged(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 3
    if-eqz p1, :L0
  .line 1908
    sget-object p2, Landroidx/recyclerview/widget/ItemTouchUIUtilImpl;->INSTANCE:Landroidx/recyclerview/widget/ItemTouchUIUtil;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-interface { p2, p1 }, Landroidx/recyclerview/widget/ItemTouchUIUtil;->onSelected(Landroid/view/View;)V
  :L0
    return-void
.end method

.method public abstract onSwiped(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end method
