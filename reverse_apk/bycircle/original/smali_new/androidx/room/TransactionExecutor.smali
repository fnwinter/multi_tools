.class Landroidx/room/TransactionExecutor;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/Executor;
.source "TransactionExecutor.java"

.field private mActive:Ljava/lang/Runnable;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mTasks:Ljava/util/ArrayDeque;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayDeque<",
      "Ljava/lang/Runnable;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/util/concurrent/Executor;)V
  .registers 3
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    new-instance v0, Ljava/util/ArrayDeque;
    invoke-direct { v0 }, Ljava/util/ArrayDeque;-><init>()V
    iput-object v0, p0, Landroidx/room/TransactionExecutor;->mTasks:Ljava/util/ArrayDeque;
  .line 38
    iput-object p1, p0, Landroidx/room/TransactionExecutor;->mExecutor:Ljava/util/concurrent/Executor;
    return-void
.end method

.method public declared-synchronized execute(Ljava/lang/Runnable;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 43
    iget-object v0, p0, Landroidx/room/TransactionExecutor;->mTasks:Ljava/util/ArrayDeque;
    new-instance v1, Landroidx/room/TransactionExecutor$1;
    invoke-direct { v1, p0, p1 }, Landroidx/room/TransactionExecutor$1;-><init>(Landroidx/room/TransactionExecutor;Ljava/lang/Runnable;)V
    invoke-virtual { v0, v1 }, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z
  .line 53
    iget-object p1, p0, Landroidx/room/TransactionExecutor;->mActive:Ljava/lang/Runnable;
    if-nez p1, :L1
  .line 54
    invoke-virtual { p0 }, Landroidx/room/TransactionExecutor;->scheduleNext()V
  :L1
  .line 56
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method declared-synchronized scheduleNext()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 60
    iget-object v0, p0, Landroidx/room/TransactionExecutor;->mTasks:Ljava/util/ArrayDeque;
    invoke-virtual { v0 }, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Runnable;
    iput-object v0, p0, Landroidx/room/TransactionExecutor;->mActive:Ljava/lang/Runnable;
    if-eqz v0, :L1
  .line 61
    iget-object v1, p0, Landroidx/room/TransactionExecutor;->mExecutor:Ljava/util/concurrent/Executor;
    invoke-interface { v1, v0 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
  :L1
  .line 63
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method
