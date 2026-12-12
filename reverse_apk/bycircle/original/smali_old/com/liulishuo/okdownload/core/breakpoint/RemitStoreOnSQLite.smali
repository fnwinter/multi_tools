.class public Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncExecutor$RemitAgent;
.implements Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
.source "RemitStoreOnSQLite.java"

.field private final static TAG:Ljava/lang/String; = "RemitStoreOnSQLite"

.field private final onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;

.field private final remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;

.field private final sqLiteHelper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;

.field private final sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;

.method constructor <init>(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;)V
  .registers 3
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    new-instance v0, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-direct { v0, p0 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;-><init>(Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncExecutor$RemitAgent;)V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
  .line 43
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
  .line 44
    iget-object v0, p1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->onCache:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .line 45
    iget-object p1, p1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->helper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqLiteHelper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;
    return-void
.end method

.method constructor <init>(Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;)V
  .registers 5
  .line 50
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 51
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
  .line 53
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
  .line 54
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .line 55
    iput-object p4, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqLiteHelper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;
    return-void
.end method

.method public static setRemitToDBDelayMillis(I)V
  .registers 4
  .line 169
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->breakpointStore()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
    move-result-object v0
  .line 170
    instance-of v1, v0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;
    if-eqz v1, :L0
    const/4 v1, 0
  .line 175
    invoke-static { v1, p0 }, Ljava/lang/Math;->max(II)I
    move-result p0
  .line 176
    check-cast v0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;
    iget-object v0, v0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    int-to-long v1, p0
    iput-wide v1, v0, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->delayMillis:J
    return-void
  :L0
  .line 171
    new-instance p0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "The current store is "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " not RemitStoreOnSQLite!"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public createAndInsert(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 64
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->isNotFreeToDatabase(I)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    invoke-interface { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->createAndInsert(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p1
    return-object p1
  :L0
  .line 66
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->createAndInsert(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p1
    return-object p1
.end method

.method public findAnotherInfoFromCompare(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 4
  .line 126
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1, p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->findAnotherInfoFromCompare(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p1
    return-object p1
.end method

.method public findOrCreateId(Lcom/liulishuo/okdownload/DownloadTask;)I
  .registers 3
  .line 120
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->findOrCreateId(Lcom/liulishuo/okdownload/DownloadTask;)I
    move-result p1
    return p1
.end method

.method public get(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 3
  .line 59
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->get(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p1
    return-object p1
.end method

.method public getAfterCompleted(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 2
    const/4 p1, 0
    return-object p1
.end method

.method public getResponseFilename(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 138
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->getResponseFilename(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public isFileDirty(I)Z
  .registers 3
  .line 134
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->isFileDirty(I)Z
    move-result p1
    return p1
.end method

.method public isOnlyMemoryCache()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public markFileClear(I)Z
  .registers 3
  .line 110
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->markFileClear(I)Z
    move-result p1
    return p1
.end method

.method public markFileDirty(I)Z
  .registers 3
  .line 106
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->markFileDirty(I)Z
    move-result p1
    return p1
.end method

.method public onSyncToFilesystemSuccess(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;IJ)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 76
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->isNotFreeToDatabase(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 77
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onSyncToFilesystemSuccess(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;IJ)V
    return-void
  :L0
  .line 81
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->onSyncToFilesystemSuccess(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;IJ)V
    return-void
.end method

.method public onTaskEnd(ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .registers 5
  .line 92
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    invoke-interface { v0, p1, p2, p3 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onTaskEnd(ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .line 94
    sget-object p3, Lcom/liulishuo/okdownload/core/cause/EndCause;->COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    if-ne p2, p3, :L0
  .line 95
    iget-object p2, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-virtual { p2, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->discard(I)V
    goto :L1
  :L0
  .line 97
    iget-object p2, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-virtual { p2, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->endAndEnsureToDB(I)V
  :L1
    return-void
.end method

.method public onTaskStart(I)V
  .registers 3
  .line 70
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->onTaskStart(I)V
  .line 71
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->onTaskStart(I)V
    return-void
.end method

.method public remove(I)V
  .registers 3
  .line 114
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    invoke-interface { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->remove(I)V
  .line 116
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->discard(I)V
    return-void
.end method

.method public removeInfo(I)V
  .registers 3
  .line 165
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqLiteHelper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;->removeInfo(I)V
    return-void
.end method

.method public syncCacheToDB(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 156
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqLiteHelper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;->removeInfo(I)V
  .line 158
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    invoke-interface { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->get(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p1
    if-eqz p1, :L1
  .line 159
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFilename()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalOffset()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-gtz v0, :L0
    goto :L1
  :L0
  .line 161
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqLiteHelper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;->insert(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  :L1
    return-void
.end method

.method public syncCacheToDB(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L4
  .registers 4
  .line 143
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqLiteHelper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointSQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v0
  .line 144
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L0
  .line 146
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 147
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->syncCacheToDB(I)V
    goto :L1
  :L2
  .line 149
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L3
  .line 151
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-void
  :L4
    move-exception p1
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
  .line 152
    throw p1
.end method

.method public update(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 85
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->remitHelper:Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/RemitSyncToDBHelper;->isNotFreeToDatabase(I)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->sqliteCache:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    invoke-interface { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->update(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Z
    move-result p1
    return p1
  :L0
  .line 87
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/RemitStoreOnSQLite;->onSQLiteWrapper:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnSQLite;->update(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Z
    move-result p1
    return p1
.end method
