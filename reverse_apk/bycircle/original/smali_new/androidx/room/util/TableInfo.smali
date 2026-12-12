.class public final Landroidx/room/util/TableInfo;
.super Ljava/lang/Object;
.source "TableInfo.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/util/TableInfo$Index;,
    Landroidx/room/util/TableInfo$ForeignKeyWithSequence;,
    Landroidx/room/util/TableInfo$ForeignKey;,
    Landroidx/room/util/TableInfo$Column;
  }
.end annotation

.field public final static CREATED_FROM_DATABASE:I = 2

.field public final static CREATED_FROM_ENTITY:I = 1

.field public final static CREATED_FROM_UNKNOWN:I

.field public final columns:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Landroidx/room/util/TableInfo$Column;",
      ">;"
    }
  .end annotation
.end field

.field public final foreignKeys:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Landroidx/room/util/TableInfo$ForeignKey;",
      ">;"
    }
  .end annotation
.end field

.field public final indices:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Landroidx/room/util/TableInfo$Index;",
      ">;"
    }
  .end annotation
.end field

.field public final name:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Landroidx/room/util/TableInfo$Column;",
      ">;",
      "Ljava/util/Set<",
      "Landroidx/room/util/TableInfo$ForeignKey;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 115
    invoke-static { }, Ljava/util/Collections;->emptySet()Ljava/util/Set;
    move-result-object v0
    invoke-direct { p0, p1, p2, p3, v0 }, Landroidx/room/util/TableInfo;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Landroidx/room/util/TableInfo$Column;",
      ">;",
      "Ljava/util/Set<",
      "Landroidx/room/util/TableInfo$ForeignKey;",
      ">;",
      "Ljava/util/Set<",
      "Landroidx/room/util/TableInfo$Index;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 103
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 104
    iput-object p1, p0, Landroidx/room/util/TableInfo;->name:Ljava/lang/String;
  .line 105
    invoke-static { p2 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object p1
    iput-object p1, p0, Landroidx/room/util/TableInfo;->columns:Ljava/util/Map;
  .line 106
    invoke-static { p3 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
    iput-object p1, p0, Landroidx/room/util/TableInfo;->foreignKeys:Ljava/util/Set;
    if-nez p4, :L0
    const/4 p1, 0
    goto :L1
  :L0
  .line 107
    invoke-static { p4 }, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;
    move-result-object p1
  :L1
    iput-object p1, p0, Landroidx/room/util/TableInfo;->indices:Ljava/util/Set;
    return-void
.end method

.method public static read(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Landroidx/room/util/TableInfo;
  .registers 5
  .line 169
    invoke-static { p0, p1 }, Landroidx/room/util/TableInfo;->readColumns(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Map;
    move-result-object v0
  .line 170
    invoke-static { p0, p1 }, Landroidx/room/util/TableInfo;->readForeignKeys(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
    move-result-object v1
  .line 171
    invoke-static { p0, p1 }, Landroidx/room/util/TableInfo;->readIndices(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
    move-result-object p0
  .line 172
    new-instance v2, Landroidx/room/util/TableInfo;
    invoke-direct { v2, p1, v0, v1, p0 }, Landroidx/room/util/TableInfo;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;)V
    return-object v2
.end method

.method private static readColumns(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/sqlite/db/SupportSQLiteDatabase;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Landroidx/room/util/TableInfo$Column;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L6
  .registers 15
  .line 241
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "PRAGMA table_info(`"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "`)"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 242
    invoke-interface { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
  .line 244
    new-instance p1, Ljava/util/HashMap;
    invoke-direct { p1 }, Ljava/util/HashMap;-><init>()V
  :L0
  .line 246
    invoke-interface { p0 }, Landroid/database/Cursor;->getColumnCount()I
    move-result v0
    if-lez v0, :L5
  .line 247
    const-string v0, "name"
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
  .line 248
    const-string/jumbo v1, "type"
    invoke-interface { p0, v1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v1
  .line 249
    const-string v2, "notnull"
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v2
  .line 250
    const-string v3, "pk"
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v3
  .line 251
    const-string v4, "dflt_value"
    invoke-interface { p0, v4 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v4
  :L1
  .line 253
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v5
    if-eqz v5, :L5
  .line 254
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v7
  .line 255
    invoke-interface { p0, v1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v8
  .line 256
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getInt(I)I
    move-result v5
    if-eqz v5, :L2
    const/4 v5, 1
    goto :L3
  :L2
    const/4 v5, 0
  :L3
    move v9, v5
  .line 257
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getInt(I)I
    move-result v10
  .line 258
    invoke-interface { p0, v4 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v11
  .line 259
    new-instance v6, Landroidx/room/util/TableInfo$Column;
    const/4 v12, 2
    invoke-direct/range { v6 .. v12 }, Landroidx/room/util/TableInfo$Column;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V
    invoke-interface { p1, v7, v6 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    goto :L1
  :L5
  .line 265
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object p1
  :L6
    move-exception v0
    move-object p1, v0
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 266
    throw p1
.end method

.method private static readForeignKeyFieldMappings(Landroid/database/Cursor;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/database/Cursor;",
      ")",
      "Ljava/util/List<",
      "Landroidx/room/util/TableInfo$ForeignKeyWithSequence;",
      ">;"
    }
  .end annotation
  .registers 13
  .line 219
    const-string v0, "id"
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
  .line 220
    const-string v1, "seq"
    invoke-interface { p0, v1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v1
  .line 221
    const-string v2, "from"
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v2
  .line 222
    const-string/jumbo v3, "to"
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v3
  .line 223
    invoke-interface { p0 }, Landroid/database/Cursor;->getCount()I
    move-result v4
  .line 224
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
    const/4 v6, 0
  :L0
    if-ge v6, v4, :L1
  .line 226
    invoke-interface { p0, v6 }, Landroid/database/Cursor;->moveToPosition(I)Z
  .line 227
    new-instance v7, Landroidx/room/util/TableInfo$ForeignKeyWithSequence;
  .line 228
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getInt(I)I
    move-result v8
  .line 229
    invoke-interface { p0, v1 }, Landroid/database/Cursor;->getInt(I)I
    move-result v9
  .line 230
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v10
  .line 231
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v11
    invoke-direct { v7, v8, v9, v10, v11 }, Landroidx/room/util/TableInfo$ForeignKeyWithSequence;-><init>(IILjava/lang/String;Ljava/lang/String;)V
  .line 227
    invoke-interface { v5, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v6, v6, 1
    goto :L0
  :L1
  .line 234
    invoke-static { v5 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
    return-object v5
.end method

.method private static readForeignKeys(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/sqlite/db/SupportSQLiteDatabase;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Landroidx/room/util/TableInfo$ForeignKey;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L5 } :L7
  .registers 19
  .line 177
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
  .line 179
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "PRAGMA foreign_key_list(`"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    move-object/from16 v2, p1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "`)"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    move-object/from16 v2, p0
    invoke-interface { v2, v1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v1
  :L0
  .line 181
    const-string v2, "id"
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v2
  .line 182
    const-string v3, "seq"
    invoke-interface { v1, v3 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v3
  .line 183
    const-string v4, "table"
    invoke-interface { v1, v4 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v4
  .line 184
    const-string v5, "on_delete"
    invoke-interface { v1, v5 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v5
  .line 185
    const-string v6, "on_update"
    invoke-interface { v1, v6 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v6
  .line 187
    invoke-static { v1 }, Landroidx/room/util/TableInfo;->readForeignKeyFieldMappings(Landroid/database/Cursor;)Ljava/util/List;
    move-result-object v7
  .line 188
    invoke-interface { v1 }, Landroid/database/Cursor;->getCount()I
    move-result v8
    const/4 v9, 0
  :L1
    if-ge v9, v8, :L6
  .line 190
    invoke-interface { v1, v9 }, Landroid/database/Cursor;->moveToPosition(I)Z
  .line 191
    invoke-interface { v1, v3 }, Landroid/database/Cursor;->getInt(I)I
    move-result v10
    if-eqz v10, :L2
    goto :L5
  :L2
  .line 195
    invoke-interface { v1, v2 }, Landroid/database/Cursor;->getInt(I)I
    move-result v10
  .line 196
    new-instance v15, Ljava/util/ArrayList;
    invoke-direct { v15 }, Ljava/util/ArrayList;-><init>()V
  .line 197
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct { v11 }, Ljava/util/ArrayList;-><init>()V
  .line 198
    invoke-interface { v7 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v12
  :L3
    invoke-interface { v12 }, Ljava/util/Iterator;->hasNext()Z
    move-result v13
    if-eqz v13, :L4
    invoke-interface { v12 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v13
    check-cast v13, Landroidx/room/util/TableInfo$ForeignKeyWithSequence;
  .line 199
    iget v14, v13, Landroidx/room/util/TableInfo$ForeignKeyWithSequence;->mId:I
    if-ne v14, v10, :L3
  .line 200
    iget-object v14, v13, Landroidx/room/util/TableInfo$ForeignKeyWithSequence;->mFrom:Ljava/lang/String;
    invoke-interface { v15, v14 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 201
    iget-object v13, v13, Landroidx/room/util/TableInfo$ForeignKeyWithSequence;->mTo:Ljava/lang/String;
    invoke-interface { v11, v13 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L3
  :L4
    move-object/from16 v16, v11
  .line 204
    new-instance v11, Landroidx/room/util/TableInfo$ForeignKey;
  .line 205
    invoke-interface { v1, v4 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v12
  .line 206
    invoke-interface { v1, v5 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v13
  .line 207
    invoke-interface { v1, v6 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v14
    invoke-direct/range { v11 .. v16 }, Landroidx/room/util/TableInfo$ForeignKey;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
  .line 204
    invoke-interface { v0, v11 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L5
    add-int/lit8 v9, v9, 1
    goto :L1
  :L6
  .line 213
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
    return-object v0
  :L7
    move-exception v0
    invoke-interface { v1 }, Landroid/database/Cursor;->close()V
  .line 214
    throw v0
.end method

.method private static readIndex(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Z)Landroidx/room/util/TableInfo$Index;
  .catchall { :L0 .. :L7 } :L9
  .registers 13
  .line 311
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "PRAGMA index_xinfo(`"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "`)"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p0, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
  :L0
  .line 313
    const-string v0, "seqno"
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
  .line 314
    const-string v1, "cid"
    invoke-interface { p0, v1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v1
  .line 315
    const-string v2, "name"
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v2
  .line 316
    const-string v3, "desc"
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v3
    const/4 v4, -1
    if-eq v0, v4, :L8
    if-eq v1, v4, :L8
    if-eq v2, v4, :L8
    if-ne v3, v4, :L1
    goto :L8
  :L1
  .line 322
    new-instance v4, Ljava/util/TreeMap;
    invoke-direct { v4 }, Ljava/util/TreeMap;-><init>()V
  .line 323
    new-instance v5, Ljava/util/TreeMap;
    invoke-direct { v5 }, Ljava/util/TreeMap;-><init>()V
  :L2
  .line 325
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v6
    if-eqz v6, :L6
  .line 326
    invoke-interface { p0, v1 }, Landroid/database/Cursor;->getInt(I)I
    move-result v6
    if-gez v6, :L3
    goto :L2
  :L3
  .line 331
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getInt(I)I
    move-result v6
  .line 332
    invoke-interface { p0, v2 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v7
  .line 333
    invoke-interface { p0, v3 }, Landroid/database/Cursor;->getInt(I)I
    move-result v8
    if-lez v8, :L4
    const-string v8, "DESC"
    goto :L5
  :L4
    const-string v8, "ASC"
  :L5
  .line 335
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v9
    invoke-virtual { v4, v9, v7 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 336
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-virtual { v5, v6, v8 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L6
  .line 338
    new-instance v0, Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/TreeMap;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
  .line 339
    invoke-virtual { v4 }, Ljava/util/TreeMap;->values()Ljava/util/Collection;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 340
    new-instance v1, Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/TreeMap;->size()I
    move-result v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 341
    invoke-virtual { v5 }, Ljava/util/TreeMap;->values()Ljava/util/Collection;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 342
    new-instance v2, Landroidx/room/util/TableInfo$Index;
    invoke-direct { v2, p1, p2, v0, v1 }, Landroidx/room/util/TableInfo$Index;-><init>(Ljava/lang/String;ZLjava/util/List;Ljava/util/List;)V
  :L7
  .line 344
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object v2
  :L8
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    const/4 p0, 0
    return-object p0
  :L9
    move-exception p1
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 345
    throw p1
.end method

.method private static readIndices(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/sqlite/db/SupportSQLiteDatabase;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Landroidx/room/util/TableInfo$Index;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L6 } :L11
  .catchall { :L7 .. :L8 } :L11
  .registers 10
  .line 275
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "PRAGMA index_list(`"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "`)"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-interface { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p1
  :L0
  .line 277
    const-string v0, "name"
    invoke-interface { p1, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
  .line 278
    const-string v1, "origin"
    invoke-interface { p1, v1 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v1
  .line 279
    const-string/jumbo v2, "unique"
    invoke-interface { p1, v2 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v2
    const/4 v3, 0
    const/4 v4, -1
    if-eq v0, v4, :L10
    if-eq v1, v4, :L10
    if-ne v2, v4, :L1
    goto :L10
  :L1
  .line 284
    new-instance v4, Ljava/util/HashSet;
    invoke-direct { v4 }, Ljava/util/HashSet;-><init>()V
  :L2
  .line 285
    invoke-interface { p1 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v5
    if-eqz v5, :L9
  .line 286
    invoke-interface { p1, v1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v5
  .line 287
    const-string v6, "c"
    invoke-virtual { v6, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L3
    goto :L2
  :L3
  .line 291
    invoke-interface { p1, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v5
  .line 292
    invoke-interface { p1, v2 }, Landroid/database/Cursor;->getInt(I)I
    move-result v6
    const/4 v7, 1
    if-ne v6, v7, :L4
    goto :L5
  :L4
    const/4 v7, 0
  :L5
  .line 293
    invoke-static { p0, v5, v7 }, Landroidx/room/util/TableInfo;->readIndex(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;Z)Landroidx/room/util/TableInfo$Index;
    move-result-object v5
  :L6
    if-nez v5, :L7
  .line 302
    invoke-interface { p1 }, Landroid/database/Cursor;->close()V
    return-object v3
  :L7
  .line 298
    invoke-virtual { v4, v5 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  :L8
    goto :L2
  :L9
  .line 302
    invoke-interface { p1 }, Landroid/database/Cursor;->close()V
    return-object v4
  :L10
    invoke-interface { p1 }, Landroid/database/Cursor;->close()V
    return-object v3
  :L11
    move-exception p0
    invoke-interface { p1 }, Landroid/database/Cursor;->close()V
  .line 303
    throw p0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 121
    instance-of v1, p1, Landroidx/room/util/TableInfo;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 123
    check-cast p1, Landroidx/room/util/TableInfo;
  .line 125
    iget-object v1, p0, Landroidx/room/util/TableInfo;->name:Ljava/lang/String;
    if-eqz v1, :L2
    iget-object v3, p1, Landroidx/room/util/TableInfo;->name:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    goto :L3
  :L2
    iget-object v1, p1, Landroidx/room/util/TableInfo;->name:Ljava/lang/String;
    if-eqz v1, :L4
  :L3
    return v2
  :L4
  .line 126
    iget-object v1, p0, Landroidx/room/util/TableInfo;->columns:Ljava/util/Map;
    if-eqz v1, :L5
    iget-object v3, p1, Landroidx/room/util/TableInfo;->columns:Ljava/util/Map;
    invoke-virtual { v1, v3 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L7
    goto :L6
  :L5
    iget-object v1, p1, Landroidx/room/util/TableInfo;->columns:Ljava/util/Map;
    if-eqz v1, :L7
  :L6
    return v2
  :L7
  .line 129
    iget-object v1, p0, Landroidx/room/util/TableInfo;->foreignKeys:Ljava/util/Set;
    if-eqz v1, :L8
    iget-object v3, p1, Landroidx/room/util/TableInfo;->foreignKeys:Ljava/util/Set;
    invoke-virtual { v1, v3 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L10
    goto :L9
  :L8
    iget-object v1, p1, Landroidx/room/util/TableInfo;->foreignKeys:Ljava/util/Set;
    if-eqz v1, :L10
  :L9
    return v2
  :L10
  .line 133
    iget-object v1, p0, Landroidx/room/util/TableInfo;->indices:Ljava/util/Set;
    if-eqz v1, :L12
    iget-object p1, p1, Landroidx/room/util/TableInfo;->indices:Ljava/util/Set;
    if-nez p1, :L11
    goto :L12
  :L11
  .line 138
    invoke-virtual { v1, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L12
    return v0
.end method

.method public hashCode()I
  .registers 4
  .line 143
    iget-object v0, p0, Landroidx/room/util/TableInfo;->name:Ljava/lang/String;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    goto :L1
  :L0
    move v0, v1
  :L1
    mul-int/lit8 v0, v0, 31
  .line 144
    iget-object v2, p0, Landroidx/room/util/TableInfo;->columns:Ljava/util/Map;
    if-eqz v2, :L2
    invoke-virtual { v2 }, Ljava/lang/Object;->hashCode()I
    move-result v2
    goto :L3
  :L2
    move v2, v1
  :L3
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 145
    iget-object v2, p0, Landroidx/room/util/TableInfo;->foreignKeys:Ljava/util/Set;
    if-eqz v2, :L4
    invoke-virtual { v2 }, Ljava/lang/Object;->hashCode()I
    move-result v1
  :L4
    add-int/2addr v0, v1
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 152
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "TableInfo{name='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Landroidx/room/util/TableInfo;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', columns="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/TableInfo;->columns:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", foreignKeys="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/TableInfo;->foreignKeys:Ljava/util/Set;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", indices="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/TableInfo;->indices:Ljava/util/Set;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
