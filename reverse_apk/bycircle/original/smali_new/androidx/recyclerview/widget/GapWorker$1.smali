.class Landroidx/recyclerview/widget/GapWorker$1;
.super Ljava/lang/Object;
.implements Ljava/util/Comparator;
.source "GapWorker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/GapWorker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Comparator<",
    "Landroidx/recyclerview/widget/GapWorker$Task;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 190
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public compare(Landroidx/recyclerview/widget/GapWorker$Task;Landroidx/recyclerview/widget/GapWorker$Task;)I
  .registers 8
  .line 194
    iget-object v0, p1, Landroidx/recyclerview/widget/GapWorker$Task;->view:Landroidx/recyclerview/widget/RecyclerView;
    const/4 v1, 0
    const/4 v2, 1
    if-nez v0, :L0
    move v0, v2
    goto :L1
  :L0
    move v0, v1
  :L1
    iget-object v3, p2, Landroidx/recyclerview/widget/GapWorker$Task;->view:Landroidx/recyclerview/widget/RecyclerView;
    if-nez v3, :L2
    move v3, v2
    goto :L3
  :L2
    move v3, v1
  :L3
    const/4 v4, -1
    if-eq v0, v3, :L5
  .line 195
    iget-object p1, p1, Landroidx/recyclerview/widget/GapWorker$Task;->view:Landroidx/recyclerview/widget/RecyclerView;
    if-nez p1, :L4
    return v2
  :L4
    return v4
  :L5
  .line 199
    iget-boolean v0, p1, Landroidx/recyclerview/widget/GapWorker$Task;->immediate:Z
    iget-boolean v3, p2, Landroidx/recyclerview/widget/GapWorker$Task;->immediate:Z
    if-eq v0, v3, :L7
  .line 200
    iget-boolean p1, p1, Landroidx/recyclerview/widget/GapWorker$Task;->immediate:Z
    if-eqz p1, :L6
    return v4
  :L6
    return v2
  :L7
  .line 204
    iget v0, p2, Landroidx/recyclerview/widget/GapWorker$Task;->viewVelocity:I
    iget v2, p1, Landroidx/recyclerview/widget/GapWorker$Task;->viewVelocity:I
    sub-int/2addr v0, v2
    if-eqz v0, :L8
    return v0
  :L8
  .line 208
    iget p1, p1, Landroidx/recyclerview/widget/GapWorker$Task;->distanceToItem:I
    iget p2, p2, Landroidx/recyclerview/widget/GapWorker$Task;->distanceToItem:I
    sub-int/2addr p1, p2
    if-eqz p1, :L9
    return p1
  :L9
    return v1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
  .registers 3
  .line 190
    check-cast p1, Landroidx/recyclerview/widget/GapWorker$Task;
    check-cast p2, Landroidx/recyclerview/widget/GapWorker$Task;
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/GapWorker$1;->compare(Landroidx/recyclerview/widget/GapWorker$Task;Landroidx/recyclerview/widget/GapWorker$Task;)I
    move-result p1
    return p1
.end method
