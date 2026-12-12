.class public final Lcom/baidu/trace/w;
.super Landroid/database/sqlite/SQLiteOpenHelper;

.field private a:Landroid/database/sqlite/SQLiteOpenHelper;

.field private b:Landroid/content/Context;

.method static bridge synthetic \u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/w;->a:Landroid/database/sqlite/SQLiteOpenHelper;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetb(Lcom/baidu/trace/w;)Landroid/content/Context;
  .registers 1
    iget-object p0, p0, Lcom/baidu/trace/w;->b:Landroid/content/Context;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fputa(Lcom/baidu/trace/w;Landroid/database/sqlite/SQLiteOpenHelper;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/w;->a:Landroid/database/sqlite/SQLiteOpenHelper;
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputb(Lcom/baidu/trace/w;Landroid/content/Context;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/w;->b:Landroid/content/Context;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 12
    const/4 v0, 3
    const-string v1, "BAIDUTRACE.db"
    const/4 v2, 0
    invoke-direct { p0, p1, v1, v2, v0 }, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    iput-object v2, p0, Lcom/baidu/trace/w;->a:Landroid/database/sqlite/SQLiteOpenHelper;
    iput-object v2, p0, Lcom/baidu/trace/w;->b:Landroid/content/Context;
    invoke-virtual { p1 }, Landroid/content/Context;->databaseList()[Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L6
    array-length v2, v0
    if-nez v2, :L0
    goto :L6
  :L0
    array-length v2, v0
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L1
    if-ge v4, v2, :L4
    aget-object v6, v0, v4
    invoke-virtual { v1, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    const-string v8, "LBSTRACE.db"
    if-eqz v7, :L2
    invoke-virtual { p1, v8 }, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z
    goto :L5
  :L2
    invoke-virtual { v8, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L3
    const/4 v5, 1
  :L3
    add-int/lit8 v4, v4, 1
    goto :L1
  :L4
    move v3, v5
  :L5
    if-eqz v3, :L6
    iput-object p1, p0, Lcom/baidu/trace/w;->b:Landroid/content/Context;
    new-instance v4, Lcom/baidu/trace/z;
    const/4 v8, 0
    const/4 v9, 1
    const-string v7, "LBSTRACE.db"
    move-object v5, p0
    move-object v6, p1
    invoke-direct/range { v4 .. v9 }, Lcom/baidu/trace/z;-><init>(Lcom/baidu/trace/w;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    iput-object v4, v5, Lcom/baidu/trace/w;->a:Landroid/database/sqlite/SQLiteOpenHelper;
    return-void
  :L6
    move-object v5, p0
    return-void
.end method

.method protected static a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 3
  :L0
    invoke-virtual { p0, p1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
  :L1
    return-void
.end method

.method protected static b(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
    invoke-virtual { p0, p1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
  :L1
    return-object p0
  :L2
    const/4 p0, 0
    return-object p0
.end method

.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 4
  :L0
    const-string v0, "CREATE TABLE if not exists trace_location (loc_time INTEGER, entity_name VARCHAR(128), location_data BLOB);"
    invoke-virtual { p1, v0 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "CREATE TABLE if not exists trace_fence (fence_id INTEGER PRIMARY KEY AUTOINCREMENT, fence_name VARCHAR(128), monitored_person VARCHAR(128), coord_type VARCHAR(16), denoise INTEGER, fence_shape VARCHAR(16), create_time VARCHAR(32), modify_time VARCHAR(32), monitored_status VARCHAR(16), fence_extern_info TEXT);"
    invoke-virtual { p1, v0 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    const-string v0, "CREATE TABLE if not exists trace_fence_alarm (fence_id INTEGER, fence_name VARCHAR(128), monitored_person VARCHAR(128), monitored_action VARCHAR(16), create_time INTEGER, cur_point TEXT, pre_point TEXT);"
    invoke-virtual { p1, v0 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/w;->a:Landroid/database/sqlite/SQLiteOpenHelper;
    if-nez v0, :L2
    goto :L3
  :L2
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L4
  :L3
    return-void
  :L4
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lcom/baidu/trace/x;
    invoke-direct { v1, p0, p1 }, Lcom/baidu/trace/x;-><init>(Lcom/baidu/trace/w;Landroid/database/sqlite/SQLiteDatabase;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method public final onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
  .registers 4
    invoke-super { p0, p1, p2, p3 }, Landroid/database/sqlite/SQLiteOpenHelper;->onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
  .registers 6
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L0
    return-void
  :L0
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lcom/baidu/trace/y;
    invoke-direct { v1, p0, p2, p3, p1 }, Lcom/baidu/trace/y;-><init>(Lcom/baidu/trace/w;IILandroid/database/sqlite/SQLiteDatabase;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method
