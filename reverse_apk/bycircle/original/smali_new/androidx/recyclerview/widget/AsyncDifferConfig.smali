.class public final Landroidx/recyclerview/widget/AsyncDifferConfig;
.super Ljava/lang/Object;
.source "AsyncDifferConfig.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;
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

.field private final mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;

.field private final mDiffCallback:Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
      "TT;>;"
    }
  .end annotation
.end field

.field private final mMainThreadExecutor:Ljava/util/concurrent/Executor;

.method constructor <init>(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
      "TT;>;)V"
    }
  .end annotation
  .registers 4
  .line 47
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    iput-object p1, p0, Landroidx/recyclerview/widget/AsyncDifferConfig;->mMainThreadExecutor:Ljava/util/concurrent/Executor;
  .line 49
    iput-object p2, p0, Landroidx/recyclerview/widget/AsyncDifferConfig;->mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;
  .line 50
    iput-object p3, p0, Landroidx/recyclerview/widget/AsyncDifferConfig;->mDiffCallback:Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
    return-void
.end method

.method public getBackgroundThreadExecutor()Ljava/util/concurrent/Executor;
  .registers 2
  .line 64
    iget-object v0, p0, Landroidx/recyclerview/widget/AsyncDifferConfig;->mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;
    return-object v0
.end method

.method public getDiffCallback()Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 70
    iget-object v0, p0, Landroidx/recyclerview/widget/AsyncDifferConfig;->mDiffCallback:Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
    return-object v0
.end method

.method public getMainThreadExecutor()Ljava/util/concurrent/Executor;
  .registers 2
  .line 58
    iget-object v0, p0, Landroidx/recyclerview/widget/AsyncDifferConfig;->mMainThreadExecutor:Ljava/util/concurrent/Executor;
    return-object v0
.end method
