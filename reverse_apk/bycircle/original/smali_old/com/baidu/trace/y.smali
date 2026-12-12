.class final Lcom/baidu/trace/y;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:I

.field private synthetic b:I

.field private synthetic c:Landroid/database/sqlite/SQLiteDatabase;

.method constructor <init>(Lcom/baidu/trace/w;IILandroid/database/sqlite/SQLiteDatabase;)V
  .registers 5
    iput p2, p0, Lcom/baidu/trace/y;->a:I
    iput p3, p0, Lcom/baidu/trace/y;->b:I
    iput-object p4, p0, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L36
  .catchall { :L0 .. :L1 } :L33
  .catch Ljava/lang/Exception; { :L2 .. :L8 } :L32
  .catchall { :L2 .. :L8 } :L31
  .catch Ljava/lang/Exception; { :L9 .. :L11 } :L26
  .catchall { :L9 .. :L11 } :L25
  .catch Ljava/lang/Exception; { :L13 .. :L20 } :L26
  .catchall { :L13 .. :L20 } :L25
  .catch Ljava/lang/Exception; { :L21 .. :L22 } :L22
  .catchall { :L21 .. :L22 } :L25
  .catch Ljava/lang/Exception; { :L22 .. :L24 } :L26
  .catchall { :L22 .. :L24 } :L25
  .catch Ljava/lang/Exception; { :L28 .. :L29 } :L32
  .catchall { :L28 .. :L29 } :L31
  .registers 28
    move-object/from16 v1, p0
    const-string v0, "drop table "
    const-string v2, "select * from "
    const-string v3, "ALTER TABLE "
    const-string v4, "trace_fence_TEMP;"
    const-string v5, "trace_location_TEMP;"
    new-instance v6, Ljava/lang/StringBuffer;
    const-string v7, "CREATE TABLE if not exists trace_location (loc_time INTEGER, entity_name VARCHAR(128), location_data BLOB);"
    invoke-direct { v6, v7 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    new-instance v7, Ljava/lang/StringBuffer;
    const-string v8, "CREATE TABLE if not exists trace_fence (fence_id INTEGER PRIMARY KEY AUTOINCREMENT, fence_name VARCHAR(128), monitored_person VARCHAR(128), coord_type VARCHAR(16), denoise INTEGER, fence_shape VARCHAR(16), create_time VARCHAR(32), modify_time VARCHAR(32), monitored_status VARCHAR(16), fence_extern_info TEXT);"
    invoke-direct { v7, v8 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    new-instance v8, Ljava/lang/StringBuffer;
    const-string v9, "CREATE TABLE if not exists trace_fence_alarm (fence_id INTEGER, fence_name VARCHAR(128), monitored_person VARCHAR(128), monitored_action VARCHAR(16), create_time INTEGER, cur_point TEXT, pre_point TEXT);"
    invoke-direct { v8, v9 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    const/4 v9, 0
  :L0
    iget v10, v1, Lcom/baidu/trace/y;->a:I
  :L1
    move-object v11, v9
  :L2
    iget v12, v1, Lcom/baidu/trace/y;->b:I
    if-ge v10, v12, :L30
    iget v12, v1, Lcom/baidu/trace/y;->a:I
    const/4 v13, 2
    if-eq v12, v13, :L3
    move-object/from16 v18, v2
    move-object/from16 v19, v3
    move-object/from16 v20, v5
    move-object/from16 v17, v6
    move-object/from16 v21, v7
    move-object/from16 v22, v8
    move-object v3, v9
    goto/16 :L29
  :L3
    iget-object v12, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v8 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v14
    invoke-virtual { v12, v14 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    new-instance v12, Ljava/lang/StringBuffer;
    invoke-direct { v12, v3 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    const-string v14, "trace_location RENAME TO "
    invoke-virtual { v12, v14 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v14
    invoke-virtual { v14, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v14, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v12 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v14, v12 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    iget-object v12, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v14
    invoke-virtual { v12, v14 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    new-instance v12, Ljava/lang/StringBuffer;
    invoke-direct { v12, v2 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-virtual { v12, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v14, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v12 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v14, v12, v9 }, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v11
    if-eqz v11, :L6
  :L4
    invoke-interface { v11 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v12
    if-eqz v12, :L5
    const-string v12, "location_data"
    invoke-interface { v11, v12 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v12
    invoke-interface { v11, v12 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v12
    invoke-static { v12 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v14
    if-nez v14, :L4
    invoke-virtual { v12 }, Ljava/lang/String;->length()I
    move-result v14
    const/16 v15, 8
    if-lt v14, v15, :L4
    invoke-static { v12 }, Lcom/baidu/trace/b/f;->a(Ljava/lang/String;)[B
    move-result-object v14
    invoke-virtual { v12 }, Ljava/lang/String;->length()I
    move-result v16
    add-int/lit8 v15, v16, -8
    invoke-virtual { v12 }, Ljava/lang/String;->length()I
    move-result v13
    invoke-virtual { v12, v15, v13 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v12
    const/16 v13, 16
    invoke-static { v12, v13 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J
    move-result-wide v12
    new-instance v15, Ljava/lang/StringBuffer;
    const-string v9, "insert into "
    invoke-direct { v15, v9 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    const-string v9, "trace_location("
    invoke-virtual { v15, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v9
    move-object/from16 v17, v6
    const-string v6, "loc_time, "
    invoke-virtual { v9, v6 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v6
    const-string v9, "entity_name, "
    invoke-virtual { v6, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v6
    const-string v9, "location_data) values(?,?,?);"
    invoke-virtual { v6, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-static { v12, v13 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v6
    sget-object v9, Lcom/baidu/trace/Trace;->e:Ljava/lang/String;
    filled-new-array { v6, v9, v14 }, [Ljava/lang/Object;
    move-result-object v6
    iget-object v9, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v15 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v9, v12, v6 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    move-object/from16 v6, v17
    const/4 v9, 0
    const/4 v13, 2
    goto :L4
  :L5
    move-object/from16 v17, v6
    invoke-interface { v11 }, Landroid/database/Cursor;->close()V
    const/4 v11, 0
    goto :L7
  :L6
    move-object/from16 v17, v6
  :L7
    new-instance v6, Ljava/lang/StringBuffer;
    invoke-direct { v6, v0 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v9, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v9, v6 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    new-instance v6, Ljava/lang/StringBuffer;
    invoke-direct { v6, v3 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    const-string v9, "trace_fence RENAME TO "
    invoke-virtual { v6, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v9
    invoke-virtual { v9, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v9, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v9, v6 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    iget-object v6, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v7 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v6, v9 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    new-instance v6, Ljava/lang/StringBuffer;
    invoke-direct { v6, v2 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v9, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v6
    const/4 v12, 0
    invoke-virtual { v9, v6, v12 }, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v6
  :L8
    if-eqz v6, :L27
  :L9
    invoke-interface { v6 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v9
    if-eqz v9, :L23
    const/4 v9, 0
    invoke-interface { v6, v9 }, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v11
    const/4 v13, 1
    invoke-interface { v6, v13 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v14
    const-string v15, "["
    invoke-virtual { v14, v15 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v15
    const-string v13, "]"
    invoke-virtual { v14, v13 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v13
    if-lez v15, :L9
    if-gtz v13, :L10
    goto :L9
  :L10
    add-int/lit8 v15, v15, 1
    invoke-virtual { v14, v15, v13 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v13
    const-string v14, ";"
    invoke-virtual { v13, v14 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v13
    new-instance v14, Landroid/content/ContentValues;
    invoke-direct { v14 }, Landroid/content/ContentValues;-><init>()V
    const-string v15, "monitored_person"
    sget-object v9, Lcom/baidu/trace/Trace;->e:Ljava/lang/String;
    invoke-virtual { v14, v15, v9 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v9, "fence_shape"
    sget-object v15, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v15 }, Lcom/baidu/trace/api/fence/FenceShape;->name()Ljava/lang/String;
    move-result-object v15
    invoke-virtual { v14, v9, v15 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v9, "coord_type"
    sget-object v15, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v15 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v15
    invoke-virtual { v14, v9, v15 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v9, "create_time"
    invoke-static { }, Lcom/baidu/trace/b/g;->d()Ljava/lang/String;
    move-result-object v15
    invoke-virtual { v14, v9, v15 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const-string v9, "modify_time"
    invoke-static { }, Lcom/baidu/trace/b/g;->d()Ljava/lang/String;
    move-result-object v15
    invoke-virtual { v14, v9, v15 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    const/16 v25, 0
    const/16 v26, 0
    const/16 v20, 0
    const/16 v21, 0
    const/16 v22, 0
    const-wide/16 v23, 0
    move-wide/from16 v18, v11
    invoke-static/range { v18 .. v26 }, Lcom/baidu/trace/api/fence/CircleFence;->buildLocalFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v9
    array-length v15, v13
  :L11
    move-object/from16 v18, v2
    move-object/from16 v19, v3
    const/4 v2, 0
  :L12
    const-string v3, "name"
    if-ge v2, v15, :L19
    move-object/from16 v20, v5
  :L13
    aget-object v5, v13, v2
    move-object/from16 v21, v7
    const-string v7, "="
    invoke-virtual { v5, v7 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v5
    array-length v7, v5
    move-object/from16 v22, v8
    const/4 v8, 2
    if-ne v7, v8, :L17
    const/4 v7, 0
    aget-object v8, v5, v7
    invoke-virtual { v8 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v7
    const/4 v8, 1
    aget-object v5, v5, v8
    invoke-virtual { v5 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L14
    const-string v3, "fence_name"
    invoke-virtual { v14, v3, v5 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L17
  :L14
    const-string v3, "center"
    invoke-virtual { v3, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L15
    const-string v3, ","
    invoke-virtual { v5, v3 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
    array-length v5, v3
    const/4 v8, 2
    if-ne v5, v8, :L17
    new-instance v5, Lcom/baidu/trace/model/LatLng;
    const/4 v7, 0
    aget-object v16, v3, v7
    move-object/from16 v23, v9
    invoke-static/range { v16 .. v16 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v8
    const/4 v7, 1
    aget-object v3, v3, v7
    move-object/from16 v16, v4
    invoke-static { v3 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v3
    invoke-direct { v5, v8, v9, v3, v4 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    move-object/from16 v4, v23
    invoke-virtual { v4, v5 }, Lcom/baidu/trace/api/fence/CircleFence;->setCenter(Lcom/baidu/trace/model/LatLng;)V
    goto :L18
  :L15
    move-object/from16 v16, v4
    move-object v4, v9
    const-string v3, "radius"
    invoke-virtual { v3, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L16
    invoke-static { v5 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v7
    invoke-virtual { v4, v7, v8 }, Lcom/baidu/trace/api/fence/CircleFence;->setRadius(D)V
    goto :L18
  :L16
    const-string v3, "precision"
    invoke-virtual { v3, v7 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L18
    const-string v3, "denoise"
    invoke-virtual { v14, v3, v5 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    goto :L18
  :L17
    move-object/from16 v16, v4
    move-object v4, v9
  :L18
    add-int/lit8 v2, v2, 1
    move-object v9, v4
    move-object/from16 v4, v16
    move-object/from16 v5, v20
    move-object/from16 v7, v21
    move-object/from16 v8, v22
    goto/16 :L12
  :L19
    move-object/from16 v16, v4
    move-object/from16 v20, v5
    move-object/from16 v21, v7
    move-object/from16 v22, v8
    move-object v4, v9
    new-instance v2, Ljava/lang/StringBuffer;
    invoke-direct { v2 }, Ljava/lang/StringBuffer;-><init>()V
    const/4 v5, 0
    invoke-static { v4, v5, v2 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/api/fence/CircleFence;Ljava/lang/StringBuffer;Ljava/lang/StringBuffer;)V
    const-string v4, "fence_extern_info"
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v14, v4, v2 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
  :L20
    const-wide/16 v4, 0
    cmp-long v2, v11, v4
    const-string v4, "trace_fence"
    if-lez v2, :L22
  :L21
    new-instance v2, Landroid/content/ContentValues;
    invoke-direct { v2 }, Landroid/content/ContentValues;-><init>()V
    const-string v5, "seq"
    const-wide/16 v7, 1
    sub-long/2addr v11, v7
    invoke-static { v11, v12 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v7
    invoke-virtual { v2, v5, v7 }, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V
    new-instance v5, Ljava/lang/StringBuffer;
    invoke-direct { v5, v3 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    const-string v3, " like ? "
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/String;
    const/4 v7, 0
    aput-object v4, v3, v7
    iget-object v7, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    const-string v8, "sqlite_sequence"
    invoke-virtual { v5 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v7, v8, v2, v5, v3 }, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
  :L22
    iget-object v2, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    const/4 v3, 0
    invoke-virtual { v2, v4, v3, v14 }, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J
    move-object/from16 v4, v16
    move-object/from16 v2, v18
    move-object/from16 v3, v19
    move-object/from16 v5, v20
    move-object/from16 v7, v21
    move-object/from16 v8, v22
    goto/16 :L9
  :L23
    move-object/from16 v18, v2
    move-object/from16 v19, v3
    move-object/from16 v16, v4
    move-object/from16 v20, v5
    move-object/from16 v21, v7
    move-object/from16 v22, v8
    const/4 v3, 0
    invoke-interface { v6 }, Landroid/database/Cursor;->close()V
  :L24
    move-object v11, v3
    goto :L28
  :L25
    move-exception v0
    move-object v9, v6
    goto :L34
  :L26
    move-object v9, v6
    goto :L37
  :L27
    move-object/from16 v18, v2
    move-object/from16 v19, v3
    move-object/from16 v16, v4
    move-object/from16 v20, v5
    move-object/from16 v21, v7
    move-object/from16 v22, v8
    const/4 v3, 0
    move-object v11, v6
  :L28
    new-instance v2, Ljava/lang/StringBuffer;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    move-object/from16 v4, v16
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v5, v1, Lcom/baidu/trace/y;->c:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v5, v2 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
  :L29
    add-int/lit8 v10, v10, 1
    move-object v9, v3
    move-object/from16 v6, v17
    move-object/from16 v2, v18
    move-object/from16 v3, v19
    move-object/from16 v5, v20
    move-object/from16 v7, v21
    move-object/from16 v8, v22
    goto/16 :L2
  :L30
    if-eqz v11, :L38
    invoke-interface { v11 }, Landroid/database/Cursor;->close()V
    return-void
  :L31
    move-exception v0
    move-object v9, v11
    goto :L34
  :L32
    move-object v9, v11
    goto :L37
  :L33
    move-exception v0
    move-object v3, v9
  :L34
    if-eqz v9, :L35
    invoke-interface { v9 }, Landroid/database/Cursor;->close()V
  :L35
    throw v0
  :L36
    move-object v3, v9
  :L37
    if-eqz v9, :L38
    invoke-interface { v9 }, Landroid/database/Cursor;->close()V
  :L38
    return-void
.end method
