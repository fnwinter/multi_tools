.class final Landroidx/room/AutoCloser;
.super Ljava/lang/Object;
.source "AutoCloser.java"

.field final mAutoCloseTimeoutInMs:J

.field final mAutoCloser:Ljava/lang/Runnable;

.field mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;

.field private mDelegateOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;

.field private final mExecuteAutoCloser:Ljava/lang/Runnable;

.field final mExecutor:Ljava/util/concurrent/Executor;

.field private final mHandler:Landroid/os/Handler;

.field mLastDecrementRefCountTimeStamp:J

.field final mLock:Ljava/lang/Object;

.field private mManuallyClosed:Z

.field mOnAutoCloseCallback:Ljava/lang/Runnable;

.field mRefCount:I

.method constructor <init>(JLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/Executor;)V
  .registers 8
  .line 142
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 46
    iput-object v0, p0, Landroidx/room/AutoCloser;->mDelegateOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .line 49
    new-instance v1, Landroid/os/Handler;
  .line 50
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v1, p0, Landroidx/room/AutoCloser;->mHandler:Landroid/os/Handler;
  .line 53
    iput-object v0, p0, Landroidx/room/AutoCloser;->mOnAutoCloseCallback:Ljava/lang/Runnable;
  .line 57
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    iput-object v0, p0, Landroidx/room/AutoCloser;->mLock:Ljava/lang/Object;
    const/4 v0, 0
  .line 68
    iput v0, p0, Landroidx/room/AutoCloser;->mRefCount:I
  .line 73
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    iput-wide v1, p0, Landroidx/room/AutoCloser;->mLastDecrementRefCountTimeStamp:J
  .line 81
    iput-boolean v0, p0, Landroidx/room/AutoCloser;->mManuallyClosed:Z
  .line 83
    new-instance v0, Landroidx/room/AutoCloser$1;
    invoke-direct { v0, p0 }, Landroidx/room/AutoCloser$1;-><init>(Landroidx/room/AutoCloser;)V
    iput-object v0, p0, Landroidx/room/AutoCloser;->mExecuteAutoCloser:Ljava/lang/Runnable;
  .line 91
    new-instance v0, Landroidx/room/AutoCloser$2;
    invoke-direct { v0, p0 }, Landroidx/room/AutoCloser$2;-><init>(Landroidx/room/AutoCloser;)V
    iput-object v0, p0, Landroidx/room/AutoCloser;->mAutoCloser:Ljava/lang/Runnable;
  .line 143
    invoke-virtual { p3, p1, p2 }, Ljava/util/concurrent/TimeUnit;->toMillis(J)J
    move-result-wide p1
    iput-wide p1, p0, Landroidx/room/AutoCloser;->mAutoCloseTimeoutInMs:J
  .line 144
    iput-object p4, p0, Landroidx/room/AutoCloser;->mExecutor:Ljava/util/concurrent/Executor;
    return-void
.end method

.method public closeDatabaseIfOpen()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 269
    iget-object v0, p0, Landroidx/room/AutoCloser;->mLock:Ljava/lang/Object;
    monitor-enter v0
    const/4 v1, 1
  :L0
  .line 270
    iput-boolean v1, p0, Landroidx/room/AutoCloser;->mManuallyClosed:Z
  .line 272
    iget-object v1, p0, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    if-eqz v1, :L1
  .line 273
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->close()V
  :L1
    const/4 v1, 0
  .line 275
    iput-object v1, p0, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
  .line 276
    monitor-exit v0
    return-void
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
.end method

