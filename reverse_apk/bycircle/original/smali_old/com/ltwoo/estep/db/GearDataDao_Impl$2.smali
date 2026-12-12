.class Lcom/ltwoo/estep/db/GearDataDao_Impl$2;
.super Landroidx/room/SharedSQLiteStatement;
.source "GearDataDao_Impl.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/db/GearDataDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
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
  .line 54
    iput-object p1, p0, Lcom/ltwoo/estep/db/GearDataDao_Impl$2;->this$0:Lcom/ltwoo/estep/db/GearDataDao_Impl;
    invoke-direct { p0, p2 }, Landroidx/room/SharedSQLiteStatement;-><init>(Landroidx/room/RoomDatabase;)V
    return-void
.end method

.method public createQuery()Ljava/lang/String;
  .registers 2
  .line 58
    const-string v0, "DELETE FROM DataBean"
    return-object v0
.end method
