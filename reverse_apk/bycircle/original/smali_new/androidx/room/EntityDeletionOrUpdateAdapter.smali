.class public abstract Landroidx/room/EntityDeletionOrUpdateAdapter;
.super Landroidx/room/SharedSQLiteStatement;
.source "EntityDeletionOrUpdateAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Landroidx/room/SharedSQLiteStatement;"
  }
.end annotation

.method public constructor <init>(Landroidx/room/RoomDatabase;)V
  .registers 2
  .line 40
    invoke-direct { p0, p1 }, Landroidx/room/SharedSQLiteStatement;-><init>(Landroidx/room/RoomDatabase;)V
    return-void
.end method

.method protected abstract bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/sqlite/db/SupportSQLiteStatement;",
      "TT;)V"
    }
  .end annotation
.end method

.method protected abstract createQuery()Ljava/lang/String;
.end method

.method public final handle(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)I"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 67
    invoke-virtual { p0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 69
    invoke-virtual { p0, v0, p1 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 70
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I
    move-result p1
  :L1
  .line 72
    invoke-virtual { p0, v0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return p1
  :L2
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 73
    throw p1
.end method

.method public final handleMultiple(Ljava/lang/Iterable;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "+TT;>;)I"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 5
  .line 83
    invoke-virtual { p0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 86
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const/4 v1, 0
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
  .line 87
    invoke-virtual { p0, v0, v2 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 88
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I
    move-result v2
  :L2
    add-int/2addr v1, v2
    goto :L1
  :L3
  .line 92
    invoke-virtual { p0, v0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return v1
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 93
    throw p1
.end method

.method public final handleMultiple([Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)I"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 7
  .line 103
    invoke-virtual { p0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 106
    array-length v1, p1
    const/4 v2, 0
    move v3, v2
  :L1
    if-ge v2, v1, :L3
    aget-object v4, p1, v2
  .line 107
    invoke-virtual { p0, v0, v4 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 108
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeUpdateDelete()I
    move-result v4
  :L2
    add-int/2addr v3, v4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
  .line 112
    invoke-virtual { p0, v0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return v3
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityDeletionOrUpdateAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 113
    throw p1
.end method
