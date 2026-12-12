.class Landroidx/recyclerview/widget/TileList;
.super Ljava/lang/Object;
.source "TileList.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/TileList$Tile;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;"
    }
  .end annotation
.end field

.field final mTileSize:I

.field private final mTiles:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;>;"
    }
  .end annotation
.end field

.method public constructor <init>(I)V
  .registers 4
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    new-instance v0, Landroid/util/SparseArray;
    const/16 v1, 10
    invoke-direct { v0, v1 }, Landroid/util/SparseArray;-><init>(I)V
    iput-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
  .line 38
    iput p1, p0, Landroidx/recyclerview/widget/TileList;->mTileSize:I
    return-void
.end method

.method public addOrReplace(Landroidx/recyclerview/widget/TileList$Tile;)Landroidx/recyclerview/widget/TileList$Tile;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;)",
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;"
    }
  .end annotation
  .registers 5
  .line 73
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    iget v1, p1, Landroidx/recyclerview/widget/TileList$Tile;->mStartPosition:I
    invoke-virtual { v0, v1 }, Landroid/util/SparseArray;->indexOfKey(I)I
    move-result v0
    if-gez v0, :L0
  .line 75
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    iget v1, p1, Landroidx/recyclerview/widget/TileList$Tile;->mStartPosition:I
    invoke-virtual { v0, v1, p1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    const/4 p1, 0
    return-object p1
  :L0
  .line 78
    iget-object v1, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v1, v0 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/TileList$Tile;
  .line 79
    iget-object v2, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v2, v0, p1 }, Landroid/util/SparseArray;->setValueAt(ILjava/lang/Object;)V
  .line 80
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
    if-ne v0, v1, :L1
  .line 81
    iput-object p1, p0, Landroidx/recyclerview/widget/TileList;->mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
  :L1
    return-object v1
.end method

.method public clear()V
  .registers 2
  .line 58
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->clear()V
    return-void
.end method

.method public getAtIndex(I)Landroidx/recyclerview/widget/TileList$Tile;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;"
    }
  .end annotation
  .registers 3
    if-ltz p1, :L1
  .line 66
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
    if-lt p1, v0, :L0
    goto :L1
  :L0
  .line 69
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/TileList$Tile;
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public getItemAt(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 4
  .line 42
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/TileList$Tile;->containsPosition(I)Z
    move-result v0
    if-nez v0, :L2
  :L0
  .line 43
    iget v0, p0, Landroidx/recyclerview/widget/TileList;->mTileSize:I
    rem-int v0, p1, v0
    sub-int v0, p1, v0
  .line 44
    iget-object v1, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v1, v0 }, Landroid/util/SparseArray;->indexOfKey(I)I
    move-result v0
    if-gez v0, :L1
    const/4 p1, 0
    return-object p1
  :L1
  .line 48
    iget-object v1, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v1, v0 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/TileList$Tile;
    iput-object v0, p0, Landroidx/recyclerview/widget/TileList;->mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
  :L2
  .line 50
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/TileList$Tile;->getByPosition(I)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public removeAtPos(I)Landroidx/recyclerview/widget/TileList$Tile;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;"
    }
  .end annotation
  .registers 4
  .line 87
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/TileList$Tile;
  .line 88
    iget-object v1, p0, Landroidx/recyclerview/widget/TileList;->mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
    if-ne v1, v0, :L0
    const/4 v1, 0
  .line 89
    iput-object v1, p0, Landroidx/recyclerview/widget/TileList;->mLastAccessedTile:Landroidx/recyclerview/widget/TileList$Tile;
  :L0
  .line 91
    iget-object v1, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->delete(I)V
    return-object v0
.end method

.method public size()I
  .registers 2
  .line 54
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList;->mTiles:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
    return v0
.end method
