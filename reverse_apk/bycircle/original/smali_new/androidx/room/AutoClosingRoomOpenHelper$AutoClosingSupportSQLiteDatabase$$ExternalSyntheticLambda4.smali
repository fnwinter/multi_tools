.class public final synthetic Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSQLiteDatabase$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.implements Landroidx/arch/core/util/Function;
.source "D8$$SyntheticClass"

.method public synthetic constructor <init>()V
  .registers 1
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 0
    check-cast p1, Landroidx/sqlite/db/SupportSQLiteDatabase;
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->isDbLockedByCurrentThread()Z
    move-result p1
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
.end method
