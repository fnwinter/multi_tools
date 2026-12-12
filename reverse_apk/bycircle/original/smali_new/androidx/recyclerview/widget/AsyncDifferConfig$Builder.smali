.class public final Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;
.super Ljava/lang/Object;
.source "AsyncDifferConfig.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/AsyncDifferConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private static sDiffExecutor:Ljava/util/concurrent/Executor;

.field private final static sExecutorLock:Ljava/lang/Object;

.field private mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;

.field private final mDiffCallback:Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
      "TT;>;"
    }
  .end annotation
.end field

.field private mMainThreadExecutor:Ljava/util/concurrent/Executor;

.method static constructor <clinit>()V
  .registers 1
  .line 145
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    sput-object v0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->sExecutorLock:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 85
    iput-object p1, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mDiffCallback:Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
    return-void
.end method

.method public build()Landroidx/recyclerview/widget/AsyncDifferConfig;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroidx/recyclerview/widget/AsyncDifferConfig<",
      "TT;>;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
  .line 130
    iget-object v0, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;
    if-nez v0, :L6
  .line 131
    sget-object v0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->sExecutorLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 132
    sget-object v1, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->sDiffExecutor:Ljava/util/concurrent/Executor;
    if-nez v1, :L1
    const/4 v1, 2
  .line 133
    invoke-static { v1 }, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    sput-object v1, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->sDiffExecutor:Ljava/util/concurrent/Executor;
  :L1
  .line 135
    monitor-exit v0
  :L2
  .line 136
    sget-object v0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->sDiffExecutor:Ljava/util/concurrent/Executor;
    iput-object v0, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;
    goto :L6
  :L3
    move-exception v1
  :L4
  .line 135
    monitor-exit v0
  :L5
    throw v1
  :L6
  .line 138
    new-instance v0, Landroidx/recyclerview/widget/AsyncDifferConfig;
    iget-object v1, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mMainThreadExecutor:Ljava/util/concurrent/Executor;
    iget-object v2, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;
    iget-object v3, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mDiffCallback:Landroidx/recyclerview/widget/DiffUtil$ItemCallback;
    invoke-direct { v0, v1, v2, v3 }, Landroidx/recyclerview/widget/AsyncDifferConfig;-><init>(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V
    return-object v0
.end method

.method public setBackgroundThreadExecutor(Ljava/util/concurrent/Executor;)Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Executor;",
      ")",
      "Landroidx/recyclerview/widget/AsyncDifferConfig$Builder<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 119
    iput-object p1, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mBackgroundThreadExecutor:Ljava/util/concurrent/Executor;
    return-object p0
.end method

.method public setMainThreadExecutor(Ljava/util/concurrent/Executor;)Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Executor;",
      ")",
      "Landroidx/recyclerview/widget/AsyncDifferConfig$Builder<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 102
    iput-object p1, p0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->mMainThreadExecutor:Ljava/util/concurrent/Executor;
    return-object p0
.end method
