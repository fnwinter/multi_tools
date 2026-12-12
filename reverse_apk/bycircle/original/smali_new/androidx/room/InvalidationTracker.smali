.class public Landroidx/room/InvalidationTracker;
.super Ljava/lang/Object;
.source "InvalidationTracker.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/InvalidationTracker$WeakObserver;,
    Landroidx/room/InvalidationTracker$ObservedTableTracker;,
    Landroidx/room/InvalidationTracker$Observer;,
    Landroidx/room/InvalidationTracker$ObserverWrapper;
  }
.end annotation

.field private final static CREATE_TRACKING_TABLE_SQL:Ljava/lang/String; = "CREATE TEMP TABLE room_table_modification_log(table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)"

.field private final static INVALIDATED_COLUMN_NAME:Ljava/lang/String; = "invalidated"

.field final static RESET_UPDATED_TABLES_SQL:Ljava/lang/String; = "UPDATE room_table_modification_log SET invalidated = 0 WHERE invalidated = 1 "

.field final static SELECT_UPDATED_TABLES_SQL:Ljava/lang/String; = "SELECT * FROM room_table_modification_log WHERE invalidated = 1;"

.field private final static TABLE_ID_COLUMN_NAME:Ljava/lang/String; = "table_id"

.field private final static TRIGGERS:[Ljava/lang/String;

.field private final static UPDATE_TABLE_NAME:Ljava/lang/String; = "room_table_modification_log"

.field mAutoCloser:Landroidx/room/AutoCloser;

.field volatile mCleanupStatement:Landroidx/sqlite/db/SupportSQLiteStatement;

.field final mDatabase:Landroidx/room/RoomDatabase;

.field private volatile mInitialized:Z

.field private final mInvalidationLiveDataContainer:Landroidx/room/InvalidationLiveDataContainer;

.field private mMultiInstanceInvalidationClient:Landroidx/room/MultiInstanceInvalidationClient;

.field private final mObservedTableTracker:Landroidx/room/InvalidationTracker$ObservedTableTracker;

.field final mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/arch/core/internal/SafeIterableMap<",
      "Landroidx/room/InvalidationTracker$Observer;",
      "Landroidx/room/InvalidationTracker$ObserverWrapper;",
      ">;"
    }
  .end annotation
.end field

.field mPendingRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;

.field mRefreshRunnable:Ljava/lang/Runnable;

.field private final mSyncTriggersLock:Ljava/lang/Object;

