.class final Lcom/baidu/trace/x;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Landroid/database/sqlite/SQLiteDatabase;

.field private synthetic b:Lcom/baidu/trace/w;

.method constructor <init>(Lcom/baidu/trace/w;Landroid/database/sqlite/SQLiteDatabase;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    iput-object p2, p0, Lcom/baidu/trace/x;->a:Landroid/database/sqlite/SQLiteDatabase;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L19
  .catchall { :L0 .. :L1 } :L13
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L12
  .catchall { :L1 .. :L2 } :L11
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L20
  .catchall { :L3 .. :L4 } :L5
  .registers 11
    const-string v0, "LBSTRACE.db"
    const-string v1, "select * from trace_locationinfo;"
    const/4 v2, 0
  :L0
    iget-object v3, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v3 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v3
  :L1
    invoke-virtual { v3, v1, v2 }, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
  :L2
    if-eqz v1, :L6
  :L3
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v4
    if-eqz v4, :L6
    const-string v4, "location_data"
    invoke-interface { v1, v4 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v4
    invoke-interface { v1, v4 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-nez v5, :L2
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v5
    const/16 v6, 8
    if-lt v5, v6, :L2
    invoke-static { v4 }, Lcom/baidu/trace/b/f;->a(Ljava/lang/String;)[B
    move-result-object v5
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v7
    sub-int/2addr v7, v6
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v6
    invoke-virtual { v4, v7, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    const/16 v6, 16
    invoke-static { v4, v6 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J
    move-result-wide v6
    new-instance v4, Ljava/lang/StringBuffer;
    const-string v8, "insert into "
    invoke-direct { v4, v8 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    const-string/jumbo v8, "trace_location("
    invoke-virtual { v4, v8 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    const-string v9, "loc_time, "
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    const-string v9, "entity_name, "
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v8
    const-string v9, "location_data) values(?,?,?);"
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-static { v6, v7 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v6
    sget-object v7, Lcom/baidu/trace/Trace;->e:Ljava/lang/String;
    filled-new-array { v6, v7, v5 }, [Ljava/lang/Object;
    move-result-object v5
    iget-object v6, p0, Lcom/baidu/trace/x;->a:Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual { v4 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v6, v4, v5 }, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
  :L4
    goto :L2
  :L5
    move-exception v4
    goto :L14
  :L6
    if-eqz v1, :L7
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L7
    if-eqz v3, :L8
    invoke-virtual { v3 }, Landroid/database/sqlite/SQLiteDatabase;->close()V
  :L8
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
    move-result-object v1
    if-eqz v1, :L9
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1, v2 }, Lcom/baidu/trace/w;->\u002d$$Nest$fputa(Lcom/baidu/trace/w;Landroid/database/sqlite/SQLiteOpenHelper;)V
  :L9
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgetb(Lcom/baidu/trace/w;)Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :L24
  :L10
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgetb(Lcom/baidu/trace/w;)Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z
    iget-object v0, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v0, v2 }, Lcom/baidu/trace/w;->\u002d$$Nest$fputb(Lcom/baidu/trace/w;Landroid/content/Context;)V
    return-void
  :L11
    move-exception v4
    move-object v1, v2
    goto :L14
  :L12
    move-object v1, v2
    goto :L20
  :L13
    move-exception v4
    move-object v1, v2
    move-object v3, v1
  :L14
    if-eqz v1, :L15
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L15
    if-eqz v3, :L16
    invoke-virtual { v3 }, Landroid/database/sqlite/SQLiteDatabase;->close()V
  :L16
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
    move-result-object v1
    if-eqz v1, :L17
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1, v2 }, Lcom/baidu/trace/w;->\u002d$$Nest$fputa(Lcom/baidu/trace/w;Landroid/database/sqlite/SQLiteOpenHelper;)V
  :L17
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgetb(Lcom/baidu/trace/w;)Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :L18
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgetb(Lcom/baidu/trace/w;)Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z
    iget-object v0, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v0, v2 }, Lcom/baidu/trace/w;->\u002d$$Nest$fputb(Lcom/baidu/trace/w;Landroid/content/Context;)V
  :L18
    throw v4
  :L19
    move-object v1, v2
    move-object v3, v1
  :L20
    if-eqz v1, :L21
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  :L21
    if-eqz v3, :L22
    invoke-virtual { v3 }, Landroid/database/sqlite/SQLiteDatabase;->close()V
  :L22
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
    move-result-object v1
    if-eqz v1, :L23
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgeta(Lcom/baidu/trace/w;)Landroid/database/sqlite/SQLiteOpenHelper;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1, v2 }, Lcom/baidu/trace/w;->\u002d$$Nest$fputa(Lcom/baidu/trace/w;Landroid/database/sqlite/SQLiteOpenHelper;)V
  :L23
    iget-object v1, p0, Lcom/baidu/trace/x;->b:Lcom/baidu/trace/w;
    invoke-static { v1 }, Lcom/baidu/trace/w;->\u002d$$Nest$fgetb(Lcom/baidu/trace/w;)Landroid/content/Context;
    move-result-object v1
    if-eqz v1, :L24
    goto :L10
  :L24
    return-void
.end method
