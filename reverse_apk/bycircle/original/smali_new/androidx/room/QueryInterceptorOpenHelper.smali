.class final Landroidx/room/QueryInterceptorOpenHelper;
.super Ljava/lang/Object;
.implements Landroidx/sqlite/db/SupportSQLiteOpenHelper;
.implements Landroidx/room/DelegatingOpenHelper;
.source "QueryInterceptorOpenHelper.java"

.field private final mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;

.field private final mQueryCallback:Landroidx/room/RoomDatabase$QueryCallback;

.field private final mQueryCallbackExecutor:Ljava/util/concurrent/Executor;

.method constructor <init>(Landroidx/sqlite/db/SupportSQLiteOpenHelper;Landroidx/room/RoomDatabase$QueryCallback;Ljava/util/concurrent/Executor;)V
  .registers 4
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput-object p1, p0, Landroidx/room/QueryInterceptorOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .line 39
    iput-object p2, p0, Landroidx/room/QueryInterceptorOpenHelper;->mQueryCallback:Landroidx/room/RoomDatabase$QueryCallback;
  .line 40
    iput-object p3, p0, Landroidx/room/QueryInterceptorOpenHelper;->mQueryCallbackExecutor:Ljava/util/concurrent/Executor;
    return-void
.end method

.method public close()V
  .registers 2
  .line 69
    iget-object v0, p0, Landroidx/room/QueryInterceptorOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->close()V
    return-void
.end method

.method public getDatabaseName()Ljava/lang/String;
  .registers 2
  .line 46
    iget-object v0, p0, Landroidx/room/QueryInterceptorOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getDelegate()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .registers 2
  .line 75
    iget-object v0, p0, Landroidx/room/QueryInterceptorOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    return-object v0
.end method

.method public getReadableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
  .registers 5
  .line 63
    new-instance v0, Landroidx/room/QueryInterceptorDatabase;
    iget-object v1, p0, Landroidx/room/QueryInterceptorOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getReadableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v1
    iget-object v2, p0, Landroidx/room/QueryInterceptorOpenHelper;->mQueryCallback:Landroidx/room/RoomDatabase$QueryCallback;
    iget-object v3, p0, Landroidx/room/QueryInterceptorOpenHelper;->mQueryCallbackExecutor:Ljava/util/concurrent/Executor;
    invoke-direct { v0, v1, v2, v3 }, Landroidx/room/QueryInterceptorDatabase;-><init>(Landroidx/sqlite/db/SupportSQLiteDatabase;Landroidx/room/RoomDatabase$QueryCallback;Ljava/util/concurrent/Executor;)V
    return-object v0
.end method

.method public getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
  .registers 5
  .line 57
    new-instance v0, Landroidx/room/QueryInterceptorDatabase;
    iget-object v1, p0, Landroidx/room/QueryInterceptorOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v1
    iget-object v2, p0, Landroidx/room/QueryInterceptorOpenHelper;->mQueryCallback:Landroidx/room/RoomDatabase$QueryCallback;
    iget-object v3, p0, Landroidx/room/QueryInterceptorOpenHelper;->mQueryCallbackExecutor:Ljava/util/concurrent/Executor;
    invoke-direct { v0, v1, v2, v3 }, Landroidx/room/QueryInterceptorDatabase;-><init>(Landroidx/sqlite/db/SupportSQLiteDatabase;Landroidx/room/RoomDatabase$QueryCallback;Ljava/util/concurrent/Executor;)V
    return-object v0
.end method

.method public setWriteAheadLoggingEnabled(Z)V
  .registers 3
  .line 52
    iget-object v0, p0, Landroidx/room/QueryInterceptorOpenHelper;->mDelegate:Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    invoke-interface { v0, p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->setWriteAheadLoggingEnabled(Z)V
    return-void
.end method
