.class Landroidx/recyclerview/widget/PagerSnapHelper$1;
.super Landroidx/recyclerview/widget/LinearSmoothScroller;
.source "PagerSnapHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/recyclerview/widget/PagerSnapHelper;->createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/recyclerview/widget/PagerSnapHelper;

.method constructor <init>(Landroidx/recyclerview/widget/PagerSnapHelper;Landroid/content/Context;)V
  .registers 3
  .line 177
    iput-object p1, p0, Landroidx/recyclerview/widget/PagerSnapHelper$1;->this$0:Landroidx/recyclerview/widget/PagerSnapHelper;
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/LinearSmoothScroller;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method protected calculateSpeedPerPixel(Landroid/util/DisplayMetrics;)F
  .registers 3
  .line 193
    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I
    int-to-float p1, p1
    const/high16 v0, 17096
    div-float/2addr v0, p1
    return v0
.end method

.method protected calculateTimeForScrolling(I)I
  .registers 3
    const/16 v0, 100
  .line 198
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/LinearSmoothScroller;->calculateTimeForScrolling(I)I
    move-result p1
    invoke-static { v0, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    return p1
.end method

.method protected onTargetFound(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;)V
  .registers 6
  .line 181
    iget-object p2, p0, Landroidx/recyclerview/widget/PagerSnapHelper$1;->this$0:Landroidx/recyclerview/widget/PagerSnapHelper;
    iget-object v0, p2, Landroidx/recyclerview/widget/PagerSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
    invoke-virtual { p2, v0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
    move-result-object p1
    const/4 p2, 0
  .line 183
    aget p2, p1, p2
    const/4 v0, 1
  .line 184
    aget p1, p1, v0
  .line 185
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/PagerSnapHelper$1;->calculateTimeForDeceleration(I)I
    move-result v0
    if-lez v0, :L0
  .line 187
    iget-object v1, p0, Landroidx/recyclerview/widget/PagerSnapHelper$1;->mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;
    invoke-virtual { p3, p2, p1, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;->update(IIILandroid/view/animation/Interpolator;)V
  :L0
    return-void
.end method
