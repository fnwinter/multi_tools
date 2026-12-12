.class Landroidx/room/SQLiteCopyOpenHelper$1;
.super Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;
.source "SQLiteCopyOpenHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Landroidx/room/SQLiteCopyOpenHelper;->createFrameworkOpenHelper(Ljava/io/File;)Landroidx/sqlite/db/SupportSQLiteOpenHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/room/SQLiteCopyOpenHelper;

.method constructor <init>(Landroidx/room/SQLiteCopyOpenHelper;I)V
  .registers 3
  .line 260
    iput-object p1, p0, Landroidx/room/SQLiteCopyOpenHelper$1;->this$0:Landroidx/room/SQLiteCopyOpenHelper;
    invoke-direct { p0, p2 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;-><init>(I)V
    return-void
.end method

.method public onCreate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 2
    return-void
.end method

.method public onOpen(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 4
  .line 277
    iget v0, p0, Landroidx/room/SQLiteCopyOpenHelper$1;->version:I
    const/4 v1, 1
    if-ge v0, v1, :L0
  .line 278
    iget v0, p0, Landroidx/room/SQLiteCopyOpenHelper$1;->version:I
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->setVersion(I)V
  :L0
    return-void
.end method

.method public onUpgrade(Landroidx/sqlite/db/SupportSQLiteDatabase;II)V
  .registers 4
    return-void
.end method
