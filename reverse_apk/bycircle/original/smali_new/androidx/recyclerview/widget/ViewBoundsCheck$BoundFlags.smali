.class Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;
.super Ljava/lang/Object;
.source "ViewBoundsCheck.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/ViewBoundsCheck;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "BoundFlags"
.end annotation

.field mBoundFlags:I

.field mChildEnd:I

.field mChildStart:I

.field mRvEnd:I

.field mRvStart:I

.method constructor <init>()V
  .registers 2
  .line 136
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 137
    iput v0, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    return-void
.end method

.method addFlags(I)V
  .registers 3
  .line 148
    iget v0, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    or-int/2addr p1, v0
    iput p1, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    return-void
.end method

.method boundsMatch()Z
  .registers 5
  .line 166
    iget v0, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    and-int/lit8 v1, v0, 7
    const/4 v2, 0
    if-eqz v1, :L0
  .line 167
    iget v1, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildStart:I
    iget v3, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvStart:I
    invoke-virtual { p0, v1, v3 }, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->compare(II)I
    move-result v1
    and-int/2addr v0, v1
    if-nez v0, :L0
    return v2
  :L0
  .line 172
    iget v0, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    and-int/lit8 v1, v0, 112
    if-eqz v1, :L1
  .line 173
    iget v1, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildStart:I
    iget v3, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvEnd:I
    invoke-virtual { p0, v1, v3 }, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->compare(II)I
    move-result v1
    shl-int/lit8 v1, v1, 4
    and-int/2addr v0, v1
    if-nez v0, :L1
    return v2
  :L1
  .line 178
    iget v0, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    and-int/lit16 v1, v0, 1792
    if-eqz v1, :L2
  .line 179
    iget v1, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildEnd:I
    iget v3, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvStart:I
    invoke-virtual { p0, v1, v3 }, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->compare(II)I
    move-result v1
    shl-int/lit8 v1, v1, 8
    and-int/2addr v0, v1
    if-nez v0, :L2
    return v2
  :L2
  .line 184
    iget v0, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    and-int/lit16 v1, v0, 28672
    if-eqz v1, :L3
  .line 185
    iget v1, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildEnd:I
    iget v3, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvEnd:I
    invoke-virtual { p0, v1, v3 }, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->compare(II)I
    move-result v1
    shl-int/lit8 v1, v1, 12
    and-int/2addr v0, v1
    if-nez v0, :L3
    return v2
  :L3
    const/4 v0, 1
    return v0
.end method

.method compare(II)I
  .registers 3
    if-le p1, p2, :L0
    const/4 p1, 1
    return p1
  :L0
    if-ne p1, p2, :L1
    const/4 p1, 2
    return p1
  :L1
    const/4 p1, 4
    return p1
.end method

.method resetFlags()V
  .registers 2
    const/4 v0, 0
  .line 152
    iput v0, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mBoundFlags:I
    return-void
.end method

.method setBounds(IIII)V
  .registers 5
  .line 141
    iput p1, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvStart:I
  .line 142
    iput p2, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mRvEnd:I
  .line 143
    iput p3, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildStart:I
  .line 144
    iput p4, p0, Landroidx/recyclerview/widget/ViewBoundsCheck$BoundFlags;->mChildEnd:I
    return-void
.end method