.field final mTableIdLookup:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field final mTableNames:[Ljava/lang/String;

.field private mViewTables:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 3
  .line 67
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "UPDATE"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "DELETE"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "INSERT"
    aput-object v2, v0, v1
    sput-object v0, Landroidx/room/InvalidationTracker;->TRIGGERS:[Ljava/lang/String;
    return-void
.end method

.method public varargs constructor <init>(Landroidx/room/RoomDatabase;Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/room/RoomDatabase;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;>;[",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 8
  .line 140
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 94
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
  .line 100
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mPendingRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;
  .line 102
    iput-boolean v1, p0, Landroidx/room/InvalidationTracker;->mInitialized:Z
  .line 112
    new-instance v0, Landroidx/arch/core/internal/SafeIterableMap;
    invoke-direct { v0 }, Landroidx/arch/core/internal/SafeIterableMap;-><init>()V
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
  .line 118
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mSyncTriggersLock:Ljava/lang/Object;
  .line 403
    new-instance v0, Landroidx/room/InvalidationTracker$1;
    invoke-direct { v0, p0 }, Landroidx/room/InvalidationTracker$1;-><init>(Landroidx/room/InvalidationTracker;)V
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mRefreshRunnable:Ljava/lang/Runnable;
  .line 141
    iput-object p1, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
  .line 142
    new-instance v0, Landroidx/room/InvalidationTracker$ObservedTableTracker;
    array-length v2, p4
    invoke-direct { v0, v2 }, Landroidx/room/InvalidationTracker$ObservedTableTracker;-><init>(I)V
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mObservedTableTracker:Landroidx/room/InvalidationTracker$ObservedTableTracker;
  .line 143
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mTableIdLookup:Ljava/util/HashMap;
  .line 144
    iput-object p3, p0, Landroidx/room/InvalidationTracker;->mViewTables:Ljava/util/Map;
  .line 145
    new-instance p3, Landroidx/room/InvalidationLiveDataContainer;
    invoke-direct { p3, p1 }, Landroidx/room/InvalidationLiveDataContainer;-><init>(Landroidx/room/RoomDatabase;)V
    iput-object p3, p0, Landroidx/room/InvalidationTracker;->mInvalidationLiveDataContainer:Landroidx/room/InvalidationLiveDataContainer;
  .line 146
    array-length p1, p4
  .line 147
    new-array p3, p1, [Ljava/lang/String;
    iput-object p3, p0, Landroidx/room/InvalidationTracker;->mTableNames:[Ljava/lang/String;
  :L0
    if-ge v1, p1, :L3
  .line 149
    aget-object p3, p4, v1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { p3, v0 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p3
  .line 150
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mTableIdLookup:Ljava/util/HashMap;
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, p3, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 151
    aget-object v0, p4, v1
    invoke-interface { p2, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    if-eqz v0, :L1
  .line 153
    iget-object p3, p0, Landroidx/room/InvalidationTracker;->mTableNames:[Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { v0, v2 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    aput-object v0, p3, v1
    goto :L2
  :L1
  .line 155
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mTableNames:[Ljava/lang/String;
    aput-object p3, v0, v1
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
  .line 160
    invoke-interface { p2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L5
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/util/Map$Entry;
  .line 161
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/lang/String;
    sget-object p4, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { p3, p4 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p3
  .line 162
    iget-object p4, p0, Landroidx/room/InvalidationTracker;->mTableIdLookup:Ljava/util/HashMap;
    invoke-virtual { p4, p3 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result p4
    if-eqz p4, :L4
  .line 163
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
    sget-object p4, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { p2, p4 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p2
  .line 164
    iget-object p4, p0, Landroidx/room/InvalidationTracker;->mTableIdLookup:Ljava/util/HashMap;
    invoke-virtual { p4, p3 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/lang/Integer;
    invoke-virtual { p4, p2, p3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L4
  :L5
    return-void
.end method

.method public varargs constructor <init>(Landroidx/room/RoomDatabase;[Ljava/lang/String;)V
  .registers 5
  .line 128
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    invoke-static { }, Ljava/util/Collections;->emptyMap()Ljava/util/Map;
    move-result-object v1
    invoke-direct { p0, p1, v0, v1, p2 }, Landroidx/room/InvalidationTracker;-><init>(Landroidx/room/RoomDatabase;Ljava/util/Map;Ljava/util/Map;[Ljava/lang/String;)V
    return-void
.end method

.method private static appendTriggerName(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 230
    const-string v0, "`"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, "room_table_modification_trigger_"
  .line 231
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
  .line 232
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "_"
  .line 233
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
  .line 234
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
  .line 235
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    return-void
.end method

.method private static beginTransactionInternal(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .registers 2
  .line 344
    invoke-interface { p0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->isWriteAheadLoggingEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 345
    invoke-interface { p0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->beginTransactionNonExclusive()V
    return-void
  :L0
  .line 347
    invoke-interface { p0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->beginTransaction()V
    return-void
.end method

.method private resolveViews([Ljava/lang/String;)[Ljava/lang/String;
  .registers 8
  .line 330
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
  .line 331
    array-length v1, p1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L3
    aget-object v3, p1, v2
  .line 332
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { v3, v4 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v4
  .line 333
    iget-object v5, p0, Landroidx/room/InvalidationTracker;->mViewTables:Ljava/util/Map;
    invoke-interface { v5, v4 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L1
  .line 334
    iget-object v3, p0, Landroidx/room/InvalidationTracker;->mViewTables:Ljava/util/Map;
    invoke-interface { v3, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Collection;
    invoke-interface { v0, v3 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    goto :L2
  :L1
  .line 336
    invoke-interface { v0, v3 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 339
    invoke-interface { v0 }, Ljava/util/Set;->size()I
    move-result p1
    new-array p1, p1, [Ljava/lang/String;
    invoke-interface { v0, p1 }, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/String;
    return-object p1
.end method

.method private startTrackingTable(Landroidx/sqlite/db/SupportSQLiteDatabase;I)V
  .registers 12
  .line 250
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "INSERT OR IGNORE INTO room_table_modification_log VALUES("
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", 0)"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 252
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mTableNames:[Ljava/lang/String;
    aget-object v0, v0, p2
  .line 253
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
  .line 254
    sget-object v2, Landroidx/room/InvalidationTracker;->TRIGGERS:[Ljava/lang/String;
    array-length v3, v2
    const/4 v4, 0
    move v5, v4
  :L0
    if-ge v5, v3, :L1
    aget-object v6, v2, v5
  .line 255
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 256
    const-string v7, "CREATE TEMP TRIGGER IF NOT EXISTS "
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 257
    invoke-static { v1, v0, v6 }, Landroidx/room/InvalidationTracker;->appendTriggerName(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 258
    const-string v7, " AFTER "
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
  .line 259
    invoke-virtual { v7, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " ON `"
  .line 260
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
  .line 261
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "` BEGIN UPDATE "
  .line 262
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "room_table_modification_log"
  .line 263
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " SET "
  .line 264
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "invalidated"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v8, " = 1"
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v8, " WHERE "
  .line 265
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v8, "table_id"
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v8, " = "
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v8, " AND "
  .line 266
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, " = 0"
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "; END"
  .line 267
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 268
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-interface { p1, v6 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
    add-int/lit8 v5, v5, 1
    goto :L0
  :L1
    return-void
.end method

.method private stopTrackingTable(Landroidx/sqlite/db/SupportSQLiteDatabase;I)V
  .registers 10
  .line 239
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mTableNames:[Ljava/lang/String;
    aget-object p2, v0, p2
  .line 240
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 241
    sget-object v1, Landroidx/room/InvalidationTracker;->TRIGGERS:[Ljava/lang/String;
    array-length v2, v1
    const/4 v3, 0
    move v4, v3
  :L0
    if-ge v4, v2, :L1
    aget-object v5, v1, v4
  .line 242
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 243
    const-string v6, "DROP TRIGGER IF EXISTS "
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 244
    invoke-static { v0, p2, v5 }, Landroidx/room/InvalidationTracker;->appendTriggerName(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
  .line 245
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-interface { p1, v5 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
    return-void
.end method

.method private validateAndResolveTableNames([Ljava/lang/String;)[Ljava/lang/String;
  .registers 7
  .line 314
    invoke-direct { p0, p1 }, Landroidx/room/InvalidationTracker;->resolveViews([Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 315
    array-length v0, p1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
    aget-object v2, p1, v1
  .line 316
    iget-object v3, p0, Landroidx/room/InvalidationTracker;->mTableIdLookup:Ljava/util/HashMap;
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { v2, v4 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 317
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "There is no table with name "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    return-object p1
.end method

.method public addObserver(Landroidx/room/InvalidationTracker$Observer;)V
  .catchall { :L3 .. :L4 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 9
  .line 292
    iget-object v0, p1, Landroidx/room/InvalidationTracker$Observer;->mTables:[Ljava/lang/String;
    invoke-direct { p0, v0 }, Landroidx/room/InvalidationTracker;->resolveViews([Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
  .line 293
    array-length v1, v0
    new-array v1, v1, [I
  .line 294
    array-length v2, v0
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L2
  .line 297
    iget-object v4, p0, Landroidx/room/InvalidationTracker;->mTableIdLookup:Ljava/util/HashMap;
    aget-object v5, v0, v3
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;
    invoke-virtual { v5, v6 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Integer;
    if-eqz v4, :L1
  .line 301
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    aput v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 299
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "There is no table with name "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    aget-object v0, v0, v3
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 303
    new-instance v2, Landroidx/room/InvalidationTracker$ObserverWrapper;
    invoke-direct { v2, p1, v1, v0 }, Landroidx/room/InvalidationTracker$ObserverWrapper;-><init>(Landroidx/room/InvalidationTracker$Observer;[I[Ljava/lang/String;)V
  .line 305
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    monitor-enter v0
  :L3
  .line 306
    iget-object v3, p0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    invoke-virtual { v3, p1, v2 }, Landroidx/arch/core/internal/SafeIterableMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/room/InvalidationTracker$ObserverWrapper;
  .line 307
    monitor-exit v0
  :L4
    if-nez p1, :L5
  .line 308
    iget-object p1, p0, Landroidx/room/InvalidationTracker;->mObservedTableTracker:Landroidx/room/InvalidationTracker$ObservedTableTracker;
    invoke-virtual { p1, v1 }, Landroidx/room/InvalidationTracker$ObservedTableTracker;->onAdded([I)Z
    move-result p1
    if-eqz p1, :L5
  .line 309
    invoke-virtual { p0 }, Landroidx/room/InvalidationTracker;->syncTriggers()V
  :L5
    return-void
  :L6
    move-exception p1
  :L7
  .line 307
    monitor-exit v0
  :L8
    throw p1
.end method

.method public addWeakObserver(Landroidx/room/InvalidationTracker$Observer;)V
  .registers 3
  .line 363
    new-instance v0, Landroidx/room/InvalidationTracker$WeakObserver;
    invoke-direct { v0, p0, p1 }, Landroidx/room/InvalidationTracker$WeakObserver;-><init>(Landroidx/room/InvalidationTracker;Landroidx/room/InvalidationTracker$Observer;)V
    invoke-virtual { p0, v0 }, Landroidx/room/InvalidationTracker;->addObserver(Landroidx/room/InvalidationTracker$Observer;)V
    return-void
.end method

.method public createLiveData([Ljava/lang/String;Ljava/util/concurrent/Callable;)Landroidx/lifecycle/LiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Ljava/lang/String;",
      "Ljava/util/concurrent/Callable<",
      "TT;>;)",
      "Landroidx/lifecycle/LiveData<",
      "TT;>;"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 614
    invoke-virtual { p0, p1, v0, p2 }, Landroidx/room/InvalidationTracker;->createLiveData([Ljava/lang/String;ZLjava/util/concurrent/Callable;)Landroidx/lifecycle/LiveData;
    move-result-object p1
    return-object p1
.end method

.method public createLiveData([Ljava/lang/String;ZLjava/util/concurrent/Callable;)Landroidx/lifecycle/LiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([",
      "Ljava/lang/String;",
      "Z",
      "Ljava/util/concurrent/Callable<",
      "TT;>;)",
      "Landroidx/lifecycle/LiveData<",
      "TT;>;"
    }
  .end annotation
  .registers 5
  .line 635
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mInvalidationLiveDataContainer:Landroidx/room/InvalidationLiveDataContainer;
  .line 636
    invoke-direct { p0, p1 }, Landroidx/room/InvalidationTracker;->validateAndResolveTableNames([Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
  .line 635
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/room/InvalidationLiveDataContainer;->create([Ljava/lang/String;ZLjava/util/concurrent/Callable;)Landroidx/lifecycle/LiveData;
    move-result-object p1
    return-object p1
.end method

.method ensureInitialization()Z
  .registers 4
  .line 389
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->isOpen()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 392
    iget-boolean v0, p0, Landroidx/room/InvalidationTracker;->mInitialized:Z
    if-nez v0, :L1
  .line 394
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
  :L1
  .line 396
    iget-boolean v0, p0, Landroidx/room/InvalidationTracker;->mInitialized:Z
    if-nez v0, :L2
  .line 397
    const-string v0, "ROOM"
    const-string v2, "database is not initialized even though it is open"
    invoke-static { v0, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v1
  :L2
    const/4 v0, 1
    return v0
.end method

.method internalInit(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 192
    monitor-enter p0
  :L0
  .line 193
    iget-boolean v0, p0, Landroidx/room/InvalidationTracker;->mInitialized:Z
    if-eqz v0, :L1
  .line 194
    const-string p1, "ROOM"
    const-string v0, "Invalidation tracker is initialized twice :/."
    invoke-static { p1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 195
    monitor-exit p0
    return-void
  :L1
  .line 200
    const-string v0, "PRAGMA temp_store = MEMORY;"
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 201
    const-string v0, "PRAGMA recursive_triggers='ON';"
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 202
    const-string v0, "CREATE TEMP TABLE room_table_modification_log(table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)"
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->execSQL(Ljava/lang/String;)V
  .line 203
    invoke-virtual { p0, p1 }, Landroidx/room/InvalidationTracker;->syncTriggers(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .line 204
    const-string v0, "UPDATE room_table_modification_log SET invalidated = 0 WHERE invalidated = 1 "
    invoke-interface { p1, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object p1
    iput-object p1, p0, Landroidx/room/InvalidationTracker;->mCleanupStatement:Landroidx/sqlite/db/SupportSQLiteStatement;
    const/4 p1, 1
  .line 205
    iput-boolean p1, p0, Landroidx/room/InvalidationTracker;->mInitialized:Z
  .line 206
    monitor-exit p0
    return-void
  :L2
    move-exception p1
    monitor-exit p0
  :L3
    throw p1
.end method

.method public varargs notifyObserversByTableNames([Ljava/lang/String;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 6
  .line 527
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    monitor-enter v0
  :L0
  .line 528
    iget-object v1, p0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    invoke-virtual { v1 }, Landroidx/arch/core/internal/SafeIterableMap;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 529
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/room/InvalidationTracker$Observer;
    invoke-virtual { v3 }, Landroidx/room/InvalidationTracker$Observer;->isRemote()Z
    move-result v3
    if-nez v3, :L1
  .line 530
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/room/InvalidationTracker$ObserverWrapper;
    invoke-virtual { v2, p1 }, Landroidx/room/InvalidationTracker$ObserverWrapper;->notifyByTableNames([Ljava/lang/String;)V
    goto :L1
  :L2
  .line 533
    monitor-exit v0
    return-void
  :L3
    move-exception p1
    monitor-exit v0
  :L4
    throw p1
.end method

.method onAutoCloseCallback()V
  .catchall { :L0 .. :L2 } :L1
  .registers 2
  .line 210
    monitor-enter p0
    const/4 v0, 0
  :L0
  .line 211
    iput-boolean v0, p0, Landroidx/room/InvalidationTracker;->mInitialized:Z
  .line 212
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mObservedTableTracker:Landroidx/room/InvalidationTracker$ObservedTableTracker;
    invoke-virtual { v0 }, Landroidx/room/InvalidationTracker$ObservedTableTracker;->resetTriggerState()V
  .line 213
    monitor-exit p0
    return-void
  :L1
    move-exception v0
    monitor-exit p0
  :L2
    throw v0
.end method

.method public refreshVersionsAsync()V
  .registers 4
  .line 487
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mPendingRefresh:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z
    move-result v0
    if-eqz v0, :L1
  .line 488
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L0
  .line 493
    invoke-virtual { v0 }, Landroidx/room/AutoCloser;->incrementCountAndEnsureDbIsOpen()Landroidx/sqlite/db/SupportSQLiteDatabase;
  :L0
  .line 495
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->getQueryExecutor()Ljava/util/concurrent/Executor;
    move-result-object v0
    iget-object v1, p0, Landroidx/room/InvalidationTracker;->mRefreshRunnable:Ljava/lang/Runnable;
    invoke-interface { v0, v1 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
  :L1
    return-void
.end method

.method public refreshVersionsSync()V
  .registers 2
  .line 507
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
    if-eqz v0, :L0
  .line 509
    invoke-virtual { v0 }, Landroidx/room/AutoCloser;->incrementCountAndEnsureDbIsOpen()Landroidx/sqlite/db/SupportSQLiteDatabase;
  :L0
  .line 511
    invoke-virtual { p0 }, Landroidx/room/InvalidationTracker;->syncTriggers()V
  .line 512
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mRefreshRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method

.method public removeObserver(Landroidx/room/InvalidationTracker$Observer;)V
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 4
  .line 379
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    monitor-enter v0
  :L0
  .line 380
    iget-object v1, p0, Landroidx/room/InvalidationTracker;->mObserverMap:Landroidx/arch/core/internal/SafeIterableMap;
    invoke-virtual { v1, p1 }, Landroidx/arch/core/internal/SafeIterableMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/room/InvalidationTracker$ObserverWrapper;
  .line 381
    monitor-exit v0
  :L1
    if-eqz p1, :L2
  .line 382
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mObservedTableTracker:Landroidx/room/InvalidationTracker$ObservedTableTracker;
    iget-object p1, p1, Landroidx/room/InvalidationTracker$ObserverWrapper;->mTableIds:[I
    invoke-virtual { v0, p1 }, Landroidx/room/InvalidationTracker$ObservedTableTracker;->onRemoved([I)Z
    move-result p1
    if-eqz p1, :L2
  .line 383
    invoke-virtual { p0 }, Landroidx/room/InvalidationTracker;->syncTriggers()V
  :L2
    return-void
  :L3
    move-exception p1
  :L4
  .line 381
    monitor-exit v0
  :L5
    throw p1
.end method

.method setAutoCloser(Landroidx/room/AutoCloser;)V
  .registers 3
  .line 182
    iput-object p1, p0, Landroidx/room/InvalidationTracker;->mAutoCloser:Landroidx/room/AutoCloser;
  .line 183
    new-instance v0, Landroidx/room/InvalidationTracker$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Landroidx/room/InvalidationTracker$$ExternalSyntheticLambda0;-><init>(Landroidx/room/InvalidationTracker;)V
    invoke-virtual { p1, v0 }, Landroidx/room/AutoCloser;->setAutoCloseCallback(Ljava/lang/Runnable;)V
    return-void
.end method

.method startMultiInstanceInvalidation(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V
  .registers 10
  .line 217
    new-instance v0, Landroidx/room/MultiInstanceInvalidationClient;
    iget-object v1, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
  .line 218
    invoke-virtual { v1 }, Landroidx/room/RoomDatabase;->getQueryExecutor()Ljava/util/concurrent/Executor;
    move-result-object v5
    move-object v4, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    invoke-direct/range { v0 .. v5 }, Landroidx/room/MultiInstanceInvalidationClient;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;Landroidx/room/InvalidationTracker;Ljava/util/concurrent/Executor;)V
    iput-object v0, v4, Landroidx/room/InvalidationTracker;->mMultiInstanceInvalidationClient:Landroidx/room/MultiInstanceInvalidationClient;
    return-void
.end method

.method stopMultiInstanceInvalidation()V
  .registers 2
  .line 222
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mMultiInstanceInvalidationClient:Landroidx/room/MultiInstanceInvalidationClient;
    if-eqz v0, :L0
  .line 223
    invoke-virtual { v0 }, Landroidx/room/MultiInstanceInvalidationClient;->stop()V
    const/4 v0, 0
  .line 224
    iput-object v0, p0, Landroidx/room/InvalidationTracker;->mMultiInstanceInvalidationClient:Landroidx/room/MultiInstanceInvalidationClient;
  :L0
    return-void
.end method

.method syncTriggers()V
  .registers 2
  .line 590
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->isOpen()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 593
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->getOpenHelper()Landroidx/sqlite/db/SupportSQLiteOpenHelper;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/sqlite/db/SupportSQLiteOpenHelper;->getWritableDatabase()Landroidx/sqlite/db/SupportSQLiteDatabase;
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroidx/room/InvalidationTracker;->syncTriggers(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
    return-void
.end method

.method syncTriggers(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  .catch Ljava/lang/IllegalStateException; { :L0 .. :L1 } :L20
  .catch Landroid/database/sqlite/SQLiteException; { :L0 .. :L1 } :L19
  .catchall { :L1 .. :L2 } :L17
  .catchall { :L2 .. :L3 } :L15
  .catch Ljava/lang/IllegalStateException; { :L3 .. :L4 } :L20
  .catch Landroid/database/sqlite/SQLiteException; { :L3 .. :L4 } :L19
  .catchall { :L5 .. :L6 } :L15
  .catchall { :L8 .. :L13 } :L14
  .catchall { :L13 .. :L16 } :L15
  .catchall { :L16 .. :L17 } :L17
  .catch Ljava/lang/IllegalStateException; { :L18 .. :L19 } :L20
  .catch Landroid/database/sqlite/SQLiteException; { :L18 .. :L19 } :L19
  .registers 9
  .line 537
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->inTransaction()Z
    move-result v0
    if-eqz v0, :L0
    goto :L22
  :L0
  .line 542
    iget-object v0, p0, Landroidx/room/InvalidationTracker;->mDatabase:Landroidx/room/RoomDatabase;
    invoke-virtual { v0 }, Landroidx/room/RoomDatabase;->getCloseLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
  .line 543
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L1
  .line 548
    iget-object v1, p0, Landroidx/room/InvalidationTracker;->mSyncTriggersLock:Ljava/lang/Object;
    monitor-enter v1
  :L2
  .line 549
    iget-object v2, p0, Landroidx/room/InvalidationTracker;->mObservedTableTracker:Landroidx/room/InvalidationTracker$ObservedTableTracker;
    invoke-virtual { v2 }, Landroidx/room/InvalidationTracker$ObservedTableTracker;->getTablesToSync()[I
    move-result-object v2
    if-nez v2, :L5
  .line 551
    monitor-exit v1
  :L3
  .line 572
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  :L4
    return-void
  :L5
  .line 553
    array-length v3, v2
  .line 554
    invoke-static { p1 }, Landroidx/room/InvalidationTracker;->beginTransactionInternal(Landroidx/sqlite/db/SupportSQLiteDatabase;)V
  :L6
    const/4 v4, 0
  :L7
    if-ge v4, v3, :L12
  :L8
  .line 557
    aget v5, v2, v4
    const/4 v6, 1
    if-eq v5, v6, :L10
    const/4 v6, 2
    if-eq v5, v6, :L9
    goto :L11
  :L9
  .line 562
    invoke-direct { p0, p1, v4 }, Landroidx/room/InvalidationTracker;->stopTrackingTable(Landroidx/sqlite/db/SupportSQLiteDatabase;I)V
    goto :L11
  :L10
  .line 559
    invoke-direct { p0, p1, v4 }, Landroidx/room/InvalidationTracker;->startTrackingTable(Landroidx/sqlite/db/SupportSQLiteDatabase;I)V
  :L11
    add-int/lit8 v4, v4, 1
    goto :L7
  :L12
  .line 566
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->setTransactionSuccessful()V
  :L13
  .line 568
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->endTransaction()V
  .line 570
    monitor-exit v1
    goto :L3
  :L14
    move-exception v2
  .line 568
    invoke-interface { p1 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->endTransaction()V
  .line 569
    throw v2
  :L15
    move-exception p1
  .line 570
    monitor-exit v1
  :L16
    throw p1
  :L17
    move-exception p1
  :L18
  .line 572
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  .line 573
    throw p1
  :L19
    move-exception p1
    goto :L21
  :L20
    move-exception p1
  :L21
  .line 576
    const-string v0, "ROOM"
    const-string v1, "Cannot run invalidation tracker. Is the db closed?"
    invoke-static { v0, v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L22
    return-void
.end method
