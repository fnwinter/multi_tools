.class public final Landroidx/room/util/FtsTableInfo;
.super Ljava/lang/Object;
.source "FtsTableInfo.java"

.field private final static FTS_OPTIONS:[Ljava/lang/String;

.field public final columns:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public final name:Ljava/lang/String;

.field public final options:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 3
    const/16 v0, 9
  .line 40
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string/jumbo v2, "tokenize="
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "compress="
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "content="
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "languageid="
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "matchinfo="
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "notindexed="
    aput-object v2, v0, v1
    const/4 v1, 6
    const-string v2, "order="
    aput-object v2, v0, v1
    const/4 v1, 7
    const-string v2, "prefix="
    aput-object v2, v0, v1
    const/16 v1, 8
    const-string/jumbo v2, "uncompress="
    aput-object v2, v0, v1
    sput-object v0, Landroidx/room/util/FtsTableInfo;->FTS_OPTIONS:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 67
    iput-object p1, p0, Landroidx/room/util/FtsTableInfo;->name:Ljava/lang/String;
  .line 68
    iput-object p2, p0, Landroidx/room/util/FtsTableInfo;->columns:Ljava/util/Set;
  .line 69
    invoke-static { p3 }, Landroidx/room/util/FtsTableInfo;->parseOptions(Ljava/lang/String;)Ljava/util/Set;
    move-result-object p1
    iput-object p1, p0, Landroidx/room/util/FtsTableInfo;->options:Ljava/util/Set;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    iput-object p1, p0, Landroidx/room/util/FtsTableInfo;->name:Ljava/lang/String;
  .line 62
    iput-object p2, p0, Landroidx/room/util/FtsTableInfo;->columns:Ljava/util/Set;
  .line 63
    iput-object p3, p0, Landroidx/room/util/FtsTableInfo;->options:Ljava/util/Set;
    return-void
.end method

.method static parseOptions(Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 9
  .line 131
    invoke-virtual { p0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 132
    new-instance p0, Ljava/util/HashSet;
    invoke-direct { p0 }, Ljava/util/HashSet;-><init>()V
    return-object p0
  :L0
    const/16 v0, 40
  .line 137
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v0
    add-int/lit8 v0, v0, 1
    const/16 v1, 41
  .line 138
    invoke-virtual { p0, v1 }, Ljava/lang/String;->lastIndexOf(I)I
    move-result v1
  .line 136
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
  .line 144
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 145
    new-instance v1, Ljava/util/ArrayDeque;
    invoke-direct { v1 }, Ljava/util/ArrayDeque;-><init>()V
    const/4 v2, 0
    const/4 v3, -1
    move v4, v2
  :L1
  .line 147
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v5
    if-ge v4, v5, :L8
  .line 148
    invoke-virtual { p0, v4 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    const/16 v6, 34
    if-eq v5, v6, :L5
    const/16 v6, 39
    if-eq v5, v6, :L5
    const/16 v6, 44
    if-eq v5, v6, :L4
    const/16 v6, 91
    if-eq v5, v6, :L3
    const/16 v7, 93
    if-eq v5, v7, :L2
    const/16 v6, 96
    if-eq v5, v6, :L5
    goto :L7
  :L2
  .line 165
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->isEmpty()Z
    move-result v5
    if-nez v5, :L7
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Character;
    invoke-virtual { v5 }, Ljava/lang/Character;->charValue()C
    move-result v5
    if-ne v5, v6, :L7
  .line 166
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;
    goto :L7
  :L3
  .line 160
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->isEmpty()Z
    move-result v6
    if-eqz v6, :L7
  .line 161
    invoke-static { v5 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V
    goto :L7
  :L4
  .line 170
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->isEmpty()Z
    move-result v5
    if-eqz v5, :L7
    add-int/lit8 v3, v3, 1
  .line 171
    invoke-virtual { p0, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move v3, v4
    goto :L7
  :L5
  .line 153
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->isEmpty()Z
    move-result v6
    if-eqz v6, :L6
  .line 154
    invoke-static { v5 }, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;
    move-result-object v5
    invoke-virtual { v1, v5 }, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V
    goto :L7
  :L6
  .line 155
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/Character;
    invoke-virtual { v6 }, Ljava/lang/Character;->charValue()C
    move-result v6
    if-ne v6, v5, :L7
  .line 156
    invoke-virtual { v1 }, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;
  :L7
    add-int/lit8 v4, v4, 1
    goto :L1
  :L8
    add-int/lit8 v3, v3, 1
  .line 177
    invoke-virtual { p0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    invoke-interface { v0, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 180
    new-instance p0, Ljava/util/HashSet;
    invoke-direct { p0 }, Ljava/util/HashSet;-><init>()V
  .line 181
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L9
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L12
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 182
    sget-object v3, Landroidx/room/util/FtsTableInfo;->FTS_OPTIONS:[Ljava/lang/String;
    array-length v4, v3
    move v5, v2
  :L10
    if-ge v5, v4, :L9
    aget-object v6, v3, v5
  .line 183
    invoke-virtual { v1, v6 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :L11
  .line 184
    invoke-virtual { p0, v1 }, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
  :L11
    add-int/lit8 v5, v5, 1
    goto :L10
  :L12
    return-object p0
.end method

.method public static read(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Landroidx/room/util/FtsTableInfo;
  .registers 4
  .line 80
    invoke-static { p0, p1 }, Landroidx/room/util/FtsTableInfo;->readColumns(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
    move-result-object v0
  .line 81
    invoke-static { p0, p1 }, Landroidx/room/util/FtsTableInfo;->readOptions(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
    move-result-object p0
  .line 83
    new-instance v1, Landroidx/room/util/FtsTableInfo;
    invoke-direct { v1, p1, v0, p0 }, Landroidx/room/util/FtsTableInfo;-><init>(Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V
    return-object v1
.end method

.method private static readColumns(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/sqlite/db/SupportSQLiteDatabase;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .registers 4
  .line 88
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
    invoke-interface { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
  .line 89
    new-instance p1, Ljava/util/HashSet;
    invoke-direct { p1 }, Ljava/util/HashSet;-><init>()V
  :L0
  .line 91
    invoke-interface { p0 }, Landroid/database/Cursor;->getColumnCount()I
    move-result v0
    if-lez v0, :L3
  .line 92
    const-string v0, "name"
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I
    move-result v0
  :L1
  .line 93
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToNext()Z
    move-result v1
    if-eqz v1, :L3
  .line 94
    invoke-interface { p0, v0 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-interface { p1, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L2
    goto :L1
  :L3
  .line 98
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
    return-object p1
  :L4
    move-exception p1
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 99
    throw p1
.end method

.method private static readOptions(Landroidx/sqlite/db/SupportSQLiteDatabase;Ljava/lang/String;)Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/sqlite/db/SupportSQLiteDatabase;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .registers 4
  .line 106
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "SELECT * FROM sqlite_master WHERE `name` = '"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "'"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-interface { p0, p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->query(Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object p0
  :L0
  .line 109
    invoke-interface { p0 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result p1
    if-eqz p1, :L2
  .line 110
    const-string p1, "sql"
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result p1
    invoke-interface { p0, p1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p1
  :L1
    goto :L3
  :L2
  .line 109
    const-string p1, ""
  :L3
  .line 113
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 115
    invoke-static { p1 }, Landroidx/room/util/FtsTableInfo;->parseOptions(Ljava/lang/String;)Ljava/util/Set;
    move-result-object p0
    return-object p0
  :L4
    move-exception p1
  .line 113
    invoke-interface { p0 }, Landroid/database/Cursor;->close()V
  .line 114
    throw p1
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 195
    instance-of v1, p1, Landroidx/room/util/FtsTableInfo;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 197
    check-cast p1, Landroidx/room/util/FtsTableInfo;
  .line 199
    iget-object v1, p0, Landroidx/room/util/FtsTableInfo;->name:Ljava/lang/String;
    if-eqz v1, :L2
    iget-object v3, p1, Landroidx/room/util/FtsTableInfo;->name:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    goto :L3
  :L2
    iget-object v1, p1, Landroidx/room/util/FtsTableInfo;->name:Ljava/lang/String;
    if-eqz v1, :L4
  :L3
    return v2
  :L4
  .line 200
    iget-object v1, p0, Landroidx/room/util/FtsTableInfo;->columns:Ljava/util/Set;
    if-eqz v1, :L5
    iget-object v3, p1, Landroidx/room/util/FtsTableInfo;->columns:Ljava/util/Set;
    invoke-virtual { v1, v3 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L7
    goto :L6
  :L5
    iget-object v1, p1, Landroidx/room/util/FtsTableInfo;->columns:Ljava/util/Set;
    if-eqz v1, :L7
  :L6
    return v2
  :L7
  .line 201
    iget-object v1, p0, Landroidx/room/util/FtsTableInfo;->options:Ljava/util/Set;
    iget-object p1, p1, Landroidx/room/util/FtsTableInfo;->options:Ljava/util/Set;
    if-eqz v1, :L8
    invoke-virtual { v1, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L8
    if-nez p1, :L9
    return v0
  :L9
    return v2
.end method

.method public hashCode()I
  .registers 4
  .line 206
    iget-object v0, p0, Landroidx/room/util/FtsTableInfo;->name:Ljava/lang/String;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    goto :L1
  :L0
    move v0, v1
  :L1
    mul-int/lit8 v0, v0, 31
  .line 207
    iget-object v2, p0, Landroidx/room/util/FtsTableInfo;->columns:Ljava/util/Set;
    if-eqz v2, :L2
    invoke-virtual { v2 }, Ljava/lang/Object;->hashCode()I
    move-result v2
    goto :L3
  :L2
    move v2, v1
  :L3
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 208
    iget-object v2, p0, Landroidx/room/util/FtsTableInfo;->options:Ljava/util/Set;
    if-eqz v2, :L4
    invoke-virtual { v2 }, Ljava/lang/Object;->hashCode()I
    move-result v1
  :L4
    add-int/2addr v0, v1
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 214
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "FtsTableInfo{name='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Landroidx/room/util/FtsTableInfo;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', columns="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/FtsTableInfo;->columns:Ljava/util/Set;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", options="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/util/FtsTableInfo;->options:Ljava/util/Set;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
