.class Landroidx/recyclerview/widget/SnapHelper$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "SnapHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/SnapHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field mScrolled:Z

.field final synthetic this$0:Landroidx/recyclerview/widget/SnapHelper;

.method constructor <init>(Landroidx/recyclerview/widget/SnapHelper;)V
  .registers 2
  .line 44
    iput-object p1, p0, Landroidx/recyclerview/widget/SnapHelper$1;->this$0:Landroidx/recyclerview/widget/SnapHelper;
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V
    const/4 p1, 0
  .line 45
    iput-boolean p1, p0, Landroidx/recyclerview/widget/SnapHelper$1;->mScrolled:Z
    return-void
.end method

.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
  .registers 3
  .line 49
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    if-nez p2, :L0
  .line 50
    iget-boolean p1, p0, Landroidx/recyclerview/widget/SnapHelper$1;->mScrolled:Z
    if-eqz p1, :L0
    const/4 p1, 0
  .line 51
    iput-boolean p1, p0, Landroidx/recyclerview/widget/SnapHelper$1;->mScrolled:Z
  .line 52
    iget-object p1, p0, Landroidx/recyclerview/widget/SnapHelper$1;->this$0:Landroidx/recyclerview/widget/SnapHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/SnapHelper;->snapToTargetExistingView()V
  :L0
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
  .registers 4
    if-nez p2, :L1
    if-eqz p3, :L0
    goto :L1
  :L0
    return-void
  :L1
    const/4 p1, 1
  .line 59
    iput-boolean p1, p0, Landroidx/recyclerview/widget/SnapHelper$1;->mScrolled:Z
    return-void
.end method
