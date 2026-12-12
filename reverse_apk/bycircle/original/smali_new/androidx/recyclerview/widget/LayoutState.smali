.class Landroidx/recyclerview/widget/LayoutState;
.super Ljava/lang/Object;
.source "LayoutState.java"

.field final static INVALID_LAYOUT:I = 0x80000000

.field final static ITEM_DIRECTION_HEAD:I = -1

.field final static ITEM_DIRECTION_TAIL:I = 1

.field final static LAYOUT_END:I = 1

.field final static LAYOUT_START:I = -1

.field mAvailable:I

.field mCurrentPosition:I

.field mEndLine:I

.field mInfinite:Z

.field mItemDirection:I

.field mLayoutDirection:I

.field mRecycle:Z

.field mStartLine:I

.field mStopInFocusable:Z

.method constructor <init>()V
  .registers 2
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
  .line 40
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LayoutState;->mRecycle:Z
    const/4 v0, 0
  .line 67
    iput v0, p0, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
  .line 72
    iput v0, p0, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    return-void
.end method

.method hasMore(Landroidx/recyclerview/widget/RecyclerView$State;)Z
  .registers 3
  .line 88
    iget v0, p0, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    if-ltz v0, :L0
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result p1
    if-ge v0, p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method next(Landroidx/recyclerview/widget/RecyclerView$Recycler;)Landroid/view/View;
  .registers 4
  .line 98
    iget v0, p0, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getViewForPosition(I)Landroid/view/View;
    move-result-object p1
  .line 99
    iget v0, p0, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    iget v1, p0, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    add-int/2addr v0, v1
    iput v0, p0, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    return-object p1
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 105
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "LayoutState{mAvailable="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", mCurrentPosition="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", mItemDirection="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", mLayoutDirection="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", mStartLine="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", mEndLine="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
