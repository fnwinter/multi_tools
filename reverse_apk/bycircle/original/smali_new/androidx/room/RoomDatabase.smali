.class public abstract Landroidx/room/RoomDatabase;
.super Ljava/lang/Object;
.source "RoomDatabase.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/RoomDatabase$QueryCallback;,
    Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;,
    Landroidx/room/RoomDatabase$Callback;,
    Landroidx/room/RoomDatabase$MigrationContainer;,
    Landroidx/room/RoomDatabase$Builder;,
    Landroidx/room/RoomDatabase$JournalMode;
  }
.end annotation

.field private final static DB_IMPL_SUFFIX:Ljava/lang/String; = "_Impl"

.field public final static MAX_BIND_PARAMETER_CNT:I = 999

.field private mAllowMainThreadQueries:Z

.field private mAutoCloser:Landroidx/room/AutoCloser;

.field protected mAutoMigrationSpecs:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;"
    }
  .end annotation
.end field

.field private final mBackingFieldMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field protected mCallbacks:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field private final mCloseLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field protected volatile mDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field private final mInvalidationTracker:Landroidx/room/InvalidationTracker;

.field private mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;

.field private mQueryExecutor:Ljava/util/concurrent/Executor;

.field private final mSuspendingTransactionId:Ljava/lang/ThreadLocal;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ThreadLocal<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private mTransactionExecutor:Ljava/util/concurrent/Executor;

.field private final mTypeConverters:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field mWriteAheadLoggingEnabled:Z

.method public constructor <init>()V
  .registers 2
  .line 185
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 114
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    invoke-direct { v0 }, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mCloseLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;
  .line 137
    new-instance v0, Ljava/lang/ThreadLocal;
    invoke-direct { v0 }, Ljava/lang/ThreadLocal;-><init>()V
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mSuspendingTransactionId:Ljava/lang/ThreadLocal;
  .line 149
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 150
    invoke-static { v0 }, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mBackingFieldMap:Ljava/util/Map;
  .line 186
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->createInvalidationTracker()Landroidx/room/InvalidationTracker;
    move-result-object v0
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
  .line 187
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mTypeConverters:Ljava/util/Map;
  .line 188
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mAutoMigrationSpecs:Ljava/util/Map;
    return-void
.end method