.method public decrementCountAndScheduleClose()V
  .catchall { :L0 .. :L5 } :L4
  .registers 6
  .line 229
    iget-object v0, p0, Landroidx/room/AutoCloser;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 230
    iget v1, p0, Landroidx/room/AutoCloser;->mRefCount:I
    if-lez v1, :L3
    add-int/lit8 v1, v1, -1
  .line 236
    iput v1, p0, Landroidx/room/AutoCloser;->mRefCount:I
    if-nez v1, :L2
  .line 240
    iget-object v1, p0, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    if-nez v1, :L1
  .line 242
    monitor-exit v0
    return-void
  :L1
  .line 244
    iget-object v1, p0, Landroidx/room/AutoCloser;->mHandler:Landroid/os/Handler;
    iget-object v2, p0, Landroidx/room/AutoCloser;->mExecuteAutoCloser:Ljava/lang/Runnable;
    iget-wide v3, p0, Landroidx/room/AutoCloser;->mAutoCloseTimeoutInMs:J
    invoke-virtual { v1, v2, v3, v4 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L2
  .line 246
    monitor-exit v0
    return-void
  :L3
  .line 231
    new-instance v1, Ljava/lang/IllegalStateException;
    const-string v2, "ref count is 0 or lower but we're supposed to decrement"
    invoke-direct { v1, v2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L4
    move-exception v1
  .line 246
    monitor-exit v0
  :L5
    throw v1
.end method

.method public executeRefCountingFunction(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Ljava/lang/Object;",
      ">(",
      "Landroidx/arch/core/util/Function<",
      "Landroidx/sqlite/db/SupportSQLiteDatabase;",
      "TV;>;)TV;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 173
    invoke-virtual { p0 }, Landroidx/room/AutoCloser;->incrementCountAndEnsureDbIsOpen()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
  .line 174
    invoke-interface { p1, v0 }, Landroidx/arch/core/util/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
  :L1
  .line 176
    invoke-virtual { p0 }, Landroidx/room/AutoCloser;->decrementCountAndScheduleClose()V
    return-object p1
  :L2
    move-exception p1
    invoke-virtual { p0 }, Landroidx/room/AutoCloser;->decrementCountAndScheduleClose()V
  .line 177
    throw p1
.end method

.method public getDelegateDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 258
    iget-object v0, p0, Landroidx/room/AutoCloser;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 259
    iget-object v1, p0, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    monitor-exit v0
    return-object v1
  :L1
    move-exception v1
  .line 260
    monitor-exit v0
  :L2
    throw v1
.end method

.method public getRefCountForTest()I
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 297
    iget-object v0, p0, Landroidx/room/AutoCloser;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 298
    iget v1, p0, Landroidx/room/AutoCloser;->mRefCount:I
    monitor-exit v0
    return v1
  :L1
    move-exception v1
  .line 299
    monitor-exit v0
  :L2
    throw v1
.end method

.method public incrementCountAndEnsureDbIsOpen()Landroidx/sqlite/db/SupportSQLiteDatabase;
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 195
    iget-object v0, p0, Landroidx/room/AutoCloser;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 197
    iget-object v1, p0, Landroidx/room/AutoCloser;->mHandler:Landroid/os/Handler;
    iget-object v2, p0, Landroidx/room/AutoCloser;->mExecuteAutoCloser:Ljava/lang/Runnable;
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
  .line 199
    iget v1, p0, Landroidx/room/AutoCloser;->mRefCount:I
    add-int/lit8 v1, v1, 1
    iput v1, p0, Landroidx/room/AutoCloser;->mRefCount:I
  .line 201
    iget-boolean v1, p0, Landroidx/room/AutoCloser;->mManuallyClosed:Z
    if-nez v1, :L3
  .line 205
    iget-object v1, p0, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    if-eqz v1, :L1
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->isOpen()Z
    move-result v1
    if-eqz v1, :L1
  .line 206
    iget-object v1, p0, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    monitor-exit v0
    return-object v1
  :L1
  .line 211
    iget-object v1, p0, Landroidx/room/AutoCloser;->mDelegateOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    if-eqz v1, :L2
  .line 212
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v1
    iput-object v1, p0, Landroidx/room/AutoCloser;->mDelegateDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
  .line 219
    monitor-exit v0
    return-object v1
  :L2
  .line 214
    new-instance v1, Ljava/lang/IllegalStateException;
    const-string v2, "AutoCloser has not been initialized. Please file a bug against Room at: https://issuetracker.google.com/issues/new?component=413107&template=1096568"
    invoke-direct { v1, v2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L3
  .line 202
    new-instance v1, Ljava/lang/IllegalStateException;
    const-string v2, "Attempting to open already closed database."
    invoke-direct { v1, v2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L4
    move-exception v1
  .line 220
    monitor-exit v0
  :L5
    throw v1
.end method

.method public init(Landroidx/sqlite/db/SupportSQLiteOpenHelper;)V
  .registers 3
  .line 155
    iget-object v0, p0, Landroidx/room/AutoCloser;->mDelegateOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    if-eqz v0, :L0
  .line 156
    const-string p1, "ROOM"
    const-string v0, "AutoCloser initialized multiple times. Please file a bug against room at: https://issuetracker.google.com/issues/new?component=413107&template=1096568"
    invoke-static { p1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 161
    iput-object p1, p0, Landroidx/room/AutoCloser;->mDelegateOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    return-void
.end method

.method public isActive()Z
  .registers 2
  .line 287
    iget-boolean v0, p0, Landroidx/room/AutoCloser;->mManuallyClosed:Z
    xor-int/lit8 v0, v0, 1
    return v0
.end method

.method public setAutoCloseCallback(Ljava/lang/Runnable;)V
  .registers 2
  .line 309
    iput-object p1, p0, Landroidx/room/AutoCloser;->mOnAutoCloseCallback:Ljava/lang/Runnable;
    return-void
.end method
