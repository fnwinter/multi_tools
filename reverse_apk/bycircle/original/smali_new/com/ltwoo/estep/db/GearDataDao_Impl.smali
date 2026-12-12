.class public final Lcom/ltwoo/estep/db/GearDataDao_Impl;
.super Ljava/lang/Object;
.implements Lcom/ltwoo/estep/db/GearDataDao;
.source "GearDataDao_Impl.java"

.field private final __db:Landroidx/room/RoomDatabase;

.field private final __insertionAdapterOfDataBean:Landroidx/room/EntityInsertionAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/room/EntityInsertionAdapter<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field private final __preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;

.method static bridge synthetic \u002d$$Nest$fget__db(Lcom/ltwoo/estep/db/GearDataDao_Impl;)Landroidx/room/RoomDatabase;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    return-object p0
.end method

.method public constructor <init>(Landroidx/room/RoomDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "__db"
    }
  .end annotation
  .registers 3
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
  .line 36
    new-instance v0, Lcom/ltwoo/estep/db/GearDataDao_Impl$1;
    invoke-direct { v0, p0, p1 }, Lcom/ltwoo/estep/db/GearDataDao_Impl$1;-><init>(Lcom/ltwoo/estep/db/GearDataDao_Impl;Landroidx/room/RoomDatabase;)V
    iput-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__insertionAdapterOfDataBean:Landroidx/room/EntityInsertionAdapter;
  .line 54
    new-instance v0, Lcom/ltwoo/estep/db/GearDataDao_Impl$2;
    invoke-direct { v0, p0, p1 }, Lcom/ltwoo/estep/db/GearDataDao_Impl$2;-><init>(Lcom/ltwoo/estep/db/GearDataDao_Impl;Landroidx/room/RoomDatabase;)V
    iput-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;
    return-void
.end method

.method public static getRequiredConverters()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Class<",
      "*>;>;"
    }
  .end annotation
  .registers 1
  .line 172
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public deleteAll()V
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .line 77
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V
  .line 78
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;
    invoke-virtual { v0 }, Landroidx/room/SharedSQLiteStatement;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  .line 79
    iget-object v1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v1 }, Landroidx/room/RoomDatabase;->beginTransaction()V
  :L0
  .line 81
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I
  .line 82
    iget-object v1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v1 }, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
  :L1
  .line 84
    iget-object v1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v1 }, Landroidx/room/RoomDatabase;->endTransaction()V
  .line 85
    iget-object v1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;
    invoke-virtual { v1, v0 }, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-void
  :L2
    move-exception v1
  .line 84
    iget-object v2, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v2 }, Landroidx/room/RoomDatabase;->endTransaction()V
  .line 85
    iget-object v2, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__preparedStmtOfDeleteAll:Landroidx/room/SharedSQLiteStatement;
    invoke-virtual { v2, v0 }, Landroidx/room/SharedSQLiteStatement;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 86
    throw v1
.end method

.method public varargs insertData([Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "data"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 65
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->assertNotSuspendingTransaction()V
  .line 66
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->beginTransaction()V
  :L0
  .line 68
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__insertionAdapterOfDataBean:Landroidx/room/EntityInsertionAdapter;
    invoke-virtual { v0, p1 }, Landroidx/room/EntityInsertionAdapter;->insert([Ljava/lang/Object;)V
  .line 69
    iget-object p1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { p1 }, Landroidx/room/RoomDatabase;->setTransactionSuccessful()V
  :L1
  .line 71
    iget-object p1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { p1 }, Landroidx/room/RoomDatabase;->endTransaction()V
    return-void
  :L2
    move-exception p1
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->endTransaction()V
  .line 72
    throw p1
.end method

.method public loadAllData()Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;>;"
    }
  .end annotation
  .registers 6
  .line 92
    const-string v0, "SELECT * FROM DataBean"
    const/4 v1, 0
    invoke-static { v0, v1 }, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;
    move-result-object v0
  .line 93
    iget-object v2, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/String;
    const-string v4, "DataBean"
    aput-object v4, v3, v1
    new-instance v4, Lcom/ltwoo/estep/db/GearDataDao_Impl$3;
    invoke-direct { v4, p0, v0 }, Lcom/ltwoo/estep/db/GearDataDao_Impl$3;-><init>(Lcom/ltwoo/estep/db/GearDataDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    invoke-static { v2, v1, v3, v4 }, Landroidx/room/rxjava3/RxRoom;->createFlowable(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
    return-object v0
.end method

.method public searchGearFromId(I)Lio/reactivex/rxjava3/core/Flowable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "dmId"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lio/reactivex/rxjava3/core/Flowable<",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;>;"
    }
  .end annotation
  .registers 6
  .line 132
    const-string v0, "SELECT * FROM DataBean where dmId = ?"
    const/4 v1, 1
    invoke-static { v0, v1 }, Landroidx/room/RoomSQLiteQuery;->acquire(Ljava/lang/String;I)Landroidx/room/RoomSQLiteQuery;
    move-result-object v0
    int-to-long v2, p1
  .line 134
    invoke-virtual { v0, v1, v2, v3 }, Landroidx/room/RoomSQLiteQuery;->bindLong(IJ)V
  .line 135
    iget-object p1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl;->__db:Landroidx/room/RoomDatabase;
    new-array v1, v1, [Ljava/lang/String;
    const-string v2, "DataBean"
    const/4 v3, 0
    aput-object v2, v1, v3
    new-instance v2, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;
    invoke-direct { v2, p0, v0 }, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;-><init>(Lcom/ltwoo/estep/db/GearDataDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
    invoke-static { p1, v3, v1, v2 }, Landroidx/room/rxjava3/RxRoom;->createFlowable(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object p1
    return-object p1
.end method
