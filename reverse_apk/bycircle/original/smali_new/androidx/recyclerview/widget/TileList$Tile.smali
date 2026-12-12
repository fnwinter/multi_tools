.class public Landroidx/recyclerview/widget/TileList$Tile;
.super Ljava/lang/Object;
.source "TileList.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/TileList;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Tile"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field public mItemCount:I

.field public final mItems:[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "[TT;"
    }
  .end annotation
.end field

.field mNext:Landroidx/recyclerview/widget/TileList$Tile;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;"
    }
  .end annotation
.end field

.field public mStartPosition:I

.method constructor <init>(Ljava/lang/Class;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
  .line 101
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 103
    invoke-static { p1, p2 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/Object;
  .line 104
    iput-object p1, p0, Landroidx/recyclerview/widget/TileList$Tile;->mItems:[Ljava/lang/Object;
    return-void
.end method

.method containsPosition(I)Z
  .registers 4
  .line 108
    iget v0, p0, Landroidx/recyclerview/widget/TileList$Tile;->mStartPosition:I
    if-gt v0, p1, :L0
    iget v1, p0, Landroidx/recyclerview/widget/TileList$Tile;->mItemCount:I
    add-int/2addr v0, v1
    if-ge p1, v0, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method getByPosition(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 4
  .line 112
    iget-object v0, p0, Landroidx/recyclerview/widget/TileList$Tile;->mItems:[Ljava/lang/Object;
    iget v1, p0, Landroidx/recyclerview/widget/TileList$Tile;->mStartPosition:I
    sub-int/2addr p1, v1
    aget-object p1, v0, p1
    return-object p1
.end method
