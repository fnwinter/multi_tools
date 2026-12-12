.class public Landroidx/room/util/DBUtil;
.super Ljava/lang/Object;
.source "DBUtil.java"

.method private constructor <init>()V
  .registers 1
  .line 241
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static createCancellationSignal()Landroid/os/CancellationSignal;
  .registers 1
  .line 187
    invoke-static { }, Landroidx/sqlite/db/SupportSQLiteCompat$Api16Impl;->createCancellationSignal()Landroid/os/CancellationSignal;
    move-result-object v0
    return-object v0
.end method

.method public static dropFtsSyncTriggers(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .catchall { :L0 .. :L1 } :L5
  .registers 5
  .line 113
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 114
    const-string v1, "SELECT name FROM sqlite_master WHERE type = 'trigger'"
    invoke-interface { p0, v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
  :L0
  .line 117
    invoke-interface { v1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v2
    if-eqz v2, :L2
    const/4 v2, 0
  .line 118
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    goto :L0
  :L2
  .line 121
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 124
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 125
    const-string v2, "room_fts_content_sync_"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L3
  .line 126
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "DROP TRIGGER IF EXISTS "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-interface { p0, v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
    goto :L3
  :L4
    return-void
  :L5
    move-exception p0
  .line 121
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 122
    throw p0
.end method

.method public static foreignKeyCheck(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)V
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L2 .. :L3 } :L3
  .registers 4
  .line 136
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "PRAGMA foreign_key_check(`"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "`)"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-interface { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
  :L0
  .line 138
    invoke-interface { p0 }, Landroid/database/Cursor;->getCount()I
    move-result p1
  :L1
    if-gtz p1, :L2
  .line 143
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-void
  :L2
  .line 139
    invoke-static { p0 }, Landroidx/room/util/DBUtil;->processForeignKeyCheckFailure(Landroid/database/Cursor;)Ljava/lang/String;
    move-result-object p1
  .line 140
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
    move-exception p1
  .line 143
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 144
    throw p1
.end method

.method private static processForeignKeyCheckFailure(Landroid/database/Cursor;)Ljava/lang/String;
  .registers 6
  .line 209
    invoke-interface { p0 }, Landroid/database/Cursor;->getCount()I
    move-result v0
  .line 211
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    const/4 v2, 0
  :L0
  .line 213
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v3
    if-eqz v3, :L2
    if-nez v2, :L1
    const/4 v2, 0
  .line 215
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v2
  :L1
    const/4 v3, 3
  .line 217
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v3
  .line 218
    invoke-interface { v1, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L0
    const/4 v4, 2
  .line 219
    invoke-interface { p0, v4 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-interface { v1, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L2
  .line 223
    new-instance p0, Ljava/lang/StringBuilder;
    const-string v3, "Foreign key violation(s) detected in '"
    invoke-direct { p0, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 225
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "'.\nNumber of different violations discovered: "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 227
    invoke-interface { v1 }, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->size()I
    move-result v2
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "\nNumber of rows in violation: "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 229
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "\nViolation(s) detected in the following constraint(s):\n"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 232
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 233
    const-string v2, "\tParent Table = "
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 234
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 235
    const-string v2, ", Foreign Key Constraint Index = "
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 236
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "\n"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L3
  :L4
  .line 238
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;Z)Landroid/database/Cursor;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 67
    invoke-static { p0, p1, p2, v0 }, Landroidx/room/util/DBUtil;->query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object p0
    return-object p0
.end method

.method public static query(Landroidx/room/RoomDatabase;Landroidx/sqlite/db/SupportSQLiteQuery;ZLandroid/os/CancellationSignal;)Landroid/database/Cursor;
  .registers 4
  .line 86
    invoke-virtual { p0, p1, p3 }, Landroidx/room/RoomDatabase;->query(Landroidx/sqlite/db/SupportSQLiteQuery;Landroid/os/CancellationSignal;)Landroid/database/Cursor;
    move-result-object p0
    if-eqz p2, :L2
  .line 87
    instance-of p1, p0, Landroid/database/AbstractWindowedCursor;
    if-eqz p1, :L2
  .line 88
    move-object p1, p0
    check-cast p1, Landroid/database/AbstractWindowedCursor;
  .line 89
    invoke-virtual { p1 }, Landroid/database/AbstractWindowedCursor;->getCount()I
    move-result p2
  .line 91
    invoke-virtual { p1 }, Landroid/database/AbstractWindowedCursor;->hasWindow()Z
    move-result p3
    if-eqz p3, :L0
  .line 92
    invoke-virtual { p1 }, Landroid/database/AbstractWindowedCursor;->getWindow()Landroid/database/CursorWindow;
    move-result-object p3
    invoke-virtual { p3 }, Landroid/database/CursorWindow;->getNumRows()I
    move-result p3
    goto :L1
  :L0
    move p3, p2
  :L1
    if-ge p3, p2, :L2
  .line 97
    invoke-static { p1 }, Landroidx/room/util/CursorUtil;->copyAndClose(Landroid/database/Cursor;)Landroid/database/Cursor;
    move-result-object p0
  :L2
    return-object p0
.end method

.method public static readVersion(Ljava/io/File;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L2 .. :L3 } :L6
  .catchall { :L5 .. :L6 } :L6
  .registers 11
    const/4 v0, 4
    const/4 v1, 0
  :L0
  .line 161
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v2
  .line 162
    new-instance v3, Ljava/io/FileInputStream;
    invoke-direct { v3, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-virtual { v3 }, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v4
  :L1
    const-wide/16 v7, 4
    const/4 v9, 1
    const-wide/16 v5, 60
  :L2
  .line 163
    invoke-virtual/range { v4 .. v9 }, Ljava/nio/channels/FileChannel;->tryLock(JJZ)Ljava/nio/channels/FileLock;
    const-wide/16 v5, 60
  .line 164
    invoke-virtual { v4, v5, v6 }, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;
  .line 165
    invoke-virtual { v4, v2 }, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;)I
    move-result p0
    if-ne p0, v0, :L5
  .line 169
    invoke-virtual { v2 }, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
  .line 170
    invoke-virtual { v2 }, Ljava/nio/ByteBuffer;->getInt()I
    move-result p0
  :L3
    if-eqz v4, :L4
  .line 173
    invoke-virtual { v4 }, Ljava/nio/channels/FileChannel;->close()V
  :L4
    return p0
  :L5
  .line 167
    new-instance p0, Ljava/io/IOException;
    const-string v0, "Bad database header, unable to read 4 bytes at offset 60"
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p0
  :L6
    move-exception v0
    move-object p0, v0
    move-object v1, v4
    goto :L8
  :L7
    move-exception v0
    move-object p0, v0
  :L8
    if-eqz v1, :L9
  .line 173
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  :L9
  .line 175
    throw p0
.end method
