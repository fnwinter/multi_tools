.class public interface abstract Landroidx/recyclerview/widget/ThreadUtil$MainThreadCallback;
.super Ljava/lang/Object;
.source "ThreadUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/ThreadUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "MainThreadCallback"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public abstract addTile(ILandroidx/recyclerview/widget/TileList$Tile;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Landroidx/recyclerview/widget/TileList$Tile<",
      "TT;>;)V"
    }
  .end annotation
.end method

.method public abstract removeTile(II)V
.end method

.method public abstract updateItemCount(II)V
.end method
