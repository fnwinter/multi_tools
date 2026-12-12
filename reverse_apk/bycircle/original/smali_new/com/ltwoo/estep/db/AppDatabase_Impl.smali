.class public final Lcom/ltwoo/estep/db/AppDatabase_Impl;
.super Lcom/ltwoo/estep/db/AppDatabase;
.source "AppDatabase_Impl.java"

.field private volatile _gearDataDao:Lcom/ltwoo/estep/db/GearDataDao;

.method public constructor <init>()V
  .registers 1
  .line 34
    invoke-direct { p0 }, Lcom/ltwoo/estep/db/AppDatabase;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$100(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$200(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$300(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$400(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$500(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$602(Lcom/ltwoo/estep/db/AppDatabase_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)Landroidx/sqlite/db/SupportSQLiteDatabase;
  .registers 2
  .line 34
    iput-object p1, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mDatabase:Landroidx/sqlite/db/SupportSQLiteDatabase;
    return-object p1
.end method

.method static synthetic access$700(Lcom/ltwoo/estep/db/AppDatabase_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 2
  .line 34
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->internalInitInvalidationTracker(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    return-void
.end method

.method static synthetic access$800(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$900(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->mCallbacks:Ljava/util/List;
    return-object p0
.end method

.method public clearAllTables()V
  .catchall { :L0 .. :L1 } :L3
  .registers 5
  .line 122
    const-string v0, "VACUUM"
    const-string v1, "PRAGMA wal_checkpoint(FULL)"
    invoke-super { p0 }, Lcom/ltwoo/estep/db/AppDatabase;->assertNotMainThread()V
  .line 123
    invoke-super { p0 }, Lcom/ltwoo/estep/db/AppDatabase;->getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object v2
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v2
  :L0
  .line 125
    invoke-super { p0 }, Lcom/ltwoo/estep/db/AppDatabase;->beginTransaction()V
  .line 126
    const-string v3, "DELETE FROM `DataBean`"
    invoke-interface { v2, v3 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 127
    invoke-super { p0 }, Lcom/ltwoo/estep/db/AppDatabase;->setTransactionSuccessful()V
  :L1
  .line 129
    invoke-super { p0 }, Lcom/ltwoo/estep/db/AppDatabase;->endTransaction()V
  .line 130
    invoke-interface { v2, v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 131
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z
    move-result v1
    if-nez v1, :L2
  .line 132
    invoke-interface { v2, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  :L2
    return-void
  :L3
    move-exception v3
  .line 129
    invoke-super { p0 }, Lcom/ltwoo/estep/db/AppDatabase;->endTransaction()V
  .line 130
    invoke-interface { v2, v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 131
    invoke-interface { v2 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z
    move-result v1
    if-nez v1, :L4
  .line 132
    invoke-interface { v2, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  :L4
  .line 134
    throw v3
.end method

.method protected createInvalidationTracker()Landroidx/room/InvalidationTracker;
  .registers 7
  .line 115
    new-instance v0, Ljava/util/HashMap;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/HashMap;-><init>(I)V
  .line 116
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2, v1 }, Ljava/util/HashMap;-><init>(I)V
  .line 117
    new-instance v3, Landroidx/room/InvalidationTracker;
    const/4 v4, 1
    new-array v4, v4, [Ljava/lang/String;
    const-string v5, "DataBean"
    aput-object v5, v4, v1
    invoke-direct { v3, p0, v0, v2, v4 }, Landroidx/room/InvalidationTracker;-><init>(Landroidx/room/RoomDatabase;Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;)V
    return-object v3
.end method

.method protected createOpenHelper(Landroidx/room/DatabaseConfiguration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "configuration"
    }
  .end annotation
  .registers 6
  .line 39
    new-instance v0, Landroidx/room/RoomOpenHelper;
    new-instance v1, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;
    const/4 v2, 3
    invoke-direct { v1, p0, v2 }, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;-><init>(Lcom/ltwoo/estep/db/AppDatabase_Impl;I)V
    const-string v2, "c7d4cc8b394da4c5db693b33f721b138"
    const-string v3, "0430e200bb4289a9bc82a6226429291a"
    invoke-direct { v0, p1, v1, v2, v3 }, Landroidx/room/RoomOpenHelper;-><init>(Landroidx/room/DatabaseConfiguration;Landroidx/room/RoomOpenHelper$Delegate;Ljava/lang/String;Ljava/lang/String;)V
  .line 105
    iget-object v1, p1, Landroidx/room/DatabaseConfiguration;->context:Landroid/content/Context;
    invoke-static { v1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;->builder(Landroid/content/Context;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;
    move-result-object v1
    iget-object v2, p1, Landroidx/room/DatabaseConfiguration;->name:Ljava/lang/String;
  .line 106
    invoke-virtual { v1, v2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->name(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;
    move-result-object v1
  .line 107
    invoke-virtual { v1, v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->callback(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;)Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;
    move-result-object v0
  .line 108
    invoke-virtual { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration$Builder;->build()Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;
    move-result-object v0
  .line 109
    iget-object p1, p1, Landroidx/room/DatabaseConfiguration;->sqliteOpenHelperFactory:Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;->create(Landroidx/sqlite/db/SupportSQLiteOpenHelper$Configuration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object p1
    return-object p1
.end method

.method public gearDataDao()Lcom/ltwoo/estep/db/GearDataDao;
  .catchall { :L1 .. :L4 } :L3
  .registers 2
  .line 158
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->_gearDataDao:Lcom/ltwoo/estep/db/GearDataDao;
    if-eqz v0, :L0
  .line 159
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->_gearDataDao:Lcom/ltwoo/estep/db/GearDataDao;
    return-object v0
  :L0
  .line 161
    monitor-enter p0
  :L1
  .line 162
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->_gearDataDao:Lcom/ltwoo/estep/db/GearDataDao;
    if-nez v0, :L2
  .line 163
    new-instance v0, Lcom/ltwoo/estep/db/GearDataDao_Impl;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/db/GearDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
    iput-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->_gearDataDao:Lcom/ltwoo/estep/db/GearDataDao;
  :L2
  .line 165
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl;->_gearDataDao:Lcom/ltwoo/estep/db/GearDataDao;
    monitor-exit p0
    return-object v0
  :L3
    move-exception v0
  .line 166
    monitor-exit p0
  :L4
    throw v0
.end method

.method public getAutoMigrations(Ljava/util/Map;)Ljava/util/List;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoMigrationSpecsMap"
    }
  .end annotation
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
    const/4 p1, 0
  .line 153
    new-array p1, p1, [Landroidx/room/migration/Migration;
    invoke-static { p1 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    return-object p1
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
  .line 146
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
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
  .registers 4
  .line 139
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 140
    const-class v1, Lcom/ltwoo/estep/db/GearDataDao;
    invoke-static { }, Lcom/ltwoo/estep/db/GearDataDao_Impl;->getRequiredConverters()Ljava/util/List;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
.end method
