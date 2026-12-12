.class public interface abstract Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
.super Ljava/lang/Object;
.source "TrailingLoadStateAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "OnTrailingListener"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0005H&J\u0008\u0010\u0006\u001a\u00020\u0005H&\u00f8\u0001\u0000\u0082\u0002\u0006\n\u0004\u0008!0\u0001\u00a8\u0006\u0007\u00c0\u0006\u0001"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;",
    "",
    "isAllowLoading",
    "",
    "onFailRetry",
    "",
    "onLoad",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.method public isAllowLoading()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public abstract onFailRetry()V
.end method

.method public abstract onLoad()V
.end method
