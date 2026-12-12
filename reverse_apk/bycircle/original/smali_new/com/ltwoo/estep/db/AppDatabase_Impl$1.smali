.class Lcom/ltwoo/estep/db/AppDatabase_Impl$1;
.super Landroidx/room/RoomOpenHelper$Delegate;
.source "AppDatabase_Impl.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/db/AppDatabase_Impl;->createOpenHelper(Landroidx/room/DatabaseConfiguration;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;

.method constructor <init>(Lcom/ltwoo/estep/db/AppDatabase_Impl;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      "this$0",
      "version"
    }
  .end annotation
  .registers 3
  .line 39
    iput-object p1, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-direct { p0, p2 }, Landroidx/room/RoomOpenHelper$Delegate;-><init>(I)V
    return-void
.end method

.method public createAllTables(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "_db"
    }
  .end annotation
  .registers 3
  .line 42
    const-string v0, "CREATE TABLE IF NOT EXISTS `DataBean` (`id` INTEGER NOT NULL, `dmId` INTEGER NOT NULL, `gear` INTEGER NOT NULL, `value` TEXT, PRIMARY KEY(`id`))"
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 43
    const-string v0, "CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)"
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 44
    const-string v0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, 'c7d4cc8b394da4c5db693b33f721b138')"
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
    return-void
.end method

.method public dropAllTables(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "_db"
    }
  .end annotation
  .registers 5
  .line 49
    const-string v0, "DROP TABLE IF EXISTS `DataBean`"
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 50
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$000(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L1
  .line 51
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$100(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 52
    iget-object v2, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v2 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$200(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v2
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/room/RoomDatabase$Callback;
    invoke-virtual { v2, p1 }, Landroidx/room/RoomDatabase$Callback;->onDestructiveMigration(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method protected onCreate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "_db"
    }
  .end annotation
  .registers 5
  .line 59
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$300(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L1
  .line 60
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$400(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 61
    iget-object v2, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v2 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$500(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v2
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/room/RoomDatabase$Callback;
    invoke-virtual { v2, p1 }, Landroidx/room/RoomDatabase$Callback;->onCreate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public onOpen(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "_db"
    }
  .end annotation
  .registers 5
  .line 68
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$602(Lcom/ltwoo/estep/db/AppDatabase_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)Landroidx/sqlite/db/SupportSQLiteDatabase;
  .line 69
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$700(Lcom/ltwoo/estep/db/AppDatabase_Impl;Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .line 70
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$800(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L1
  .line 71
    iget-object v0, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v0 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$900(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 72
    iget-object v2, p0, Lcom/ltwoo/estep/db/AppDatabase_Impl$1;->this$0:Lcom/ltwoo/estep/db/AppDatabase_Impl;
    invoke-static { v2 }, Lcom/ltwoo/estep/db/AppDatabase_Impl;->access$1000(Lcom/ltwoo/estep/db/AppDatabase_Impl;)Ljava/util/List;
    move-result-object v2
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/room/RoomDatabase$Callback;
    invoke-virtual { v2, p1 }, Landroidx/room/RoomDatabase$Callback;->onOpen(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public onPostMigrate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "_db"
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public onPreMigrate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "_db"
    }
  .end annotation
  .registers 2
  .line 79
    invoke-static { p1 }, Landroidx/room/util/DBUtil;->dropFtsSyncTriggers(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    return-void
.end method

.method protected onValidateSchema(Landroidx/sqlite/db/SupportSQLiteDatabase;)Landroidx/room/RoomOpenHelper$ValidationResult;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "_db"
    }
  .end annotation
  .registers 14
  .line 88
    new-instance v0, Ljava/util/HashMap;
    const/4 v1, 4
    invoke-direct { v0, v1 }, Ljava/util/HashMap;-><init>(I)V
  .line 89
    new-instance v2, Landroidx/room/util/TableInfo$Column;
    const/4 v7, 0
    const/4 v8, 1
    const-string v3, "id"
    const-string v4, "INTEGER"
    const/4 v5, 1
    const/4 v6, 1
    invoke-direct/range { v2 .. v8 }, Landroidx/room/util/TableInfo$Column;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
    const-string v1, "id"
    invoke-virtual { v0, v1, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 90
    new-instance v3, Landroidx/room/util/TableInfo$Column;
    const/4 v8, 0
    const/4 v9, 1
    const-string v4, "dmId"
    const-string v5, "INTEGER"
    const/4 v7, 0
    invoke-direct/range { v3 .. v9 }, Landroidx/room/util/TableInfo$Column;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
    const-string v1, "dmId"
    invoke-virtual { v0, v1, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 91
    new-instance v4, Landroidx/room/util/TableInfo$Column;
    const/4 v9, 0
    const/4 v10, 1
    const-string v5, "gear"
    const-string v6, "INTEGER"
    const/4 v7, 1
    const/4 v8, 0
    invoke-direct/range { v4 .. v10 }, Landroidx/room/util/TableInfo$Column;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
    const-string v1, "gear"
    invoke-virtual { v0, v1, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 92
    new-instance v5, Landroidx/room/util/TableInfo$Column;
    const/4 v10, 0
    const/4 v11, 1
    const-string/jumbo v6, "value"
    const-string v7, "TEXT"
    const/4 v9, 0
    invoke-direct/range { v5 .. v11 }, Landroidx/room/util/TableInfo$Column;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
    const-string/jumbo v1, "value"
    invoke-virtual { v0, v1, v5 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 93
    new-instance v1, Ljava/util/HashSet;
    const/4 v2, 0
    invoke-direct { v1, v2 }, Ljava/util/HashSet;-><init>(I)V
  .line 94
    new-instance v3, Ljava/util/HashSet;
    invoke-direct { v3, v2 }, Ljava/util/HashSet;-><init>(I)V
  .line 95
    new-instance v4, Landroidx/room/util/TableInfo;
    const-string v5, "DataBean"
    invoke-direct { v4, v5, v0, v1, v3 }, Landroidx/room/util/TableInfo;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;)V
  .line 96
    invoke-static { p1, v5 }, Landroidx/room/util/TableInfo;->read(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Landroidx/room/util/TableInfo;
    move-result-object p1
  .line 97
    invoke-virtual { v4, p1 }, Landroidx/room/util/TableInfo;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 98
    new-instance v0, Landroidx/room/RoomOpenHelper$ValidationResult;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "DataBean(com.ltwoo.estep.module.main.GearDataListBean.DataBean).\n Expected:\n"
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "\n Found:\n"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, v2, p1 }, Landroidx/room/RoomOpenHelper$ValidationResult;-><init>(ZLjava/lang/String;)V
    return-object v0
  :L0
  .line 102
    new-instance p1, Landroidx/room/RoomOpenHelper$ValidationResult;
    const/4 v0, 1
    const/4 v1, 0
    invoke-direct { p1, v0, v1 }, Landroidx/room/RoomOpenHelper$ValidationResult;-><init>(ZLjava/lang/String;)V
    return-object p1
.end method
