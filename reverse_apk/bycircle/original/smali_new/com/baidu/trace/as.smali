.class public Lcom/baidu/trace/as;
.super Ljava/lang/Thread;

.field private static a:Lcom/baidu/trace/w;

.field private static b:Landroid/database/sqlite/SQLiteDatabase;

.field private static c:Z = false

.field private static d:Ljava/io/File;

.field private static e:I

.field private f:I

.field private g:Ljava/lang/String;

.method static bridge synthetic \u002d$$Nest$sfgeta()Lcom/baidu/trace/w;
  .registers 1
    sget-object v0, Lcom/baidu/trace/as;->a:Lcom/baidu/trace/w;
    return-object v0
.end method

.method static bridge synthetic \u002d$$Nest$sfgetb()Landroid/database/sqlite/SQLiteDatabase;
  .registers 1
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    return-object v0
.end method

.method static bridge synthetic \u002d$$Nest$sfputb(Landroid/database/sqlite/SQLiteDatabase;)V
  .registers 1
    sput-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$sfputc(Z)V
  .registers 1
    sput-boolean p0, Lcom/baidu/trace/as;->c:Z
    return-void
.end method

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    iput p1, p0, Lcom/baidu/trace/as;->f:I
    iput-object p2, p0, Lcom/baidu/trace/as;->g:Ljava/lang/String;
    return-void
.end method

