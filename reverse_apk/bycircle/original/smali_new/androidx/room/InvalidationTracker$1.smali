.class Landroidx/room/InvalidationTracker$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "InvalidationTracker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/InvalidationTracker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/room/InvalidationTracker;

.method constructor <init>(Landroidx/room/InvalidationTracker;)V
  .registers 2
  .line 404
    iput-object p1, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private checkUpdatedTable()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .registers 5
  .line 459
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
  .line 460
    iget-object v1, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v1, v1, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    new-instance v2, Landroidx/sqlite/db/SimpleSQLiteQuery;
    const-string v3, "SELECT * FROM room_table_modification_log WHERE invalidated = 1;"
    invoke-direct { v2, v3 }, Landroidx/sqlite/db/SimpleSQLiteQuery;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v2 }, Landroidx/room/RoomDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;)Landroid/database/Cursor;
    move-result-object v1
  :L0
  .line 463
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v2
    if-eqz v2, :L2
    const/4 v2, 0
  .line 464
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getInt(I)I
    move-result v2
  .line 465
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  :L1
    goto :L0
  :L2
  .line 468
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 470
    invoke-virtual { v0 }, Ljava/util/HashSet;->isEmpty()Z
    move-result v1
    if-nez v1, :L3
  .line 471
    iget-object v1, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v1, v1, Landroidx/room/InvalidationTracker;->mCleanupStatement:Landroidx/sqlite/db/SupportSQLiteStatement;
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I
  :L3
    return-object v0
  :L4
    move-exception v0
  .line 468
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 469
    throw v0
.end method

.method public run()V
  .catch Ljava/lang/IllegalStateException; { :L0 .. :L1 } :L16
  .catch Landroid/database/sqlite/SQLiteException; { :L0 .. :L1 } :L15
  .catchall { :L0 .. :L1 } :L14
  .catch Ljava/lang/IllegalStateException; { :L3 .. :L4 } :L16
  .catch Landroid/database/sqlite/SQLiteException; { :L3 .. :L4 } :L15
  .catchall { :L3 .. :L4 } :L14
  .catch Ljava/lang/IllegalStateException; { :L5 .. :L6 } :L16
  .catch Landroid/database/sqlite/SQLiteException; { :L5 .. :L6 } :L15
  .catchall { :L5 .. :L6 } :L14
  .catch Ljava/lang/IllegalStateException; { :L7 .. :L8 } :L16
  .catch Landroid/database/sqlite/SQLiteException; { :L7 .. :L8 } :L15
  .catchall { :L7 .. :L8 } :L14
  .catchall { :L8 .. :L9 } :L12
  .catch Ljava/lang/IllegalStateException; { :L9 .. :L10 } :L16
  .catch Landroid/database/sqlite/SQLiteException; { :L9 .. :L10 } :L15
  .catchall { :L9 .. :L10 } :L14
  .catch Ljava/lang/IllegalStateException; { :L13 .. :L14 } :L16
  .catch Landroid/database/sqlite/SQLiteException; { :L13 .. :L14 } :L15
  .catchall { :L13 .. :L14 } :L14
  .catchall { :L17 .. :L18 } :L14
  .catchall { :L20 .. :L24 } :L23
  .registers 6
  .line 407
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->getCloseLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
  .line 409
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
    const/4 v1, 0
  :L0
  .line 412
    iget-object v2, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    invoke-virtual { v2 }, Landroidx/room/InvalidationTracker;->ensureInitialization()Z
    move-result v2
  :L1
    if-nez v2, :L3
  .line 443
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 445
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L25
  :L2
  .line 446
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    invoke-virtual { v0 }, Landroidx/room/AutoCloser;->decrementCountAndScheduleClose()V
    return-void
  :L3
  .line 416
    iget-object v2, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v2, v2, Landroidx/room/InvalidationTracker;->mPendingRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v3, 1
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z
    move-result v2
  :L4
    if-nez v2, :L5
  .line 443
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 445
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L25
    goto :L2
  :L5
  .line 421
    iget-object v2, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v2, v2, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v2 }, Landroidx/room/RoomDatabase;->inTransaction()Z
    move-result v2
  :L6
    if-eqz v2, :L7
  .line 443
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 445
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L25
    goto :L2
  :L7
  .line 430
    iget-object v2, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v2, v2, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v2 }, Landroidx/room/RoomDatabase;->getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object v2
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v2
  .line 431
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->beginTransactionNonExclusive()V
  :L8
  .line 433
    invoke-direct { p0 }, Landroidx/room/InvalidationTracker$1;->checkUpdatedTable()Ljava/util/Set;
    move-result-object v1
  .line 434
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->setTransactionSuccessful()V
  :L9
  .line 436
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->endTransaction()V
  :L10
  .line 443
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 445
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L19
  :L11
  .line 446
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    invoke-virtual { v0 }, Landroidx/room/AutoCloser;->decrementCountAndScheduleClose()V
    goto :L19
  :L12
    move-exception v3
  :L13
  .line 436
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->endTransaction()V
  .line 437
    throw v3
  :L14
    move-exception v1
    goto :L26
  :L15
    move-exception v2
    goto :L17
  :L16
    move-exception v2
  :L17
  .line 440
    const-string v3, "ROOM"
    const-string v4, "Cannot run invalidation tracker. Is the db closed?"
    invoke-static { v3, v4, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L18
  .line 443
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 445
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L19
    goto :L11
  :L19
    if-eqz v1, :L25
  .line 449
    invoke-interface { v1 }, Ljava/util/Set;->isEmpty()Z
    move-result v0
    if-nez v0, :L25
  .line 450
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    monitor-enter v0
  :L20
  .line 451
    iget-object v2, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v2, v2, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    invoke-virtual { v2 }, Landroidx/arch/core/internal/SafeIterableMap;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L21
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L22
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 452
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/room/InvalidationTracker$ObserverWrapper;
    invoke-virtual { v3, v1 }, Landroidx/room/InvalidationTracker$ObserverWrapper;->notifyByTableInvalidStatus(Ljava/util/Set;)V
    goto :L21
  :L22
  .line 454
    monitor-exit v0
    goto :L25
  :L23
    move-exception v1
    monitor-exit v0
  :L24
    throw v1
  :L25
    return-void
  :L26
  .line 443
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 445
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L27
  .line 446
    iget-object v0, p0, Landroidx/room/InvalidationTracker$1;->this$0:Landroidx/room/InvalidationTracker;
    iget-object v0, v0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    invoke-virtual { v0 }, Landroidx/room/AutoCloser;->decrementCountAndScheduleClose()V
  :L27
  .line 448
    throw v1
.end method
