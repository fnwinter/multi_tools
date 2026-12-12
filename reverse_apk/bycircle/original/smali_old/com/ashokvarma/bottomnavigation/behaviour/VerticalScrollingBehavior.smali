.class public abstract Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
.source "VerticalScrollingBehavior.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior$ScrollDirection;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<V:",
    "Landroid/view/View;",
    ">",
    "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
    "TV;>;"
  }
.end annotation

.field private mConsumedScrollDirection:I

.field private mPreScrollDirection:I

.field private mScrollDirection:I

.field private mTotalDy:I

.field private mTotalDyConsumed:I

.field private mTotalDyUnconsumed:I

.method public constructor <init>()V
  .registers 2
  .line 38
    invoke-direct { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>()V
    const/4 v0, -1
  .line 22
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
  .line 23
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
  .line 24
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    const/4 v0, 0
  .line 26
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mScrollDirection:I
  .line 28
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mPreScrollDirection:I
  .line 30
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mConsumedScrollDirection:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 34
    invoke-direct { p0, p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, -1
  .line 22
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
  .line 23
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
  .line 24
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    const/4 p1, 0
  .line 26
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mScrollDirection:I
  .line 28
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mPreScrollDirection:I
  .line 30
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mConsumedScrollDirection:I
    return-void
.end method

.method public getConsumedScrollDirection()I
  .registers 2
  .line 63
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mConsumedScrollDirection:I
    return v0
.end method

.method public getPreScrollDirection()I
  .registers 2
  .line 72
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mPreScrollDirection:I
    return v0
.end method

.method public getScrollDirection()I
  .registers 2
  .line 55
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mScrollDirection:I
    return v0
.end method

.method protected abstract onNestedDirectionFling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;FFZI)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "FFZI)Z"
    }
  .end annotation
.end method

.method public onNestedFling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;FFZ)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "FFZ)Z"
    }
  .end annotation
  .registers 16
  .line 134
    invoke-super/range { p0 .. p6 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onNestedFling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;FFZ)Z
    const/4 v0, 0
    cmpl-float v0, p5, v0
    if-lez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, -1
  :L1
    move v8, v0
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move v5, p4
    move v6, p5
    move v7, p6
  .line 135
    invoke-virtual/range { v1 .. v8 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onNestedDirectionFling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;FFZI)Z
    move-result p1
    return p1
.end method

.method public onNestedPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "II[I)V"
    }
  .end annotation
  .registers 15
  .line 118
    invoke-super/range { p0 .. p6 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onNestedPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[I)V
    const/4 v0, 0
    if-lez p5, :L0
  .line 119
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    if-gez v1, :L0
  .line 120
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    const/4 v7, 1
  .line 121
    iput v7, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mPreScrollDirection:I
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move v4, p4
    move v5, p5
    move-object v6, p6
  .line 122
    invoke-virtual/range { v0 .. v7 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onNestedVerticalPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[II)V
    goto :L1
  :L0
    if-gez p5, :L1
  .line 123
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    if-lez v1, :L1
  .line 124
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    const/4 v7, -1
  .line 125
    iput v7, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mPreScrollDirection:I
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move v4, p4
    move v5, p5
    move-object v6, p6
  .line 126
    invoke-virtual/range { v0 .. v7 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onNestedVerticalPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[II)V
  :L1
  .line 128
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    add-int/2addr v0, p5
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDy:I
    return-void
.end method

.method public onNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;IIII)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "IIII)V"
    }
  .end annotation
  .registers 14
  .line 92
    invoke-super/range { p0 .. p7 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;IIII)V
    if-lez p7, :L0
  .line 93
    iget p3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
    if-gez p3, :L0
    const/4 v5, 0
  .line 94
    iput v5, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
    const/4 v3, 1
  .line 95
    iput v3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mScrollDirection:I
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v4, p5
  .line 96
    invoke-virtual/range { v0 .. v5 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onNestedVerticalScrollUnconsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
    goto :L1
  :L0
    if-gez p7, :L1
  .line 97
    iget p3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
    if-lez p3, :L1
    const/4 v5, 0
  .line 98
    iput v5, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
    const/4 v3, -1
  .line 99
    iput v3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mScrollDirection:I
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v4, p5
  .line 100
    invoke-virtual/range { v0 .. v5 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onNestedVerticalScrollUnconsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
  :L1
  .line 102
    iget p3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
    add-int/2addr p3, p7
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyUnconsumed:I
    if-lez p5, :L2
  .line 104
    iget p3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
    if-gez p3, :L2
    const/4 v5, 0
  .line 105
    iput v5, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
    const/4 v3, 1
  .line 106
    iput v3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mConsumedScrollDirection:I
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v4, p5
  .line 107
    invoke-virtual/range { v0 .. v5 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onNestedVerticalScrollConsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
    goto :L3
  :L2
    if-gez p5, :L3
  .line 108
    iget p3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
    if-lez p3, :L3
    const/4 v5, 0
  .line 109
    iput v5, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
    const/4 v3, -1
  .line 110
    iput v3, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mConsumedScrollDirection:I
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v4, p5
  .line 111
    invoke-virtual/range { v0 .. v5 }, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->onNestedVerticalScrollConsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
  :L3
  .line 113
    iget p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
    add-int/2addr p1, p5
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/behaviour/VerticalScrollingBehavior;->mTotalDyConsumed:I
    return-void
.end method

.method public abstract onNestedVerticalPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "II[II)V"
    }
  .end annotation
.end method

.method public abstract onNestedVerticalScrollConsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;III)V"
    }
  .end annotation
.end method

.method public abstract onNestedVerticalScrollUnconsumed(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;III)V"
    }
  .end annotation
.end method

.method public onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "Landroid/view/View;",
      "I)Z"
    }
  .end annotation
  .registers 6
    and-int/lit8 p1, p5, 2
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method
