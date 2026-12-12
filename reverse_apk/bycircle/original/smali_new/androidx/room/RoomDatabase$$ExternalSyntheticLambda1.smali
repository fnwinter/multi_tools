.class public final synthetic Landroidx/room/RoomDatabase$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Landroidx/arch/core/util/Function;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroidx/room/RoomDatabase;

.method public synthetic constructor <init>(Landroidx/room/RoomDatabase;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Landroidx/room/RoomDatabase$$ExternalSyntheticLambda1;->f$0:Landroidx/room/RoomDatabase;
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 0
    iget-object v0, p0, Landroidx/room/RoomDatabase$$ExternalSyntheticLambda1;->f$0:Landroidx/room/RoomDatabase;
    check-cast p1, Landroidx/sqlite/db/SupportSQLiteDatabase;
    invoke-virtual { v0, p1 }, Landroidx/room/RoomDatabase;->lambda$beginTransaction$0$androidx\u002droom\u002dRoomDatabase(Landroidx/sqlite/db/SupportSQLiteDatabase;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method
