.class public final synthetic Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSQLiteDatabase$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.implements Landroidx/arch/core/util/Function;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Z

.method public synthetic constructor <init>(Z)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-boolean p1, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSQLiteDatabase$$ExternalSyntheticLambda13;->f$0:Z
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 0
    iget-boolean v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSQLiteDatabase$$ExternalSyntheticLambda13;->f$0:Z
    check-cast p1, Landroidx/sqlite/db/SupportSQLiteDatabase;
    invoke-static { v0, p1 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSQLiteDatabase;->lambda$setForeignKeyConstraintsEnabled$12(ZLandroidx/sqlite/db/SupportSQLiteDatabase;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method
