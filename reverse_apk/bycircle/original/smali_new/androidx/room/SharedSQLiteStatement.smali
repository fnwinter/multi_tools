.class public abstract Landroidx/room/SharedSQLiteStatement;
.super Ljava/lang/Object;
.source "SharedSQLiteStatement.java"

.field private final mDatabase:Landroidx/room/RoomDatabase;

.field private final mLock:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile mStmt:Landroidx/sqlite/db/SupportSQLiteStatement;

.method public constructor <init>(Landroidx/room/RoomDatabase;)V
  .registers 4
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    iput-object v0, p0, Landroidx/room/SharedSQLiteStatement;->mLock:Ljava/util/concurrent/atomic/AtomicBoolean;
  .line 49
    iput-object p1, p0, Landroidx/room/SharedSQLiteStatement;->mDatabase:Landroidx/room/RoomDatabase;
    return-void
.end method

.method private createNewStatement()Landroidx/sqlite/db/SupportSQLiteStatement;
  .registers 3
  .line 64
    invoke-virtual { p0 }, Landroidx/room/SharedSQLiteStatement;->createQuery()Ljava/lang/String;
    move-result-object v0
  .line 65
    iget-object v1, p0, Landroidx/room/SharedSQLiteStatement;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v1, v0 }, Landroidx/room/RoomDatabase;->compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
    return-object v0
.end method

.method private getStmt(Z)Landroidx/sqlite/db/SupportSQLiteStatement;
  .registers 2
    if-eqz p1, :L1
  .line 71
    iget-object p1, p0, Landroidx/room/SharedSQLiteStatement;->mStmt:Landroidx/sqlite/db/SupportSQLiteStatement;
    if-nez p1, :L0
  .line 72
    invoke-direct { p0 }, Landroidx/room/SharedSQLiteStatement;->createNewStatement()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object p1
    iput-object p1, p0, Landroidx/room/SharedSQLiteStatement;->mStmt:Landroidx/sqlite/db/SupportSQLiteStatement;
  :L0
  .line 74
    iget-object p1, p0, Landroidx/room/SharedSQLiteStatement;->mStmt:Landroidx/sqlite/db/SupportSQLiteStatement;
    return-object p1
  :L1
  .line 77
    invoke-direct { p0 }, Landroidx/room/SharedSQLiteStatement;->createNewStatement()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object p1
    return-object p1
.end method

.method public acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
  .registers 4
  .line 86
    invoke-virtual { p0 }, Landroidx/room/SharedSQLiteStatement;->assertNotMainThread()V
  .line 87
    iget-object v0, p0, Landroidx/room/SharedSQLiteStatement;->mLock:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z
    move-result v0
    invoke-direct { p0, v0 }, Landroidx/room/SharedSQLiteStatement;->getStmt(Z)Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
    return-object v0
.end method

.method protected assertNotMainThread()V
  .registers 2
  .line 60
    iget-object v0, p0, Landroidx/room/SharedSQLiteStatement;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->assertNotMainThread()V
    return-void
.end method

.method protected abstract createQuery()Ljava/lang/String;
.end method

.method public release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .registers 3
  .line 96
    iget-object v0, p0, Landroidx/room/SharedSQLiteStatement;->mStmt:Landroidx/sqlite/db/SupportSQLiteStatement;
    if-ne p1, v0, :L0
  .line 97
    iget-object p1, p0, Landroidx/room/SharedSQLiteStatement;->mLock:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
  :L0
    return-void
.end method
