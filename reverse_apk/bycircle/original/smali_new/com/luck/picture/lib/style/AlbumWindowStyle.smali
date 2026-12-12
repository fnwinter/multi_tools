.class public Lcom/luck/picture/lib/style/AlbumWindowStyle;
.super Ljava/lang/Object;
.source "AlbumWindowStyle.java"

.field private albumAdapterItemBackground:I

.field private albumAdapterItemSelectStyle:I

.field private albumAdapterItemTitleColor:I

.field private albumAdapterItemTitleSize:I

.method public constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getAlbumAdapterItemBackground()I
  .registers 2
  .line 31
    iget v0, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemBackground:I
    return v0
.end method

.method public getAlbumAdapterItemSelectStyle()I
  .registers 2
  .line 39
    iget v0, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemSelectStyle:I
    return v0
.end method

.method public getAlbumAdapterItemTitleColor()I
  .registers 2
  .line 55
    iget v0, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemTitleColor:I
    return v0
.end method

.method public getAlbumAdapterItemTitleSize()I
  .registers 2
  .line 47
    iget v0, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemTitleSize:I
    return v0
.end method

.method public setAlbumAdapterItemBackground(I)V
  .registers 2
  .line 35
    iput p1, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemBackground:I
    return-void
.end method

.method public setAlbumAdapterItemSelectStyle(I)V
  .registers 2
  .line 43
    iput p1, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemSelectStyle:I
    return-void
.end method

.method public setAlbumAdapterItemTitleColor(I)V
  .registers 2
  .line 59
    iput p1, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemTitleColor:I
    return-void
.end method

.method public setAlbumAdapterItemTitleSize(I)V
  .registers 2
  .line 51
    iput p1, p0, Lcom/luck/picture/lib/style/AlbumWindowStyle;->albumAdapterItemTitleSize:I
    return-void
.end method
