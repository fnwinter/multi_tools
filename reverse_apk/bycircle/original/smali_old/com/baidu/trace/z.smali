.class final Lcom/baidu/trace/z;
.super Landroid/database/sqlite/SQLiteOpenHelper;

.method constructor <init>(Lcom/baidu/trace/w;Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
  .registers 6
    const/4 p1, 0
    const/4 p4, 1
    invoke-direct { p0, p2, p3, p1, p4 }, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V
    return-void
.end method

.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
  .registers 2
    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
  .registers 4
    return-void
.end method