.method private internalBeginTransaction()V
  .registers 3
  .line 565
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->assertNotMainThread()V
  .line 566
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
  .line 567
    iget-object v1, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
    invoke-virtual { v1, v0 }, Landroidx/room/InvalidationTracker;->syncTriggers(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .line 569
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->isWriteAheadLoggingEnabled()Z
    move-result v1
    if-eqz v1, :L0
  .line 570
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->beginTransactionNonExclusive()V
    return-void
  :L0
  .line 572
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->beginTransaction()V
    return-void
.end method

.method private internalEndTransaction()V
  .registers 2
  .line 594
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->endTransaction()V
  .line 595
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->inTransaction()Z
    move-result v0
    if-nez v0, :L0
  .line 598
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
    invoke-virtual { v0 }, Landroidx/room/InvalidationTracker;->refreshVersionsAsync()V
  :L0
    return-void
.end method

.method private static isMainThread()Z
  .registers 2
  .line 1608
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Looper;->getThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    if-ne v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private unwrapOpenHelper(Ljava/lang/Class;Landroidx/sqlite/db/SupportSQLiteOpenHelper;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper;",
      ")TT;"
    }
  .end annotation
  .registers 4
  .line 339
    invoke-virtual { p1, p2 }, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-object p2
  :L0
  .line 342
    instance-of v0, p2, Landroidx/room/DelegatingOpenHelper;
    if-eqz v0, :L1
  .line 343
    check-cast p2, Landroidx/room/DelegatingOpenHelper;
    invoke-interface { p2 }, Landroidx/room/DelegatingOpenHelper;->getDelegate()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object p2
    invoke-direct { p0, p1, p2 }, Landroidx/room/RoomDatabase;->unwrapOpenHelper(Ljava/lang/Class;Landroidx/sqlite/db/SupportSQLiteOpenHelper;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public assertNotMainThread()V
  .registers 3
  .line 465
    iget-boolean v0, p0, Landroidx/room/RoomDatabase;->mAllowMainThreadQueries:Z
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 468
    invoke-static { }, Landroidx/room/RoomDatabase;->isMainThread()Z
    move-result v0
    if-nez v0, :L2
  :L1
    return-void
  :L2
  .line 469
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot access database on the main thread since it may potentially lock the UI for a long period of time."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public assertNotSuspendingTransaction()V
  .registers 3
  .line 483
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->inTransaction()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mSuspendingTransactionId:Ljava/lang/ThreadLocal;
    invoke-virtual { v0 }, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 484
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot access database on a different coroutine context inherited from a suspending transaction."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    return-void
.end method

.method public beginTransaction()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 553
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->assertNotMainThread()V
  .line 554
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mAutoCloser:Landroidx/room/AutoCloser;
    if-nez v0, :L0
  .line 555
    invoke-direct { p0 }, Landroidx/room/RoomDatabase;->internalBeginTransaction()V
    return-void
  :L0
  .line 557
    new-instance v1, Landroidx/room/RoomDatabase$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Landroidx/room/RoomDatabase$$ExternalSyntheticLambda1;-><init>(Landroidx/room/RoomDatabase;)V
    invoke-virtual { v0, v1 }, Landroidx/room/AutoCloser;->executeRefCountingFunction(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    return-void
.end method

.method public abstract clearAllTables()V
.end method

.method public close()V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 444
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->isOpen()Z
    move-result v0
    if-eqz v0, :L3
  .line 445
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mCloseLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    invoke-virtual { v0 }, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;
    move-result-object v0
  .line 446
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 448
    iget-object v1, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
    invoke-virtual { v1 }, Landroidx/room/InvalidationTracker;->stopMultiInstanceInvalidation()V
  .line 449
    iget-object v1, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->close()V
  :L1
  .line 451
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L2
    move-exception v1
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 452
    throw v1
  :L3
    return-void
.end method

.method public compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
  .registers 3
  .line 541
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->assertNotMainThread()V
  .line 542
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V
  .line 543
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
    invoke-interface { v0, p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object p1
    return-object p1
.end method

.method protected abstract createInvalidationTracker()Landroidx/room/InvalidationTracker;
.end method

.method protected abstract createOpenHelper(Landroidx/room/DatabaseConfiguration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
.end method

.method public endTransaction()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 583
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mAutoCloser:Landroidx/room/AutoCloser;
    if-nez v0, :L0
  .line 584
    invoke-direct { p0 }, Landroidx/room/RoomDatabase;->internalEndTransaction()V
    return-void
  :L0
  .line 586
    new-instance v1, Landroidx/room/RoomDatabase$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Landroidx/room/RoomDatabase$$ExternalSyntheticLambda0;-><init>(Landroidx/room/RoomDatabase;)V
    invoke-virtual { v0, v1 }, Landroidx/room/AutoCloser;->executeRefCountingFunction(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    return-void
.end method

.method public getAutoMigrations(Ljava/util/Map;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;)",
      "Ljava/util/List<",
      "Landroidx/room/migration/Migration;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 325
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method getBackingFieldMap()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 159
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mBackingFieldMap:Ljava/util/Map;
    return-object v0
.end method

.method getCloseLock()Ljava/util/concurrent/locks/Lock;
  .registers 2
  .line 130
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mCloseLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    invoke-virtual { v0 }, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;
    move-result-object v0
    return-object v0
.end method

.method public getInvalidationTracker()Landroidx/room/InvalidationTracker;
  .registers 2
  .line 695
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
    return-object v0
.end method

.method public getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .registers 2
  .line 355
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    return-object v0
.end method

.method public getQueryExecutor()Ljava/util/concurrent/Executor;
  .registers 2
  .line 607
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mQueryExecutor:Ljava/util/concurrent/Executor;
    return-object v0
.end method

.method public getRequiredAutoMigrationSpecs()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/Class<",
      "+",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 406
    invoke-static { }, Ljava/util/Collections;->emptySet()Ljava/util/Set;
    move-result-object v0
    return-object v0
.end method

.method protected getRequiredTypeConverters()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/util/List<",
      "Ljava/lang/Class<",
      "*>;>;>;"
    }
  .end annotation
  .registers 2
  .line 391
    invoke-static { }, Ljava/util/Collections;->emptyMap()Ljava/util/Map;
    move-result-object v0
    return-object v0
.end method

.method getSuspendingTransactionId()Ljava/lang/ThreadLocal;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/ThreadLocal<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 146
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mSuspendingTransactionId:Ljava/lang/ThreadLocal;
    return-object v0
.end method

.method public getTransactionExecutor()Ljava/util/concurrent/Executor;
  .registers 2
  .line 615
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mTransactionExecutor:Ljava/util/concurrent/Executor;
    return-object v0
.end method

.method public getTypeConverter(Ljava/lang/Class;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)TT;"
    }
  .end annotation
  .registers 3
  .line 175
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mTypeConverters:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public inTransaction()Z
  .registers 2
  .line 706
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z
    move-result v0
    return v0
.end method

.method public init(Landroidx/room/DatabaseConfiguration;)V
  .registers 12
  .line 198
    invoke-virtual { p0, p1 }, Landroidx/room/RoomDatabase;->createOpenHelper(Landroidx/room/DatabaseConfiguration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object v0
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .line 200
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->getRequiredAutoMigrationSpecs()Ljava/util/Set;
    move-result-object v0
  .line 201
    new-instance v1, Ljava/util/BitSet;
    invoke-direct { v1 }, Ljava/util/BitSet;-><init>()V
  .line 202
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    const/4 v3, -1
    const/4 v4, 1
    if-eqz v2, :L5
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Class;
  .line 204
    iget-object v5, p1, Landroidx/room/DatabaseConfiguration;->autoMigrationSpecs:Ljava/util/List;
    invoke-interface { v5 }, Ljava/util/List;->size()I
    move-result v5
    sub-int/2addr v5, v4
  :L1
    if-ltz v5, :L3
  .line 207
    iget-object v4, p1, Landroidx/room/DatabaseConfiguration;->autoMigrationSpecs:Ljava/util/List;
    invoke-interface { v4, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
  .line 208
    invoke-virtual { v4 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v4
    invoke-virtual { v2, v4 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v4
    if-eqz v4, :L2
  .line 210
    invoke-virtual { v1, v5 }, Ljava/util/BitSet;->set(I)V
    move v3, v5
    goto :L3
  :L2
    add-int/lit8 v5, v5, -1
    goto :L1
  :L3
    if-ltz v3, :L4
  .line 219
    iget-object v4, p0, Landroidx/room/RoomDatabase;->mAutoMigrationSpecs:Ljava/util/Map;
    iget-object v5, p1, Landroidx/room/DatabaseConfiguration;->autoMigrationSpecs:Ljava/util/List;
    invoke-interface { v5, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/room/migration/AutoMigrationSpec;
    invoke-interface { v4, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L4
  .line 215
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "A required auto migration spec ("
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 216
    invoke-virtual { v2 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ") is missing in the database configuration."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 222
    iget-object v0, p1, Landroidx/room/DatabaseConfiguration;->autoMigrationSpecs:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    sub-int/2addr v0, v4
  :L6
    if-ltz v0, :L8
  .line 224
    invoke-virtual { v1, v0 }, Ljava/util/BitSet;->get(I)Z
    move-result v2
    if-eqz v2, :L7
    add-int/lit8 v0, v0, -1
    goto :L6
  :L7
  .line 225
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Unexpected auto migration specs found. Annotate AutoMigrationSpec implementation with @ProvidedAutoMigrationSpec annotation or remove this spec from the builder."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L8
  .line 232
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mAutoMigrationSpecs:Ljava/util/Map;
    invoke-virtual { p0, v0 }, Landroidx/room/RoomDatabase;->getAutoMigrations(Ljava/util/Map;)Ljava/util/List;
    move-result-object v0
  .line 233
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L9
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L10
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/room/migration/Migration;
  .line 234
    iget-object v5, p1, Landroidx/room/DatabaseConfiguration;->migrationContainer:Landroidx/room/RoomDatabase$MigrationContainer;
    invoke-virtual { v5 }, Landroidx/room/RoomDatabase$MigrationContainer;->getMigrations()Ljava/util/Map;
    move-result-object v5
    iget v6, v1, Landroidx/room/migration/Migration;->startVersion:I
  .line 235
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-interface { v5, v6 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L9
  .line 237
    iget-object v5, p1, Landroidx/room/DatabaseConfiguration;->migrationContainer:Landroidx/room/RoomDatabase$MigrationContainer;
    new-array v6, v4, [Landroidx/room/migration/Migration;
    aput-object v1, v6, v2
    invoke-virtual { v5, v6 }, Landroidx/room/RoomDatabase$MigrationContainer;->addMigrations([Landroidx/room/migration/Migration;)V
    goto :L9
  :L10
  .line 242
    const-class v0, Landroidx/room/SQLiteCopyOpenHelper;
    iget-object v1, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-direct { p0, v0, v1 }, Landroidx/room/RoomDatabase;->unwrapOpenHelper(Ljava/lang/Class;Landroidx/sqlite/db/SupportSQLiteOpenHelper;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/room/SQLiteCopyOpenHelper;
    if-eqz v0, :L11
  .line 245
    invoke-virtual { v0, p1 }, Landroidx/room/SQLiteCopyOpenHelper;->setDatabaseConfiguration(Landroidx/room/DatabaseConfiguration;)V
  :L11
  .line 248
    const-class v0, Landroidx/room/AutoClosingRoomOpenHelper;
    iget-object v1, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .line 249
    invoke-direct { p0, v0, v1 }, Landroidx/room/RoomDatabase;->unwrapOpenHelper(Ljava/lang/Class;Landroidx/sqlite/db/SupportSQLiteOpenHelper;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/room/AutoClosingRoomOpenHelper;
    if-eqz v0, :L12
  .line 252
    invoke-virtual { v0 }, Landroidx/room/AutoClosingRoomOpenHelper;->getAutoCloser()Landroidx/room/AutoCloser;
    move-result-object v0
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mAutoCloser:Landroidx/room/AutoCloser;
  .line 253
    iget-object v1, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
    invoke-virtual { v1, v0 }, Landroidx/room/InvalidationTracker;->setAutoCloser(Landroidx/room/AutoCloser;)V
  :L12
  .line 259
    iget-object v0, p1, Landroidx/room/DatabaseConfiguration;->journalMode:Landroidx/room/RoomDatabase$JournalMode;
    sget-object v1, Landroidx/room/RoomDatabase$JournalMode;->WRITE_AHEAD_LOGGING:Landroidx/room/RoomDatabase$JournalMode;
    if-ne v0, v1, :L13
    move v2, v4
  :L13
  .line 260
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0, v2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V
  .line 262
    iget-object v0, p1, Landroidx/room/DatabaseConfiguration;->callbacks:Ljava/util/List;
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mCallbacks:Ljava/util/List;
  .line 263
    iget-object v0, p1, Landroidx/room/DatabaseConfiguration;->queryExecutor:Ljava/util/concurrent/Executor;
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mQueryExecutor:Ljava/util/concurrent/Executor;
  .line 264
    new-instance v0, Landroidx/room/TransactionExecutor;
    iget-object v1, p1, Landroidx/room/DatabaseConfiguration;->transactionExecutor:Ljava/util/concurrent/Executor;
    invoke-direct { v0, v1 }, Landroidx/room/TransactionExecutor;-><init>(Ljava/util/concurrent/Executor;)V
    iput-object v0, p0, Landroidx/room/RoomDatabase;->mTransactionExecutor:Ljava/util/concurrent/Executor;
  .line 265
    iget-boolean v0, p1, Landroidx/room/DatabaseConfiguration;->allowMainThreadQueries:Z
    iput-boolean v0, p0, Landroidx/room/RoomDatabase;->mAllowMainThreadQueries:Z
  .line 266
    iput-boolean v2, p0, Landroidx/room/RoomDatabase;->mWriteAheadLoggingEnabled:Z
  .line 267
    iget-object v0, p1, Landroidx/room/DatabaseConfiguration;->multiInstanceInvalidationServiceIntent:Landroid/content/Intent;
    if-eqz v0, :L14
  .line 268
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
    iget-object v1, p1, Landroidx/room/DatabaseConfiguration;->context:Landroid/content/Context;
    iget-object v2, p1, Landroidx/room/DatabaseConfiguration;->name:Ljava/lang/String;
    iget-object v5, p1, Landroidx/room/DatabaseConfiguration;->multiInstanceInvalidationServiceIntent:Landroid/content/Intent;
    invoke-virtual { v0, v1, v2, v5 }, Landroidx/room/InvalidationTracker;->startMultiInstanceInvalidation(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V
  :L14
  .line 272
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->getRequiredTypeConverters()Ljava/util/Map;
    move-result-object v0
  .line 276
    new-instance v1, Ljava/util/BitSet;
    invoke-direct { v1 }, Ljava/util/BitSet;-><init>()V
  .line 277
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L15
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L22
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 278
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Class;
  .line 279
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L16
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L15
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/Class;
  .line 282
    iget-object v7, p1, Landroidx/room/DatabaseConfiguration;->typeConverters:Ljava/util/List;
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v7
    sub-int/2addr v7, v4
  :L17
    if-ltz v7, :L19
  .line 284
    iget-object v8, p1, Landroidx/room/DatabaseConfiguration;->typeConverters:Ljava/util/List;
    invoke-interface { v8, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
  .line 285
    invoke-virtual { v8 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v8
    invoke-virtual { v6, v8 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v8
    if-eqz v8, :L18
  .line 287
    invoke-virtual { v1, v7 }, Ljava/util/BitSet;->set(I)V
    goto :L20
  :L18
    add-int/lit8 v7, v7, -1
    goto :L17
  :L19
    move v7, v3
  :L20
    if-ltz v7, :L21
  .line 297
    iget-object v8, p0, Landroidx/room/RoomDatabase;->mTypeConverters:Ljava/util/Map;
    iget-object v9, p1, Landroidx/room/DatabaseConfiguration;->typeConverters:Ljava/util/List;
    invoke-interface { v9, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v7
    invoke-interface { v8, v6, v7 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L16
  :L21
  .line 292
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "A required type converter ("
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ") for "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 294
    invoke-virtual { v5 }, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " is missing in the database configuration."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L22
  .line 301
    iget-object v0, p1, Landroidx/room/DatabaseConfiguration;->typeConverters:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    sub-int/2addr v0, v4
  :L23
    if-ltz v0, :L25
  .line 303
    invoke-virtual { v1, v0 }, Ljava/util/BitSet;->get(I)Z
    move-result v2
    if-eqz v2, :L24
    add-int/lit8 v0, v0, -1
    goto :L23
  :L24
  .line 304
    iget-object p1, p1, Landroidx/room/DatabaseConfiguration;->typeConverters:Ljava/util/List;
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
  .line 305
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unexpected type converter "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". Annotate TypeConverter class with @ProvidedTypeConverter annotation or remove this converter from the builder."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L25
    return-void
.end method

.method protected internalInitInvalidationTracker(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 3
  .line 682
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mInvalidationTracker:Landroidx/room/InvalidationTracker;
    invoke-virtual { v0, p1 }, Landroidx/room/InvalidationTracker;->internalInit(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    return-void
.end method

.method public isOpen()Z
  .registers 2
  .line 432
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L0
  .line 433
    invoke-virtual { v0 }, Landroidx/room/AutoCloser;->isActive()Z
    move-result v0
    return v0
  :L0
  .line 436
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    if-eqz v0, :L1
  .line 437
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->isOpen()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
    return v0
  :L1
    const/4 v0, 0
    return v0
.end method

.method synthetic lambda$beginTransaction$0$androidx\u002droom\u002dRoomDatabase(Landroidx/sqlite/db/SupportSQLiteDatabase;)Ljava/lang/Object;
  .registers 2
  .line 558
    invoke-direct { p0 }, Landroidx/room/RoomDatabase;->internalBeginTransaction()V
    const/4 p1, 0
    return-object p1
.end method

.method synthetic lambda$endTransaction$1$androidx\u002droom\u002dRoomDatabase(Landroidx/sqlite/db/SupportSQLiteDatabase;)Ljava/lang/Object;
  .registers 2
  .line 587
    invoke-direct { p0 }, Landroidx/room/RoomDatabase;->internalEndTransaction()V
    const/4 p1, 0
    return-object p1
.end method

.method public query(Landroidx/sqlite/db/SupportSQLiteQuery;)Landroid/database/Cursor;
  .registers 3
    const/4 v0, 0
  .line 513
    invoke-virtual { p0, p1, v0 }, Landroidx/room/RoomDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method

.method public query(Landroidx/sqlite/db/SupportSQLiteQuery;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
  .registers 4
  .line 525
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->assertNotMainThread()V
  .line 526
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V
    if-eqz p2, :L0
  .line 528
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
    invoke-interface { v0, p1, p2 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
  :L0
  .line 530
    iget-object p2, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { p2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object p2
    invoke-interface { p2, p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method

.method public query(Ljava/lang/String;[Ljava/lang/Object;)Landroid/database/Cursor;
  .registers 5
  .line 502
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
    new-instance v1, Landroidx/sqlite/db/SimpleSQLiteQuery;
    invoke-direct { v1, p1, p2 }, Landroidx/sqlite/db/SimpleSQLiteQuery;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V
    invoke-interface { v0, v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method

.method public runInTransaction(Ljava/util/concurrent/Callable;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/Callable<",
      "TV;>;)TV;"
    }
  .end annotation
  .catch Ljava/lang/RuntimeException; { :L0 .. :L1 } :L6
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L5 } :L2
  .catchall { :L7 .. :L8 } :L2
  .registers 2
  .line 659
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->beginTransaction()V
  :L0
  .line 661
    invoke-interface { p1 }, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;
    move-result-object p1
  .line 662
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
  :L1
  .line 670
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->endTransaction()V
    return-object p1
  :L2
    move-exception p1
    goto :L8
  :L3
    move-exception p1
  :L4
  .line 667
    invoke-static { p1 }, Landroidx/room/util/SneakyThrow;->reThrow(Ljava/lang/Exception;)V
  :L5
  .line 670
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->endTransaction()V
    const/4 p1, 0
    return-object p1
  :L6
    move-exception p1
  :L7
  .line 665
    throw p1
  :L8
  .line 670
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->endTransaction()V
  .line 671
    throw p1
.end method

.method public runInTransaction(Ljava/lang/Runnable;)V
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  .line 638
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->beginTransaction()V
  :L0
  .line 640
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
  .line 641
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
  :L1
  .line 643
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->endTransaction()V
    return-void
  :L2
    move-exception p1
    invoke-virtual { p0 }, Landroidx/room/RoomDatabase;->endTransaction()V
  .line 644
    throw p1
.end method

.method public setTransactionSuccessful()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 625
    iget-object v0, p0, Landroidx/room/RoomDatabase;->mOpenHelper:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->setTransactionSuccessful()V
    return-void
.end method
