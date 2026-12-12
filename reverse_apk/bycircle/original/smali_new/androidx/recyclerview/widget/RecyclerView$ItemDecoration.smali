.class public abstract Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.super Ljava/lang/Object;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/RecyclerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "ItemDecoration"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 11429
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getItemOffsets(Landroid/graphics/Rect;ILandroidx/recyclerview/widget/RecyclerView;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
    const/4 p2, 0
  .line 11478
    invoke-virtual { p1, p2, p2, p2, p2 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 5
  .line 11503
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->getViewLayoutPosition()I
    move-result p2
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;ILandroidx/recyclerview/widget/RecyclerView;)V
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 4
  .line 11440
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    return-void
.end method

.method public onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 4
  .line 11461
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;)V
    return-void
.end method
