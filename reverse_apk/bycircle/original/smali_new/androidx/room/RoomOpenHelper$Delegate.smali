.class public abstract Landroidx/room/RoomOpenHelper$Delegate;
.super Ljava/lang/Object;
.source "RoomOpenHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/RoomOpenHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Delegate"
.end annotation

.field public final version:I

.method public constructor <init>(I)V
  .registers 2
  .line 209
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 210
    iput p1, p0, Landroidx/room/RoomOpenHelper$Delegate;->version:I
    return-void
.end method

.method protected abstract createAllTables(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
.end method

.method protected abstract dropAllTables(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
.end method

.method protected abstract onCreate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
.end method

.method protected abstract onOpen(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
.end method

.method protected onPostMigrate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 2
    return-void
.end method

.method protected onPreMigrate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 2
    return-void
.end method

.method protected onValidateSchema(Landroidx/sqlite/db/SupportSQLiteDatabase;)Landroidx/room/RoomOpenHelper$ValidationResult;
  .registers 4
  .line 241
    invoke-virtual { p0, p1 }, Landroidx/room/RoomOpenHelper$Delegate;->validateMigration(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .line 242
    new-instance p1, Landroidx/room/RoomOpenHelper$ValidationResult;
    const/4 v0, 1
    const/4 v1, 0
    invoke-direct { p1, v0, v1 }, Landroidx/room/RoomOpenHelper$ValidationResult;-><init>(ZLjava/lang/String;)V
    return-object p1
.end method

.method protected validateMigration(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 230
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v0, "validateMigration is deprecated"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
