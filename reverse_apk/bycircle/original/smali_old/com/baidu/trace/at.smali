.class final Lcom/baidu/trace/at;
.super Ljava/lang/Thread;

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Thread;-><init>()V
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L4
  .catchall { :L1 .. :L2 } :L3
  .catchall { :L5 .. :L6 } :L3
  .registers 3
    invoke-static { }, Lcom/baidu/trace/as;->\u002d$$Nest$sfgetb()Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 0
  :L1
    invoke-static { }, Lcom/baidu/trace/as;->\u002d$$Nest$sfgeta()Lcom/baidu/trace/w;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/w;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/as;->\u002d$$Nest$sfputb(Landroid/database/sqlite/SQLiteDatabase;)V
  :L2
    invoke-static { v0 }, Lcom/baidu/trace/as;->\u002d$$Nest$sfputc(Z)V
    return-void
  :L3
    move-exception v1
    goto :L7
  :L4
    const/4 v1, 0
  :L5
    invoke-static { v1 }, Lcom/baidu/trace/as;->\u002d$$Nest$sfputb(Landroid/database/sqlite/SQLiteDatabase;)V
  :L6
    invoke-static { v0 }, Lcom/baidu/trace/as;->\u002d$$Nest$sfputc(Z)V
    return-void
  :L7
    invoke-static { v0 }, Lcom/baidu/trace/as;->\u002d$$Nest$sfputc(Z)V
    throw v1
.end method
