.class Lcom/ltwoo/estep/db/GearDataDao_Impl$4;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/Callable;
.source "GearDataDao_Impl.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/db/GearDataDao_Impl;->searchGearFromId(I)Lio/reactivex/rxjava3/core/Flowable;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/concurrent/Callable<",
    "Ljava/util/List<",
    "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
    ">;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/db/GearDataDao_Impl;

.field final synthetic val$_statement:Landroidx/room/RoomSQLiteQuery;

.method constructor <init>(Lcom/ltwoo/estep/db/GearDataDao_Impl;Landroidx/room/RoomSQLiteQuery;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$_statement"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 135
    iput-object p1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;->this$0:Lcom/ltwoo/estep/db/GearDataDao_Impl;
    iput-object p2, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;->val$_statement:Landroidx/room/RoomSQLiteQuery;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic call()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 2
  .line 135
    invoke-virtual { p0 }, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;->call()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public call()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L6
  .registers 10
  .line 138
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;->this$0:Lcom/ltwoo/estep/db/GearDataDao_Impl;
    invoke-static { v0 }, Lcom/ltwoo/estep/db/GearDataDao_Impl;->\u002d$$Nest$fget__db(Lcom/ltwoo/estep/db/GearDataDao_Impl;)Landroidx/room/RoomDatabase;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;->val$_statement:Landroidx/room/RoomSQLiteQuery;
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { v0, v1, v2, v3 }, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object v0
  :L0
  .line 140
    const-string v1, "id"
    invoke-static { v0, v1 }, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I
    move-result v1
  .line 141
    const-string v2, "dmId"
    invoke-static { v0, v2 }, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I
    move-result v2
  .line 142
    const-string v4, "gear"
    invoke-static { v0, v4 }, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I
    move-result v4
  .line 143
    const-string/jumbo v5, "value"
    invoke-static { v0, v5 }, Landroidx/room/util/CursorUtil;->getColumnIndexOrThrow(Landroid/database/Cursor;Ljava/lang/String;)I
    move-result v5
  .line 144
    new-instance v6, Ljava/util/ArrayList;
    invoke-interface { v0 }, Landroid/database/Cursor;->getCount()I
    move-result v7
    invoke-direct { v6, v7 }, Ljava/util/ArrayList;-><init>(I)V
  :L1
  .line 145
    invoke-interface { v0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v7
    if-eqz v7, :L5
  .line 147
    new-instance v7, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;
    invoke-direct { v7 }, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;-><init>()V
  .line 148
    invoke-interface { v0, v1 }, Landroid/database/Cursor;->getInt(I)I
    move-result v8
    iput v8, v7, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->id:I
  .line 149
    invoke-interface { v0, v2 }, Landroid/database/Cursor;->getInt(I)I
    move-result v8
    iput v8, v7, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->dmId:I
  .line 150
    invoke-interface { v0, v4 }, Landroid/database/Cursor;->getInt(I)I
    move-result v8
    iput v8, v7, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->gear:I
  .line 151
    invoke-interface { v0, v5 }, Landroid/database/Cursor;->isNull(I)Z
    move-result v8
    if-eqz v8, :L2
  .line 152
    iput-object v3, v7, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->value:Ljava/lang/String;
    goto :L3
  :L2
  .line 154
    invoke-interface { v0, v5 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v8
    iput-object v8, v7, Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;->value:Ljava/lang/String;
  :L3
  .line 156
    invoke-interface { v6, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
    goto :L1
  :L5
  .line 160
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
    return-object v6
  :L6
    move-exception v1
    invoke-interface { v0 }, Landroid/database/Cursor;->close()V
  .line 161
    throw v1
.end method

.method protected finalize()V
  .registers 2
  .line 166
    iget-object v0, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl$4;->val$_statement:Landroidx/room/RoomSQLiteQuery;
    invoke-virtual { v0 }, Landroidx/room/RoomSQLiteQuery;->release()V
    return-void
.end method
