.class Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;
.super Ljava/lang/Object;
.implements Landroidx/sqlite/db/SupportSQLiteDatabase;
.source "FrameworkSQLiteDatabase.java"

.field private final static CONFLICT_VALUES:[Ljava/lang/String;

.field private final static EMPTY_STRING_ARRAY:[Ljava/lang/String;

.field private final mDelegate:Landroid/database/sqlite/SQLiteDatabase;

.method static constructor <clinit>()V
  .registers 4
    const/4 v0, 6
  .line 51
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, ""
    const/4 v2, 0
    aput-object v1, v0, v2
    const/4 v1, 1
    const-string v3, " OR ROLLBACK "
    aput-object v3, v0, v1
    const/4 v1, 2
    const-string v3, " OR ABORT "
    aput-object v3, v0, v1
    const/4 v1, 3
    const-string v3, " OR FAIL "
    aput-object v3, v0, v1
    const/4 v1, 4
    const-string v3, " OR IGNORE "
    aput-object v3, v0, v1
    const/4 v1, 5
    const-string v3, " OR REPLACE "
    aput-object v3, v0, v1
    sput-object v0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->CONFLICT_VALUES:[Ljava/lang/String;
  .line 53
    new-array v0, v2, [Ljava/lang/String;
    sput-object v0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->EMPTY_STRING_ARRAY:[Ljava/lang/String;
    return-void
.end method

.method constructor <init>(Landroid/database/sqlite/SQLiteDatabase;)V
  .registers 2
  .line 62
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 63
    iput-object p1, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    return-void
.end method

.method public beginTransaction()V
  .registers 2
  .line 73
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    return-void
.end method

.method public beginTransactionNonExclusive()V
  .registers 2
  .line 78
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransactionNonExclusive()V
    return-void
.end method

.method public beginTransactionWithListener(Landroid/database/sqlite/SQLiteTransactionListener;)V
  .registers 3
  .line 83
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransactionWithListener(Landroid/database/sqlite/SQLiteTransactionListener;)V
    return-void
.end method

.method public beginTransactionWithListenerNonExclusive(Landroid/database/sqlite/SQLiteTransactionListener;)V
  .registers 3
  .line 89
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransactionWithListenerNonExclusive(Landroid/database/sqlite/SQLiteTransactionListener;)V
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 338
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->close()V
    return-void
.end method

.method public compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
  .registers 4
  .line 68
    new-instance v0, Landroidx/sqlite/db/framework/FrameworkSQLiteStatement;
    iget-object v1, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v1, p1 }, Landroid/database/sqlite/SQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroid/database/sqlite/SQLiteStatement;
    move-result-object p1
    invoke-direct { v0, p1 }, Landroidx/sqlite/db/framework/FrameworkSQLiteStatement;-><init>(Landroid/database/sqlite/SQLiteStatement;)V
    return-object v0
.end method

.method public delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
  .registers 6
  .line 217
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "DELETE FROM "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 218
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const-string p2, ""
    goto :L1
  :L0
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, " WHERE "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  :L1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 219
    invoke-virtual { p0, p1 }, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object p1
  .line 220
    invoke-static { p1, p3 }, Landroidx/sqlite/db/SimpleSQLiteQuery;->bind(Landroidx/sqlite/db/SupportSQLiteProgram;[Ljava/lang/Object;)V
  .line 221
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I
    move-result p1
    return p1
.end method

.method public disableWriteAheadLogging()V
  .registers 2
  .line 317
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-static { v0 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api16Impl;->disableWriteAheadLogging(Landroid/database/sqlite/SQLiteDatabase;)V
    return-void
.end method

.method public enableWriteAheadLogging()Z
  .registers 2
  .line 311
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->enableWriteAheadLogging()Z
    move-result v0
    return v0
.end method

.method public endTransaction()V
  .registers 2
  .line 94
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-void
.end method

.method public execPerConnectionSQL(Ljava/lang/String;[Ljava/lang/Object;)V
  .registers 5
  .line 132
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 30
    if-lt v0, v1, :L0
  .line 133
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->execPerConnectionSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
  :L0
  .line 135
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "execPerConnectionSQL is not supported on a SDK version lower than 30, current version is: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public execSQL(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/database/SQLException;
    }
  .end annotation
  .registers 3
  .line 265
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    return-void
.end method

.method public execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/database/SQLException;
    }
  .end annotation
  .registers 4
  .line 270
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method

.method public getAttachedDbs()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Landroid/util/Pair<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 328
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->getAttachedDbs()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getMaximumSize()J
  .registers 3
  .line 152
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->getMaximumSize()J
    move-result-wide v0
    return-wide v0
.end method

.method public getPageSize()J
  .registers 3
  .line 162
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->getPageSize()J
    move-result-wide v0
    return-wide v0
.end method

.method public getPath()Ljava/lang/String;
  .registers 2
  .line 290
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getVersion()I
  .registers 2
  .line 142
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I
    move-result v0
    return v0
.end method

.method public inTransaction()Z
  .registers 2
  .line 104
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->inTransaction()Z
    move-result v0
    return v0
.end method

.method public insert(Ljava/lang/String;ILandroid/content/ContentValues;)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/database/SQLException;
    }
  .end annotation
  .registers 6
  .line 211
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v1, 0
    invoke-virtual { v0, p1, v1, p3, p2 }, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J
    move-result-wide p1
    return-wide p1
.end method

.method public isDatabaseIntegrityOk()Z
  .registers 2
  .line 333
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->isDatabaseIntegrityOk()Z
    move-result v0
    return v0
.end method

.method public isDbLockedByCurrentThread()Z
  .registers 2
  .line 109
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->isDbLockedByCurrentThread()Z
    move-result v0
    return v0
.end method

.method isDelegate(Landroid/database/sqlite/SQLiteDatabase;)Z
  .registers 3
  .line 345
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    if-ne v0, p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public isExecPerConnectionSQLSupported()Z
  .registers 3
  .line 124
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 30
    if-lt v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isOpen()Z
  .registers 2
  .line 280
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z
    move-result v0
    return v0
.end method

.method public isReadOnly()Z
  .registers 2
  .line 275
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->isReadOnly()Z
    move-result v0
    return v0
.end method

.method public isWriteAheadLoggingEnabled()Z
  .registers 2
  .line 323
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-static { v0 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api16Impl;->isWriteAheadLoggingEnabled(Landroid/database/sqlite/SQLiteDatabase;)Z
    move-result v0
    return v0
.end method

.method public needUpgrade(I)Z
  .registers 3
  .line 285
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroid/database/sqlite/SQLiteDatabase;->needUpgrade(I)Z
    move-result p1
    return p1
.end method

.method public query(Landroidx/sqlite/db/SupportSQLiteQuery;)Landroid/database/Cursor;
  .registers 6
  .line 183
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    new-instance v1, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase$1;
    invoke-direct { v1, p0, p1 }, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase$1;-><init>(Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;)V
  .line 190
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteQuery;->getSql()Ljava/lang/String;
    move-result-object p1
    sget-object v2, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->EMPTY_STRING_ARRAY:[Ljava/lang/String;
    const/4 v3, 0
  .line 183
    invoke-virtual { v0, v1, p1, v2, v3 }, Landroid/database/sqlite/SQLiteDatabase;->rawQueryWithFactory(Landroid/database/sqlite/SQLiteDatabase$CursorFactory;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method

.method public query(Landroidx/sqlite/db/SupportSQLiteQuery;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
  .registers 9
  .line 197
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteQuery;->getSql()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->EMPTY_STRING_ARRAY:[Ljava/lang/String;
    new-instance v5, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase$2;
    invoke-direct { v5, p0, p1 }, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase$2;-><init>(Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;)V
    const/4 v3, 0
    move-object v4, p2
    invoke-static/range { v0 .. v5 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api16Impl;->rawQueryWithFactory(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method

.method public query(Ljava/lang/String;)Landroid/database/Cursor;
  .registers 3
  .line 172
    new-instance v0, Landroidx/sqlite/db/SimpleSQLiteQuery;
    invoke-direct { v0, p1 }, Landroidx/sqlite/db/SimpleSQLiteQuery;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method

.method public query(Ljava/lang/String;[Ljava/lang/Object;)Landroid/database/Cursor;
  .registers 4
  .line 177
    new-instance v0, Landroidx/sqlite/db/SimpleSQLiteQuery;
    invoke-direct { v0, p1, p2 }, Landroidx/sqlite/db/SimpleSQLiteQuery;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V
    invoke-virtual { p0, v0 }, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;)Landroid/database/Cursor;
    move-result-object p1
    return-object p1
.end method

.method public setForeignKeyConstraintsEnabled(Z)V
  .registers 3
  .line 306
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-static { v0, p1 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api16Impl;->setForeignKeyConstraintsEnabled(Landroid/database/sqlite/SQLiteDatabase;Z)V
    return-void
.end method

.method public setLocale(Ljava/util/Locale;)V
  .registers 3
  .line 295
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroid/database/sqlite/SQLiteDatabase;->setLocale(Ljava/util/Locale;)V
    return-void
.end method

.method public setMaxSqlCacheSize(I)V
  .registers 3
  .line 300
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroid/database/sqlite/SQLiteDatabase;->setMaxSqlCacheSize(I)V
    return-void
.end method

.method public setMaximumSize(J)J
  .registers 4
  .line 157
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->setMaximumSize(J)J
    move-result-wide p1
    return-wide p1
.end method

.method public setPageSize(J)V
  .registers 4
  .line 167
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->setPageSize(J)V
    return-void
.end method

.method public setTransactionSuccessful()V
  .registers 2
  .line 99
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    return-void
.end method

.method public setVersion(I)V
  .registers 3
  .line 147
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroid/database/sqlite/SQLiteDatabase;->setVersion(I)V
    return-void
.end method

.method public update(Ljava/lang/String;ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/Object;)I
  .registers 12
    if-eqz p3, :L9
  .line 229
    invoke-virtual { p3 }, Landroid/content/ContentValues;->size()I
    move-result v0
    if-eqz v0, :L9
  .line 232
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 120
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 233
    const-string v1, "UPDATE "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 234
    sget-object v1, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->CONFLICT_VALUES:[Ljava/lang/String;
    aget-object p2, v1, p2
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 235
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 236
    const-string p1, " SET "
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 239
    invoke-virtual { p3 }, Landroid/content/ContentValues;->size()I
    move-result p1
    if-nez p5, :L0
    move p2, p1
    goto :L1
  :L0
  .line 240
    array-length p2, p5
    add-int/2addr p2, p1
  :L1
  .line 241
    new-array v1, p2, [Ljava/lang/Object;
  .line 243
    invoke-virtual { p3 }, Landroid/content/ContentValues;->keySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
    const/4 v3, 0
  :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L5
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    if-lez v3, :L3
  .line 244
    const-string v5, ","
    goto :L4
  :L3
    const-string v5, ""
  :L4
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 245
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v5, v3, 1
  .line 246
    invoke-virtual { p3, v4 }, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v4
    aput-object v4, v1, v3
  .line 247
    const-string v3, "=?"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move v3, v5
    goto :L2
  :L5
    if-eqz p5, :L7
    move p3, p1
  :L6
    if-ge p3, p2, :L7
    sub-int v2, p3, p1
  .line 251
    aget-object v2, p5, v2
    aput-object v2, v1, p3
    add-int/lit8 p3, p3, 1
    goto :L6
  :L7
  .line 254
    invoke-static { p4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L8
  .line 255
    const-string p1, " WHERE "
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 256
    invoke-virtual { v0, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L8
  .line 258
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object p1
  .line 259
    invoke-static { p1, v1 }, Landroidx/sqlite/db/SimpleSQLiteQuery;->bind(Landroidx/sqlite/db/SupportSQLiteProgram;[Ljava/lang/Object;)V
  .line 260
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I
    move-result p1
    return p1
  :L9
  .line 230
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Empty values"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public yieldIfContendedSafely()Z
  .registers 2
  .line 114
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->yieldIfContendedSafely()Z
    move-result v0
    return v0
.end method

.method public yieldIfContendedSafely(J)Z
  .registers 4
  .line 119
    iget-object v0, p0, Landroidx/sqlite/db/framework/FrameworkSQLiteDatabase;->mDelegate:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0, p1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->yieldIfContendedSafely(J)Z
    move-result p1
    return p1
.end method
