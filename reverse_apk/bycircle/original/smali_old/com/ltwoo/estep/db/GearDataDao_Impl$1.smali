.class Lcom/ltwoo/estep/db/GearDataDao_Impl$1;
.super Landroidx/room/EntityInsertionAdapter;
.source "GearDataDao_Impl.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/db/GearDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/room/EntityInsertionAdapter<",
    "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/db/GearDataDao_Impl;

.method constructor <init>(Lcom/ltwoo/estep/db/GearDataDao_Impl;Landroidx/room/RoomDatabase;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      "this$0",
      "database"
    }
  .end annotation
  .registers 3
  .line 36
    iput-object p1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl$1;->this$0:Lcom/ltwoo/estep/db/GearDataDao_Impl;
    invoke-direct { p0, p2 }, Landroidx/room/EntityInsertionAdapter;-><init>(Landroidx/room/RoomDatabase;)V
    return-void
.end method

.method public bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "stmt",
      "value"
    }
  .end annotation
  .registers 6
  .line 44
    iget v0, p2, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->id:I
    int-to-long v0, v0
    const/4 v2, 1
    invoke-interface { p1, v2, v0, v1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V
  .line 45
    iget v0, p2, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->dmId:I
    int-to-long v0, v0
    const/4 v2, 2
    invoke-interface { p1, v2, v0, v1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V
  .line 46
    iget v0, p2, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->gear:I
    int-to-long v0, v0
    const/4 v2, 3
    invoke-interface { p1, v2, v0, v1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V
  .line 47
    iget-object v0, p2, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->value:Ljava/lang/String;
    const/4 v1, 4
    if-nez v0, :L0
  .line 48
    invoke-interface { p1, v1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V
    goto :L1
  :L0
  .line 50
    iget-object p2, p2, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->value:Ljava/lang/String;
    invoke-interface { p1, v1, p2 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V
  :L1
    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "stmt",
      "value"
    }
  .end annotation
  .registers 3
  .line 36
    check-cast p2, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/db/GearDataDao_Impl$1;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;)V
    return-void
.end method

.method public createQuery()Ljava/lang/String;
  .registers 2
  .line 39
    const-string v0, "INSERT OR REPLACE INTO `DataBean` (`id`,`dmId`,`gear`,`value`) VALUES (?,?,?,?)"
    return-object v0
.end method
