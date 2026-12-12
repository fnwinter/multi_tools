.class public abstract Landroidx/room/EntityInsertionAdapter;
.super Landroidx/room/SharedSQLiteStatement;
.source "EntityInsertionAdapter.java"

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
  .line 43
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

.method public final insert(Ljava/lang/Iterable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "+TT;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 4
  .line 93
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 95
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
  .line 96
    invoke-virtual { p0, v0, v1 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 97
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
  :L2
    goto :L1
  :L3
  .line 100
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-void
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 101
    throw p1
.end method

.method public final insert(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 61
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 63
    invoke-virtual { p0, v0, p1 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 64
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
  :L1
  .line 66
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-void
  :L2
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 67
    throw p1
.end method

.method public final insert([Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)V"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 6
  .line 76
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 78
    array-length v1, p1
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L3
    aget-object v3, p1, v2
  .line 79
    invoke-virtual { p0, v0, v3 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 80
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
  .line 83
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-void
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 84
    throw p1
.end method

.method public final insertAndReturnId(Ljava/lang/Object;)J
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)J"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 5
  .line 111
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 113
    invoke-virtual { p0, v0, p1 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 114
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
    move-result-wide v1
  :L1
  .line 116
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-wide v1
  :L2
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 117
    throw p1
.end method

.method public final insertAndReturnIdsArray(Ljava/util/Collection;)[J
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "+TT;>;)[J"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 7
  .line 127
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 129
    invoke-interface { p1 }, Ljava/util/Collection;->size()I
    move-result v1
    new-array v1, v1, [J
  .line 131
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const/4 v2, 0
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
  .line 132
    invoke-virtual { p0, v0, v3 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 133
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
    move-result-wide v3
    aput-wide v3, v1, v2
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
  .line 138
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-object v1
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 139
    throw p1
.end method

.method public final insertAndReturnIdsArray([Ljava/lang/Object;)[J
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)[J"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 9
  .line 149
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 151
    array-length v1, p1
    new-array v1, v1, [J
  .line 153
    array-length v2, p1
    const/4 v3, 0
    move v4, v3
  :L1
    if-ge v3, v2, :L3
    aget-object v5, p1, v3
  .line 154
    invoke-virtual { p0, v0, v5 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 155
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
    move-result-wide v5
    aput-wide v5, v1, v4
  :L2
    add-int/lit8 v4, v4, 1
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
  .line 160
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-object v1
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 161
    throw p1
.end method

.method public final insertAndReturnIdsArrayBox(Ljava/util/Collection;)[Ljava/lang/Long;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "+TT;>;)[",
      "Ljava/lang/Long;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 7
  .line 171
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 173
    invoke-interface { p1 }, Ljava/util/Collection;->size()I
    move-result v1
    new-array v1, v1, [Ljava/lang/Long;
  .line 175
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const/4 v2, 0
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
  .line 176
    invoke-virtual { p0, v0, v3 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 177
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v3
    aput-object v3, v1, v2
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
  .line 182
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-object v1
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 183
    throw p1
.end method

.method public final insertAndReturnIdsArrayBox([Ljava/lang/Object;)[Ljava/lang/Long;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)[",
      "Ljava/lang/Long;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 9
  .line 193
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 195
    array-length v1, p1
    new-array v1, v1, [Ljava/lang/Long;
  .line 197
    array-length v2, p1
    const/4 v3, 0
    move v4, v3
  :L1
    if-ge v3, v2, :L3
    aget-object v5, p1, v3
  .line 198
    invoke-virtual { p0, v0, v5 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 199
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
    move-result-wide v5
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v5
    aput-object v5, v1, v4
  :L2
    add-int/lit8 v4, v4, 1
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
  .line 204
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-object v1
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 205
    throw p1
.end method

.method public final insertAndReturnIdsList(Ljava/util/Collection;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "+TT;>;)",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 7
  .line 237
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 239
    new-instance v1, Ljava/util/ArrayList;
    invoke-interface { p1 }, Ljava/util/Collection;->size()I
    move-result v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 241
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const/4 v2, 0
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
  .line 242
    invoke-virtual { p0, v0, v3 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 243
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v3
    invoke-interface { v1, v2, v3 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
  .line 248
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-object v1
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 249
    throw p1
.end method

.method public final insertAndReturnIdsList([Ljava/lang/Object;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([TT;)",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 9
  .line 215
    invoke-virtual { p0 }, Landroidx/room/EntityInsertionAdapter;->acquire()Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object v0
  :L0
  .line 217
    new-instance v1, Ljava/util/ArrayList;
    array-length v2, p1
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 219
    array-length v2, p1
    const/4 v3, 0
    move v4, v3
  :L1
    if-ge v3, v2, :L3
    aget-object v5, p1, v3
  .line 220
    invoke-virtual { p0, v0, v5 }, Landroidx/room/EntityInsertionAdapter;->bind(Landroidx/sqlite/db/SupportSQLiteStatement;Ljava/lang/Object;)V
  .line 221
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->executeInsert()J
    move-result-wide v5
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v5
    invoke-interface { v1, v4, v5 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L2
    add-int/lit8 v4, v4, 1
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
  .line 226
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
    return-object v1
  :L4
    move-exception p1
    invoke-virtual { p0, v0 }, Landroidx/room/EntityInsertionAdapter;->release(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 227
    throw p1
.end method
