.class public abstract Landroidx/recyclerview/widget/AsyncListUtil$DataCallback;
.super Ljava/lang/Object;
.source "AsyncListUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/AsyncListUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "DataCallback"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 451
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public abstract fillData([Ljava/lang/Object;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;II)V"
    }
  .end annotation
.end method

.method public getMaxCachedTiles()I
  .registers 2
    const/16 v0, 10
    return v0
.end method

.method public recycleData([Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;I)V"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public abstract refreshData()I
.end method
