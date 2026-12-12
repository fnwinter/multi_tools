.class public abstract Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;
.super Ljava/lang/Object;
.source "SupportSQLiteOpenHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/sqlite/db/SupportSQLiteOpenHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Callback"
.end annotation

.field private final static TAG:Ljava/lang/String; = "SupportSQLite"

.field public final version:I

.method public constructor <init>(I)V
  .registers 2
  .line 130
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 131
    iput p1, p0, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;->version:I
    return-void
.end method

.method private deleteDatabaseFile(Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 4
  .line 278
    const-string v0, ":memory:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 281
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "deleting the database file: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "SupportSQLite"
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 284
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static { v0 }, Landroidx/sqlite/db/SupportSQLiteCompat$Api16Impl;->deleteDatabase(Ljava/io/File;)Z
  :L2
    return-void
  :L3
    move-exception p1
  .line 297
    const-string v0, "delete failed: "
    invoke-static { v1, v0, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L4
    return-void
.end method

.method public onConfigure(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 2
    return-void
.end method

.method public onCorruption(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .catch Landroid/database/sqlite/SQLiteException; { :L1 .. :L2 } :L4
  .catchall { :L1 .. :L2 } :L3
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L10
  .catchall { :L4 .. :L5 } :L3
  .registers 4
  .line 236
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Corruption reported by sqlite on database: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->getPath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "SupportSQLite"
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 238
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->isOpen()Z
    move-result v0
    if-nez v0, :L0
  .line 245
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->getPath()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;->deleteDatabaseFile(Ljava/lang/String;)V
    return-void
  :L0
    const/4 v0, 0
  :L1
  .line 254
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->getAttachedDbs()Ljava/util/List;
    move-result-object v0
  :L2
    goto :L4
  :L3
    move-exception v1
    goto :L6
  :L4
  .line 259
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->close()V
  :L5
    goto :L10
  :L6
    if-eqz v0, :L8
  .line 266
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L7
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L9
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/util/Pair;
  .line 267
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;
    check-cast v0, Ljava/lang/String;
    invoke-direct { p0, v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;->deleteDatabaseFile(Ljava/lang/String;)V
    goto :L7
  :L8
  .line 272
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->getPath()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;->deleteDatabaseFile(Ljava/lang/String;)V
  :L9
  .line 274
    throw v1
  :L10
    if-eqz v0, :L12
  .line 266
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L11
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L13
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/util/Pair;
  .line 267
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;
    check-cast v0, Ljava/lang/String;
    invoke-direct { p0, v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;->deleteDatabaseFile(Ljava/lang/String;)V
    goto :L11
  :L12
  .line 272
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->getPath()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper$Callback;->deleteDatabaseFile(Ljava/lang/String;)V
  :L13
    return-void
.end method

.method public abstract onCreate(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
.end method

.method public onDowngrade(Landroidx/sqlite/db/SupportSQLiteDatabase;II)V
  .registers 6
  .line 205
    new-instance p1, Landroid/database/sqlite/SQLiteException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Can't downgrade database from version "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, " to "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Landroid/database/sqlite/SQLiteException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onOpen(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 2
    return-void
.end method

.method public abstract onUpgrade(Landroidx/sqlite/db/SupportSQLiteDatabase;II)V
.end method