.method protected static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/FenceShape;Ljava/lang/String;)J
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L4
  .catchall { :L1 .. :L2 } :L3
  .registers 10
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-wide/16 v0, -1
    if-nez p0, :L0
    return-wide v0
  :L0
    invoke-static { }, Lcom/baidu/trace/as;->c()V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L1
    new-instance p0, Landroid/content/ContentValues;
    invoke-direct { p0 }, Landroid/content/ContentValues;-><init>()V
    const-string v2, "fence_name"
    invoke-virtual { p0, v2, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p1, "monitored_person"
    invoke-virtual { p0, p1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p1, "coord_type"
    invoke-virtual { p3 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p1, "denoise"
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    const-string p1, "fence_shape"
    invoke-virtual { p5 }, Lcom/baidu/trace/api/fence/FenceShape;->name()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p1, "create_time"
    invoke-static { }, Lcom/baidu/trace/b/g;->d()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p1, "modify_time"
    invoke-static { }, Lcom/baidu/trace/b/g;->d()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p1, "monitored_status"
    sget-object p2, Lcom/baidu/trace/api/fence/MonitoredStatus;->unknown:Lcom/baidu/trace/api/fence/MonitoredStatus;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatus;->name()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p1, "fence_extern_info"
    invoke-virtual { p0, p1, p6 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo p2, "trace_fence"
    const/4 p3, 0
    invoke-virtual { p1, p2, p3, p0 }, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    move-result-wide v0
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L2
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-wide v0
  :L3
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
  :L4
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-wide v0
.end method

.method protected static a(Landroid/content/Context;J)Lcom/baidu/trace/api/fence/CircleFence;
  .catch Lorg/json/JSONException; { :L4 .. :L5 } :L5
  .registers 28
    invoke-static/range { p0 .. p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
    const/4 v0, 7
    new-array v4, v0, [Ljava/lang/String;
    const-string v0, "fence_id"
    const/4 v10, 0
    aput-object v0, v4, v10
    const-string v0, "fence_name"
    const/4 v11, 1
    aput-object v0, v4, v11
    const-string v0, "monitored_person"
    const/4 v12, 2
    aput-object v0, v4, v12
    const-string v0, "coord_type"
    const/4 v13, 3
    aput-object v0, v4, v13
    const-string v0, "denoise"
    const/4 v14, 4
    aput-object v0, v4, v14
    const-string v0, "fence_shape"
    const/4 v15, 5
    aput-object v0, v4, v15
    const-string v0, "fence_extern_info"
    const/4 v2, 6
    aput-object v0, v4, v2
    new-array v6, v11, [Ljava/lang/String;
    invoke-static/range { p1 .. p2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
    aput-object v0, v6, v10
    move v0, v2
    sget-object v2, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v8, 0
    const/4 v9, 0
    const-string/jumbo v3, "trace_fence"
    const-string v5, "fence_id = ? "
    const/4 v7, 0
    invoke-virtual/range { v2 .. v9 }, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v2
    if-nez v2, :L1
    return-object v1
  :L1
    invoke-interface { v2 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v3
    if-eqz v3, :L5
    invoke-interface { v2, v10 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v16
    invoke-interface { v2, v11 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v18
    invoke-interface { v2, v12 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v19
    invoke-interface { v2, v13 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v24
    invoke-interface { v2, v14 }, Landroid/database/Cursor;->getInt(I)I
    move-result v23
    invoke-interface { v2, v15 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v2, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    sget-object v4, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v4 }, Lcom/baidu/trace/api/fence/FenceShape;->name()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L3
    if-eqz v2, :L2
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L2
    return-object v1
  :L3
    const/16 v20, 0
    const-wide/16 v21, 0
    invoke-static/range { v16 .. v24 }, Lcom/baidu/trace/api/fence/CircleFence;->buildLocalFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v1
  :L4
    new-instance v3, Lorg/json/JSONObject;
    invoke-direct { v3, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v3, v1 }, Lcom/baidu/trace/am;->a(Lorg/json/JSONObject;Lcom/baidu/trace/api/fence/CircleFence;)V
  :L5
    if-eqz v2, :L6
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L6
    return-object v1
.end method

.method protected static a(Ljava/lang/String;ILjava/util/Deque;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "I",
      "Ljava/util/Deque<",
      "Lcom/baidu/trace/az$a;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 8
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v0, 0
    if-nez p1, :L0
    return-object v0
  :L0
    invoke-static { }, Lcom/baidu/trace/a/a;->d()Z
    move-result p1
    if-nez p1, :L1
    return-object v0
  :L1
    new-instance p1, Ljava/lang/StringBuffer;
    const-string v1, "select * from trace_location"
    invoke-direct { p1, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    sget-boolean v1, Lcom/baidu/trace/bn;->g:Z
    const-string v2, "10"
    const/4 v3, 1
    const/4 v4, 0
    if-eqz v1, :L2
    const-string v1, " where entity_name like ?  limit 0,?;"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const/4 v1, 2
    new-array v1, v1, [Ljava/lang/String;
    aput-object p0, v1, v4
    aput-object v2, v1, v3
    goto :L4
  :L2
    sget-boolean p0, Lcom/baidu/trace/bn;->h:Z
    if-eqz p0, :L3
    const-string p0, " where entity_name like (select entity_name from trace_location limit 1) limit 0,?;"
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    new-array v1, v3, [Ljava/lang/String;
    aput-object v2, v1, v4
    goto :L4
  :L3
    move-object v1, v0
  :L4
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, v1 }, Lcom/baidu/trace/w;->b(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
    if-nez p0, :L5
    return-object v0
  :L5
    invoke-interface { p0 }, Landroid/database/Cursor;->getCount()I
    move-result p1
    sput p1, Lcom/baidu/trace/bf;->c:I
    if-nez p1, :L8
    sget-boolean p1, Lcom/baidu/trace/bn;->g:Z
    if-eqz p1, :L6
    sput-boolean v4, Lcom/baidu/trace/bn;->g:Z
    goto :L7
  :L6
    sget-boolean p1, Lcom/baidu/trace/bn;->h:Z
    if-eqz p1, :L7
    sput-boolean v4, Lcom/baidu/trace/bn;->h:Z
  :L7
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object v0
  :L8
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result p1
    if-eqz p1, :L9
    const-string p1, "loc_time"
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result p1
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v0
    const-string p1, "entity_name"
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result p1
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v2, "location_data"
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v2
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getBlob(I)[B
    move-result-object v2
    new-instance v3, Lcom/baidu/trace/az$a;
    invoke-direct { v3, p1, v2, v0, v1 }, Lcom/baidu/trace/az$a;-><init>(Ljava/lang/String;[BJ)V
    invoke-interface { p2, v3 }, Ljava/util/Deque;->offer(Ljava/lang/Object;)Z
    move-object v0, p1
    goto :L8
  :L9
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object v0
.end method

.method protected static a()V
  .catch Ljava/lang/Exception; { :L1 .. :L3 } :L3
  .registers 2
    const/4 v0, 0
    sput-boolean v0, Lcom/baidu/trace/as;->c:Z
    sget-object v0, Lcom/baidu/trace/as;->a:Lcom/baidu/trace/w;
    if-nez v0, :L0
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v1, :L0
    return-void
  :L0
    const/4 v1, 0
    if-eqz v0, :L2
  :L1
    invoke-virtual { v0 }, Lcom/baidu/trace/w;->close()V
    sput-object v1, Lcom/baidu/trace/as;->a:Lcom/baidu/trace/w;
  :L2
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-eqz v0, :L3
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->close()V
    sput-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
  :L3
    sput-object v1, Lcom/baidu/trace/as;->d:Ljava/io/File;
    return-void
.end method

.method protected static a(I)V
  .registers 2
    const/16 v0, 50
    if-ge p0, v0, :L0
    return-void
  :L0
    sput p0, Lcom/baidu/trace/as;->e:I
    return-void
.end method

.method protected static a(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L2
  .catchall { :L1 .. :L2 } :L3
  .registers 5
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    return-void
  :L0
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L1
    new-instance v0, Landroid/content/ContentValues;
    invoke-direct { v0 }, Landroid/content/ContentValues;-><init>()V
    const-string v1, "monitored_status"
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatus;->name()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v0, v1, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const/4 p2, 1
    new-array p2, p2, [Ljava/lang/String;
    invoke-static { p0, p1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p0
    const/4 p1, 0
    aput-object p0, p2, p1
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo p1, "trace_fence"
    const-string v1, "fence_id = ? "
    invoke-virtual { p0, p1, v0, v1, p2 }, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L2
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-void
  :L3
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
.end method

.method protected static a(Landroid/content/Context;)V
  .catchall { :L1 .. :L4 } :L5
  .registers 3
    if-eqz p0, :L6
    sget-object v0, Lcom/baidu/trace/as;->a:Lcom/baidu/trace/w;
    if-eqz v0, :L0
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-eqz v0, :L0
    goto :L6
  :L0
    const-class v0, Lcom/baidu/trace/as;
    monitor-enter v0
  :L1
    sget-object v1, Lcom/baidu/trace/as;->a:Lcom/baidu/trace/w;
    if-nez v1, :L2
    new-instance v1, Lcom/baidu/trace/w;
    invoke-direct { v1, p0 }, Lcom/baidu/trace/w;-><init>(Landroid/content/Context;)V
    sput-object v1, Lcom/baidu/trace/as;->a:Lcom/baidu/trace/w;
  :L2
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez p0, :L3
    sget-boolean p0, Lcom/baidu/trace/as;->c:Z
    if-nez p0, :L3
    const/4 p0, 1
    sput-boolean p0, Lcom/baidu/trace/as;->c:Z
    new-instance p0, Lcom/baidu/trace/at;
    invoke-direct { p0 }, Lcom/baidu/trace/at;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/at;->start()V
  :L3
    monitor-exit v0
  :L4
    return-void
  :L5
    move-exception p0
    monitor-exit v0
    throw p0
  :L6
    return-void
.end method

.method protected static a(Landroid/content/Context;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/baidu/trace/api/fence/HistoryAlarmRequest;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/FenceAlarmInfo;",
      ">;)V"
    }
  .end annotation
  .catch Lorg/json/JSONException; { :L8 .. :L9 } :L10
  .registers 26
    invoke-static/range { p0 .. p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    goto/16 :L12
  :L0
    const/4 v0, 6
    new-array v3, v0, [Ljava/lang/String;
    const-string v0, "fence_id"
    const/4 v9, 0
    aput-object v0, v3, v9
    const-string v0, "fence_name"
    const/4 v10, 1
    aput-object v0, v3, v10
    const-string v0, "monitored_person"
    const/4 v11, 2
    aput-object v0, v3, v11
    const-string v0, "monitored_action"
    const/4 v12, 3
    aput-object v0, v3, v12
    const-string v0, "cur_point"
    const/4 v13, 4
    aput-object v0, v3, v13
    const-string v0, "pre_point"
    const/4 v14, 5
    aput-object v0, v3, v14
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuffer;
    invoke-direct { v2 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-static { v1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L1
    const-string v4, "monitored_person like ? "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getFenceIds()Ljava/util/List;
    move-result-object v1
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getStartTime()J
    move-result-wide v4
    const-wide/16 v6, 0
    cmp-long v4, v4, v6
    if-lez v4, :L2
    const-string v4, " and create_time >= ? "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getStartTime()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v4
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getEndTime()J
    move-result-wide v4
    cmp-long v4, v4, v6
    if-lez v4, :L3
    const-string v4, " and create_time <= ? "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getEndTime()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v4
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    if-eqz v1, :L6
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v4
    if-nez v4, :L6
    new-instance v4, Ljava/lang/StringBuffer;
    invoke-direct { v4 }, Ljava/lang/StringBuffer;-><init>()V
    move v5, v9
  :L4
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v6
    if-ge v5, v6, :L5
    const-string v6, "?,"
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-interface { v1, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    invoke-static { v6 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v6
    invoke-interface { v0, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v5, v5, 1
    goto :L4
  :L5
    invoke-virtual { v4 }, Ljava/lang/StringBuffer;->length()I
    move-result v1
    sub-int/2addr v1, v10
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;
    const-string v1, " and fence_id in( "
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v4 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v4, ")"
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L6
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    new-array v5, v1, [Ljava/lang/String;
    invoke-interface { v0, v5 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v4
    const/4 v7, 0
    const/4 v8, 0
    const-string/jumbo v2, "trace_fence_alarm"
    const/4 v6, 0
    invoke-virtual/range { v1 .. v8 }, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v0
    if-nez v0, :L7
    goto :L12
  :L7
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v1
    if-eqz v1, :L11
    invoke-interface { v0, v9 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v16
    invoke-interface { v0, v10 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v18
    invoke-interface { v0, v11 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual/range { p1 .. p1 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L10
    invoke-interface { v0, v12 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/api/fence/MonitoredAction;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/fence/MonitoredAction;
    move-result-object v20
    invoke-interface { v0, v13 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v14 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Lcom/baidu/trace/api/fence/AlarmPoint;
    invoke-direct { v4 }, Lcom/baidu/trace/api/fence/AlarmPoint;-><init>()V
    new-instance v5, Lcom/baidu/trace/api/fence/AlarmPoint;
    invoke-direct { v5 }, Lcom/baidu/trace/api/fence/AlarmPoint;-><init>()V
  :L8
    new-instance v6, Lorg/json/JSONObject;
    invoke-direct { v6, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    sget-object v2, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const-class v7, Ljava/lang/String;
    invoke-static { v6, v2, v4, v7 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2, v3 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    sget-object v3, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const-class v6, Ljava/lang/String;
    invoke-static { v2, v3, v5, v6 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
  :L9
    new-instance v15, Lcom/baidu/trace/api/fence/FenceAlarmInfo;
    move-object/from16 v19, v1
    move-object/from16 v21, v4
    move-object/from16 v22, v5
    invoke-direct/range { v15 .. v22 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;-><init>(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/api/fence/MonitoredAction;Lcom/baidu/trace/api/fence/AlarmPoint;Lcom/baidu/trace/api/fence/AlarmPoint;)V
    move-object/from16 v1, p2
    invoke-interface { v1, v15 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L7
  :L10
    move-object/from16 v1, p2
    goto :L7
  :L11
    if-eqz v0, :L12
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
  :L12
    return-void
.end method

.method protected static a(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/FenceInfo;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L14
  .catchall { :L8 .. :L9 } :L12
  .registers 38
    move-object/from16 v0, p2
    invoke-static/range { p0 .. p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v1, :L0
    goto/16 :L15
  :L0
    const/16 v1, 9
    new-array v4, v1, [Ljava/lang/String;
    const-string v1, "fence_id"
    const/4 v10, 0
    aput-object v1, v4, v10
    const-string v1, "fence_name"
    const/4 v11, 1
    aput-object v1, v4, v11
    const-string v1, "monitored_person"
    const/4 v12, 2
    aput-object v1, v4, v12
    const-string v1, "coord_type"
    const/4 v13, 3
    aput-object v1, v4, v13
    const-string v1, "denoise"
    const/4 v14, 4
    aput-object v1, v4, v14
    const-string v1, "fence_shape"
    const/4 v15, 5
    aput-object v1, v4, v15
    const-string v1, "create_time"
    const/4 v2, 6
    aput-object v1, v4, v2
    const-string v1, "modify_time"
    const/4 v3, 7
    aput-object v1, v4, v3
    const-string v1, "fence_extern_info"
    const/16 v5, 8
    aput-object v1, v4, v5
    new-instance v1, Ljava/lang/StringBuffer;
    invoke-direct { v1 }, Ljava/lang/StringBuffer;-><init>()V
    if-eqz v0, :L5
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v6
    if-nez v6, :L5
    new-instance v6, Ljava/lang/StringBuffer;
    invoke-direct { v6 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-static/range { p1 .. p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L1
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v7
    add-int/2addr v7, v11
    goto :L2
  :L1
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v7
  :L2
    new-array v7, v7, [Ljava/lang/String;
    move v8, v10
  :L3
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v9
    if-ge v8, v9, :L4
    const-string v9, "?,"
    invoke-virtual { v6, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-interface { v0, v8 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    invoke-static { v9 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v9
    aput-object v9, v7, v8
    add-int/lit8 v8, v8, 1
    goto :L3
  :L4
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->length()I
    move-result v0
    sub-int/2addr v0, v11
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;
    const-string v0, "fence_id in( "
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v0
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v0
    const-string v6, ")"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-static/range { p1 .. p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L7
    const-string v0, " and monitored_person like ? "
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    array-length v0, v7
    sub-int/2addr v0, v11
    aput-object p1, v7, v0
    goto :L7
  :L5
    invoke-static/range { p1 .. p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L6
    new-array v7, v11, [Ljava/lang/String;
    aput-object p1, v7, v10
    const-string v0, "monitored_person like ? "
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L7
  :L6
    const/4 v7, 0
  :L7
    move v0, v2
    move-object v6, v7
    sget-object v2, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v8, 0
    const/4 v9, 0
    move v7, v3
    const-string/jumbo v3, "trace_fence"
    move/from16 v16, v7
    const/4 v7, 0
    move-object v5, v1
    move/from16 v1, v16
    invoke-virtual/range { v2 .. v9 }, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v2
    if-nez v2, :L8
    goto/16 :L15
  :L8
    invoke-interface { v2 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v3
    if-eqz v3, :L11
    invoke-interface { v2, v10 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v17
    invoke-interface { v2, v11 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v19
    invoke-interface { v2, v12 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v20
    invoke-interface { v2, v13 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v25
    invoke-interface { v2, v14 }, Landroid/database/Cursor;->getInt(I)I
    move-result v24
    invoke-interface { v2, v15 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v2, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v32
    invoke-interface { v2, v1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v33
    const/16 v4, 8
    invoke-interface { v2, v4 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v5
    new-instance v6, Lorg/json/JSONObject;
    invoke-direct { v6, v5 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    sget-object v5, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v5 }, Lcom/baidu/trace/api/fence/FenceShape;->name()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L10
    const/16 v21, 0
    const-wide/16 v22, 0
    invoke-static/range { v17 .. v25 }, Lcom/baidu/trace/api/fence/CircleFence;->buildLocalFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v3
    invoke-static { v6, v3 }, Lcom/baidu/trace/am;->a(Lorg/json/JSONObject;Lcom/baidu/trace/api/fence/CircleFence;)V
    new-instance v26, Lcom/baidu/trace/api/fence/FenceInfo;
    sget-object v27, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    const/16 v30, 0
    const/16 v31, 0
    const/16 v29, 0
    move-object/from16 v28, v3
    invoke-direct/range { v26 .. v33 }, Lcom/baidu/trace/api/fence/FenceInfo;-><init>(Lcom/baidu/trace/api/fence/FenceShape;Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/api/fence/PolygonFence;Lcom/baidu/trace/api/fence/PolylineFence;Lcom/baidu/trace/api/fence/DistrictFence;Ljava/lang/String;Ljava/lang/String;)V
    move-object/from16 v3, v26
    move-object/from16 v5, p3
    invoke-interface { v5, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L9
    goto :L8
  :L10
    move-object/from16 v5, p3
    goto :L8
  :L11
    if-eqz v2, :L15
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
    return-void
  :L12
    move-exception v0
    if-eqz v2, :L13
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L13
    throw v0
  :L14
    if-eqz v2, :L15
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L15
    return-void
.end method

.method protected static a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L9
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L8
  .catchall { :L3 .. :L4 } :L6
  .registers 28
    invoke-static/range { p0 .. p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    goto/16 :L9
  :L0
    const/16 v1, 8
    new-array v2, v1, [Ljava/lang/String;
    const-string v1, "fence_id"
    const/4 v8, 0
    aput-object v1, v2, v8
    const-string v1, "fence_name"
    const/4 v9, 1
    aput-object v1, v2, v9
    const-string v1, "monitored_person"
    const/4 v10, 2
    aput-object v1, v2, v10
    const-string v1, "coord_type"
    const/4 v11, 3
    aput-object v1, v2, v11
    const-string v1, "denoise"
    const/4 v12, 4
    aput-object v1, v2, v12
    const-string v1, "fence_shape"
    const/4 v13, 5
    aput-object v1, v2, v13
    const-string v1, "monitored_status"
    const/4 v14, 6
    aput-object v1, v2, v14
    const-string v1, "fence_extern_info"
    const/4 v15, 7
    aput-object v1, v2, v15
  :L1
    const-string/jumbo v1, "trace_fence"
    const/4 v6, 0
    const/4 v7, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-virtual/range { v0 .. v7 }, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
  :L2
    if-nez v1, :L3
    goto :L9
  :L3
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { v1, v8 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v16
    invoke-interface { v1, v9 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v18
    invoke-interface { v1, v10 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v19
    invoke-interface { v1, v11 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v24
    invoke-interface { v1, v12 }, Landroid/database/Cursor;->getInt(I)I
    move-result v23
    invoke-interface { v1, v13 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-interface { v1, v14 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/api/fence/MonitoredStatus;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/fence/MonitoredStatus;
    move-result-object v2
    invoke-interface { v1, v15 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    sget-object v4, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v4 }, Lcom/baidu/trace/api/fence/FenceShape;->name()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, v3 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const/16 v20, 0
    const-wide/16 v21, 0
    invoke-static/range { v16 .. v24 }, Lcom/baidu/trace/api/fence/CircleFence;->buildLocalFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v3
    move-wide/from16 v4, v16
    invoke-static { v0, v3 }, Lcom/baidu/trace/am;->a(Lorg/json/JSONObject;Lcom/baidu/trace/api/fence/CircleFence;)V
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v0, v4, v5, v3 }, Lcom/baidu/trace/ao;->a(JLcom/baidu/trace/api/fence/Fence;)V
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v0, v4, v5, v2 }, Lcom/baidu/trace/ao;->a(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
  :L4
    goto :L3
  :L5
    if-eqz v1, :L9
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
    return-void
  :L6
    move-exception v0
    if-eqz v1, :L7
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L7
    throw v0
  :L8
    if-eqz v1, :L9
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L9
    return-void
.end method

.method protected static a(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/MonitoredStatusInfo;",
      ">;)V"
    }
  .end annotation
  .registers 14
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez p0, :L0
    goto/16 :L7
  :L0
    const/4 p0, 2
    new-array v2, p0, [Ljava/lang/String;
    const-string p0, "fence_id"
    const/4 v8, 0
    aput-object p0, v2, v8
    const-string p0, "monitored_status"
    const/4 v9, 1
    aput-object p0, v2, v9
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "monitored_person like ? "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-interface { p0, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    if-eqz p1, :L3
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p2
    if-nez p2, :L3
    new-instance p2, Ljava/lang/StringBuffer;
    invoke-direct { p2 }, Ljava/lang/StringBuffer;-><init>()V
    move v1, v8
  :L1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v1, v3, :L2
    const-string v3, "?,"
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
    invoke-interface { p0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    invoke-virtual { p2 }, Ljava/lang/StringBuffer;->length()I
    move-result p1
    sub-int/2addr p1, v9
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;
    const-string p1, " and fence_id in( "
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object p1
    invoke-virtual { p2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object p1
    const-string p2, ")"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L3
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result p1
    new-array v4, p1, [Ljava/lang/String;
    invoke-interface { p0, v4 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-object p0, v0
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 0
    const/4 v7, 0
    const-string/jumbo v1, "trace_fence"
    const/4 v5, 0
    invoke-virtual/range { v0 .. v7 }, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
    if-nez p0, :L4
    goto :L7
  :L4
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result p1
    if-eqz p1, :L6
    new-instance p1, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;
    invoke-direct { p1 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;-><init>()V
    invoke-interface { p0, v8 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->setFenceId(J)V
    invoke-interface { p0, v9 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L5
    invoke-interface { p0, v9 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatus;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/fence/MonitoredStatus;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->setMonitoredStatus(Lcom/baidu/trace/api/fence/MonitoredStatus;)V
  :L5
    invoke-interface { p3, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L4
  :L6
    if-eqz p0, :L7
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  :L7
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/api/fence/MonitoredAction;Ljava/lang/String;Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L2
  .catchall { :L1 .. :L2 } :L3
  .registers 8
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    return-void
  :L0
    invoke-static { }, Lcom/baidu/trace/as;->c()V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L1
    new-instance v0, Landroid/content/ContentValues;
    invoke-direct { v0 }, Landroid/content/ContentValues;-><init>()V
    const-string v1, "fence_id"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V
    const-string v1, "fence_name"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "monitored_person"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, v1, p0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p0, "monitored_action"
    invoke-virtual { p1 }, Lcom/baidu/trace/api/fence/MonitoredAction;->name()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p0, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p0, "create_time"
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-virtual { v0, p0, p1 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V
    const-string p0, "cur_point"
    invoke-virtual { v0, p0, p2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p0, "pre_point"
    invoke-virtual { v0, p0, p3 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo p1, "trace_fence_alarm"
    const/4 p2, 0
    invoke-virtual { p0, p1, p2, v0 }, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L2
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-void
  :L3
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
.end method

.method private static a(Ljava/lang/String;)V
  .registers 5
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    goto :L1
  :L0
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "select distinct entity_name from trace_location"
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lcom/baidu/trace/w;->b(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v0
    if-nez v0, :L2
  :L1
    return-void
  :L2
    invoke-interface { v0 }, Landroid/database/Cursor;->getCount()I
    move-result v1
    const/4 v2, 1
    const/4 v3, 0
    if-lez v1, :L3
    move v1, v2
    goto :L4
  :L3
    move v1, v3
  :L4
    sput-boolean v1, Lcom/baidu/trace/bn;->h:Z
  :L5
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { v0, v3 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L5
    sput-boolean v2, Lcom/baidu/trace/bn;->g:Z
  :L6
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
    return-void
.end method

.method protected static a(Ljava/lang/String;I)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L2
  .catchall { :L1 .. :L2 } :L3
  .registers 4
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    return-void
  :L0
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    const/4 v0, 2
  :L1
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    aput-object p0, v0, v1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    const/4 p1, 1
    aput-object p0, v0, p1
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string p1, "delete from trace_location where rowid in(select rowid from trace_location where entity_name like ? limit 0,?);"
    invoke-static { p0, p1, v0 }, Lcom/baidu/trace/w;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L2
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-void
  :L3
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
.end method

.method private static a(Ljava/util/Queue;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Queue<",
      "Lcom/baidu/trace/az$a;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L4 } :L4
  .catchall { :L1 .. :L4 } :L5
  .registers 5
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    return-void
  :L0
    invoke-static { }, Lcom/baidu/trace/as;->c()V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L1
    invoke-interface { p0 }, Ljava/util/Queue;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/az$a;
    new-instance v1, Ljava/lang/StringBuffer;
    const-string v2, "insert into "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    const-string/jumbo v2, "trace_location("
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    const-string v3, "loc_time, "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    const-string v3, "entity_name, "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    const-string v3, "location_data) values(?,?,?);"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-wide v2, v0, Lcom/baidu/trace/az$a;->c:J
    invoke-static { v2, v3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v2
    iget-object v3, v0, Lcom/baidu/trace/az$a;->a:Ljava/lang/String;
    iget-object v0, v0, Lcom/baidu/trace/az$a;->b:[B
    filled-new-array { v2, v3, v0 }, [Ljava/lang/Object;
    move-result-object v0
    sget-object v2, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1, v0 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    invoke-interface { p0 }, Ljava/util/Iterator;->remove()V
    goto :L2
  :L3
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L4
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-void
  :L5
    move-exception p0
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
.end method

.method protected static a(Z)V
  .registers 3
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
    sget-boolean v1, Lcom/baidu/trace/bn;->g:Z
    if-nez v1, :L0
    sget-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    if-eqz v1, :L0
    sget-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    invoke-interface { v1 }, Ljava/util/Deque;->isEmpty()Z
    move-result v1
    if-nez v1, :L0
    sget-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    invoke-interface { v0, v1 }, Ljava/util/Queue;->addAll(Ljava/util/Collection;)Z
    sget-object v1, Lcom/baidu/trace/bf;->a:Ljava/util/Deque;
    invoke-interface { v1, v0 }, Ljava/util/Deque;->removeAll(Ljava/util/Collection;)Z
  :L0
    sget-object v1, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    if-eqz v1, :L1
    sget-object v1, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    invoke-interface { v0, v1 }, Ljava/util/Queue;->addAll(Ljava/util/Collection;)Z
    sget-object v1, Lcom/baidu/trace/bn;->c:Ljava/util/Deque;
    invoke-interface { v1, v0 }, Ljava/util/Deque;->removeAll(Ljava/util/Collection;)Z
  :L1
    invoke-interface { v0 }, Ljava/util/Queue;->isEmpty()Z
    move-result v1
    if-nez v1, :L2
    invoke-static { v0 }, Lcom/baidu/trace/as;->a(Ljava/util/Queue;)V
  :L2
    invoke-interface { v0 }, Ljava/util/Queue;->clear()V
    if-eqz p0, :L3
    invoke-static { }, Lcom/baidu/trace/as;->a()V
  :L3
    return-void
.end method

.method protected static a(Landroid/content/Context;JLjava/lang/String;)Z
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L5
  .catchall { :L1 .. :L2 } :L4
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L6
  .catchall { :L2 .. :L3 } :L4
  .registers 6
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    const/4 p0, 2
    const/4 v1, 1
  :L1
    new-array p0, p0, [Ljava/lang/String;
    invoke-static { p1, p2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p1
    aput-object p1, p0, v0
    aput-object p3, p0, v1
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo p2, "trace_fence"
    const-string p3, "fence_id = ?  and monitored_person like ? "
    invoke-virtual { p1, p2, p3, p0 }, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    move-result p0
  :L2
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L3
    goto :L6
  :L4
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
  :L5
    move p0, v0
  :L6
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    if-lez p0, :L7
    return v1
  :L7
    return v0
.end method

.method protected static a(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/FenceShape;Ljava/lang/String;)Z
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L5
  .catchall { :L1 .. :L2 } :L4
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L6
  .catchall { :L2 .. :L3 } :L4
  .registers 12
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    const/4 p0, 1
  :L1
    new-instance v1, Landroid/content/ContentValues;
    invoke-direct { v1 }, Landroid/content/ContentValues;-><init>()V
    const-string v2, "fence_name"
    invoke-virtual { v1, v2, p3 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p3, "monitored_person"
    invoke-virtual { v1, p3, p4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p3, "coord_type"
    invoke-virtual { p5 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v1, p3, p4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p3, "denoise"
    invoke-static { p6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p4
    invoke-virtual { v1, p3, p4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    const-string p3, "fence_shape"
    invoke-virtual { p7 }, Lcom/baidu/trace/api/fence/FenceShape;->name()Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v1, p3, p4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p3, "fence_extern_info"
    invoke-virtual { v1, p3, p8 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string p3, "modify_time"
    invoke-static { }, Lcom/baidu/trace/b/g;->d()Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v1, p3, p4 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    new-array p3, p0, [Ljava/lang/String;
    invoke-static { p1, p2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p1
    aput-object p1, p3, v0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo p2, "trace_fence"
    const-string p4, "fence_id = ? "
    invoke-virtual { p1, p2, v1, p4, p3 }, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    move-result p1
  :L2
    sget-object p2, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p2 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L3
    goto :L6
  :L4
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
  :L5
    move p1, v0
  :L6
    sget-object p2, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p2 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    if-lez p1, :L7
    return p0
  :L7
    return v0
.end method

.method protected static a(Landroid/content/Context;Lcom/baidu/trace/api/track/QueryCacheTrackRequest;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/baidu/trace/api/track/QueryCacheTrackRequest;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/CacheTrackInfo;",
      ">;)Z"
    }
  .end annotation
  .registers 15
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->isQueryCacheDistance()Z
    move-result v1
    if-eqz v1, :L12
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez p0, :L1
    return v0
  :L1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getStartTime()J
    move-result-wide v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getEndTime()J
    move-result-wide v3
    const-wide/16 v5, 0
    cmp-long p0, v1, v5
    if-lez p0, :L11
    cmp-long p0, v3, v5
    if-gtz p0, :L2
    goto/16 :L11
  :L2
    cmp-long p0, v3, v1
    if-gtz p0, :L3
    goto/16 :L11
  :L3
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getEntityName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getStartTime()J
    move-result-wide v1
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getEndTime()J
    move-result-wide v3
    new-instance v5, Ljava/lang/StringBuffer;
    const-string v6, "select entity_name, loc_time, location_data from trace_location"
    invoke-direct { v5, v6 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v6
    const/4 v7, 1
    const/4 v8, 0
    if-eqz v6, :L4
    const-string v6, " where entity_name like ? "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    new-array v6, v7, [Ljava/lang/String;
    aput-object p0, v6, v0
    goto :L5
  :L4
    const-string p0, " group by loc_time"
    invoke-virtual { v5, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-object v6, v8
  :L5
    const-string p0, " order by loc_time asc "
    invoke-virtual { v5, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v5 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p0, v5, v6 }, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
    if-nez p0, :L6
    goto :L9
  :L6
    new-instance v8, Ljava/util/ArrayList;
    invoke-direct { v8 }, Ljava/util/ArrayList;-><init>()V
  :L7
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v5
    if-eqz v5, :L8
    const-string v5, "loc_time"
    invoke-interface { p0, v5 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v5
    invoke-interface { p0, v5 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v5
    cmp-long v9, v5, v1
    if-ltz v9, :L7
    cmp-long v9, v5, v3
    if-gtz v9, :L7
    const-string v9, "entity_name"
    invoke-interface { p0, v9 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v9
    invoke-interface { p0, v9 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v9
    const-string v10, "location_data"
    invoke-interface { p0, v10 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v10
    invoke-interface { p0, v10 }, Landroid/database/Cursor;->getBlob(I)[B
    move-result-object v10
    new-instance v11, Lcom/baidu/trace/az$a;
    invoke-direct { v11, v9, v10, v5, v6 }, Lcom/baidu/trace/az$a;-><init>(Ljava/lang/String;[BJ)V
    invoke-virtual { v8, v11 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L7
  :L8
    if-eqz p0, :L9
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  :L9
    if-nez v8, :L10
    return v0
  :L10
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getRadiusThreshold()S
    move-result p0
    invoke-static { v8, p0, p2 }, Lcom/baidu/trace/b/e;->a(Ljava/util/ArrayList;SLjava/util/List;)V
    return v7
  :L11
    return v0
  :L12
    invoke-virtual { p1 }, Lcom/baidu/trace/api/track/QueryCacheTrackRequest;->getEntityName()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1, p2 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)Z
    move-result p0
    return p0
.end method

.method protected static a(Landroid/content/Context;Ljava/lang/String;)Z
  .catch Ljava/lang/Exception; { :L1 .. :L4 } :L6
  .catchall { :L1 .. :L4 } :L5
  .registers 6
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L1
    invoke-static { p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result p0
    const/4 v1, 1
    if-eqz p0, :L2
    new-array p0, v1, [Ljava/lang/String;
    aput-object p1, p0, v0
    const-string p1, "monitored_person like ? "
    goto :L3
  :L2
    const/4 p0, 0
    move-object p1, p0
  :L3
    sget-object v2, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo v3, "trace_fence"
    invoke-virtual { v2, v3, p1, p0 }, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L4
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return v1
  :L5
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
  :L6
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return v0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/CacheTrackInfo;",
      ">;)Z"
    }
  .end annotation
  .registers 8
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    new-instance p0, Ljava/lang/StringBuffer;
    const-string v1, "select entity_name, count(*), min(loc_time), max(loc_time) from trace_location"
    invoke-direct { p0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-static { p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L1
    const-string v1, " where entity_name like ? "
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    new-array v1, v2, [Ljava/lang/String;
    aput-object p1, v1, v0
    goto :L2
  :L1
    const-string v1, " group by entity_name"
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const/4 v1, 0
  :L2
    sget-object v3, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v3, p0, v1 }, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
    if-nez p0, :L3
    return v0
  :L3
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v1
    if-eqz v1, :L6
    new-instance v1, Lcom/baidu/trace/api/track/CacheTrackInfo;
    invoke-direct { v1 }, Lcom/baidu/trace/api/track/CacheTrackInfo;-><init>()V
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L4
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setEntityName(Ljava/lang/String;)V
    goto :L5
  :L4
    invoke-static { p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L3
    invoke-virtual { v1, p1 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setEntityName(Ljava/lang/String;)V
  :L5
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getInt(I)I
    move-result v3
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setTotal(I)V
    const/4 v3, 2
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v3
    invoke-virtual { v1, v3, v4 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setStartTime(J)V
    const/4 v3, 3
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v3
    invoke-virtual { v1, v3, v4 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setEndTime(J)V
    invoke-interface { p2, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L3
  :L6
    if-eqz p0, :L7
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  :L7
    return v2
.end method

.method protected static a(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/CacheTrackInfo;",
      ">;)Z"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L3 } :L17
  .catchall { :L1 .. :L3 } :L16
  .catch Ljava/lang/Exception; { :L4 .. :L15 } :L17
  .catchall { :L4 .. :L15 } :L16
  .registers 16
    invoke-static { p0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;)V
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v0, 0
    if-nez p0, :L0
    return v0
  :L0
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    const-string p0, "entity_name like ? "
    const-string/jumbo v1, "trace_location"
    const/4 v2, 1
    if-eqz p2, :L8
  :L1
    invoke-interface { p2 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-nez v3, :L8
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L14
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/baidu/trace/api/track/CacheTrackInfo;
    new-instance v3, Ljava/lang/StringBuffer;
    invoke-direct { v3 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->getEntityName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->getStartTime()J
    move-result-wide v5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->getEndTime()J
    move-result-wide v7
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2 }, Ljava/util/ArrayList;-><init>()V
    invoke-static { v4 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :L2
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-interface { p2, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    const-wide/16 v9, 0
    cmp-long v4, v5, v9
    const-string v11, " and loc_time"
    if-lez v4, :L5
  :L4
    invoke-virtual { v3, v11 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    const-string v12, " >= ? "
    invoke-virtual { v4, v12 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-static { v5, v6 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v4
    invoke-interface { p2, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v4, 2
    goto :L6
  :L5
    move v4, v2
  :L6
    cmp-long v5, v7, v9
    if-lez v5, :L7
    add-int/lit8 v4, v4, 1
    invoke-virtual { v3, v11 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v5
    const-string v6, " <= ? "
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-static { v7, v8 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v5
    invoke-interface { p2, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L7
    invoke-virtual { v3 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v3
    new-array v4, v4, [Ljava/lang/String;
    invoke-interface { p2, v4 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    sget-object v5, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v5, v1, v3, v4 }, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    invoke-interface { p2 }, Ljava/util/List;->clear()V
    goto :L2
  :L8
    if-eqz p1, :L13
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p2
    if-nez p2, :L13
    new-instance p2, Ljava/lang/StringBuffer;
    invoke-direct { p2 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v3
    move v4, v0
  :L9
    if-ge v4, v3, :L12
    add-int/lit8 v5, v3, -1
    if-ge v4, v5, :L10
    const-string v5, "entity_name like ? or "
    invoke-virtual { p2, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L11
  :L10
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L11
    add-int/lit8 v4, v4, 1
    goto :L9
  :L12
    invoke-virtual { p2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p2
    new-array p2, p2, [Ljava/lang/String;
    invoke-interface { p1, p2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1, v1, p0, p2 }, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    goto :L14
  :L13
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 p1, 0
    invoke-virtual { p0, v1, p1, p1 }, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
  :L14
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L15
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return v2
  :L16
    move-exception p0
    sget-object p1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw p0
  :L17
    sget-object p0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { p0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return v0
.end method

.method private static b()V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L2
  .catchall { :L1 .. :L2 } :L3
  .registers 3
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L0
    return-void
  :L0
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    const/4 v0, 1
  :L1
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "1000"
    const/4 v2, 0
    aput-object v1, v0, v2
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string v2, "delete from trace_location where rowid in(select rowid from trace_location limit 0,?);"
    invoke-static { v1, v2, v0 }, Lcom/baidu/trace/w;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;[Ljava/lang/String;)V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L2
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    return-void
  :L3
    move-exception v0
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw v0
.end method

.method private static c()V
  .registers 4
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-eqz v0, :L3
    sget v0, Lcom/baidu/trace/as;->e:I
    const/16 v1, 50
    if-ge v0, v1, :L0
    goto :L3
  :L0
    sget-object v0, Lcom/baidu/trace/as;->d:Ljava/io/File;
    if-nez v0, :L1
    new-instance v0, Ljava/io/File;
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v1 }, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/baidu/trace/as;->d:Ljava/io/File;
  :L1
    invoke-static { }, Lcom/baidu/trace/as;->d()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-gtz v2, :L2
    goto :L3
  :L2
    const-wide/32 v2, 1048576
    div-long/2addr v0, v2
    sget v2, Lcom/baidu/trace/as;->e:I
    int-to-long v2, v2
    cmp-long v0, v0, v2
    if-lez v0, :L3
    invoke-static { }, Lcom/baidu/trace/as;->b()V
  :L3
    return-void
.end method

.method private static d()J
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 4
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-wide/16 v1, 0
    if-nez v0, :L0
    return-wide v1
  :L0
    sget-object v0, Lcom/baidu/trace/as;->d:Ljava/io/File;
    if-nez v0, :L1
    new-instance v0, Ljava/io/File;
    sget-object v3, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v3 }, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v0, v3 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/baidu/trace/as;->d:Ljava/io/File;
  :L1
    sget-object v0, Lcom/baidu/trace/as;->d:Ljava/io/File;
    invoke-virtual { v0 }, Ljava/io/File;->length()J
    move-result-wide v0
  :L2
    return-wide v0
  :L3
    return-wide v1
.end method

.method public run()V
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L6
  .catchall { :L3 .. :L4 } :L5
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L12
  .catchall { :L9 .. :L10 } :L11
  .registers 9
    iget v0, p0, Lcom/baidu/trace/as;->f:I
    const/4 v1, 1
    if-eqz v0, :L1
    if-eq v0, v1, :L0
    goto/16 :L13
  :L0
    const/4 v0, 0
    invoke-static { v0, v0, v0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)V
    return-void
  :L1
    iget-object v0, p0, Lcom/baidu/trace/as;->g:Ljava/lang/String;
    sget-object v2, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v3, 0
    if-nez v2, :L2
    goto :L7
  :L2
    invoke-virtual { v2 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L3
    new-instance v2, Landroid/content/ContentValues;
    invoke-direct { v2 }, Landroid/content/ContentValues;-><init>()V
    const-string v4, "entity_name"
    invoke-virtual { v2, v4, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    new-array v4, v1, [Ljava/lang/String;
    const-string v5, ""
    aput-object v5, v4, v3
    sget-object v5, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo v6, "trace_location"
    const-string v7, "entity_name like ? "
    invoke-virtual { v5, v6, v2, v7, v4 }, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    new-instance v2, Landroid/content/ContentValues;
    invoke-direct { v2 }, Landroid/content/ContentValues;-><init>()V
    const-string v5, "monitored_person"
    invoke-virtual { v2, v5, v0 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo v5, "trace_fence"
    const-string v6, "monitored_person like ? "
    invoke-virtual { v0, v5, v2, v6, v4 }, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L4
    goto :L6
  :L5
    move-exception v0
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw v0
  :L6
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
  :L7
    iget-object v0, p0, Lcom/baidu/trace/as;->g:Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidu/trace/as;->a(Ljava/lang/String;)V
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    if-nez v0, :L8
    goto :L13
  :L8
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
  :L9
    new-array v0, v1, [Ljava/lang/String;
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide v1
    const-wide/32 v4, 604800
    sub-long/2addr v1, v4
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    aput-object v1, v0, v3
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    const-string/jumbo v2, "trace_fence_alarm"
    const-string v3, "create_time < ? "
    invoke-virtual { v1, v2, v3, v0 }, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
  :L10
    goto :L12
  :L11
    move-exception v0
    sget-object v1, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v1 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    throw v0
  :L12
    sget-object v0, Lcom/baidu/trace/as;->b:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v0 }, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
  :L13
    return-void
.end method
