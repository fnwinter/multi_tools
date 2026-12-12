.class public Landroidx/room/RoomDatabase$MigrationContainer;
.super Ljava/lang/Object;
.source "RoomDatabase.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/RoomDatabase;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "MigrationContainer"
.end annotation

.field private mMigrations:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/Integer;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/Integer;",
      "Landroidx/room/migration/Migration;",
      ">;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 1496
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1497
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Landroidx/room/RoomDatabase$MigrationContainer;->mMigrations:Ljava/util/HashMap;
    return-void
.end method

.method private addMigration(Landroidx/room/migration/Migration;)V
  .registers 7
  .line 1524
    iget v0, p1, Landroidx/room/migration/Migration;->startVersion:I
  .line 1525
    iget v1, p1, Landroidx/room/migration/Migration;->endVersion:I
  .line 1526
    iget-object v2, p0, Landroidx/room/RoomDatabase$MigrationContainer;->mMigrations:Ljava/util/HashMap;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/TreeMap;
    if-nez v2, :L0
  .line 1528
    new-instance v2, Ljava/util/TreeMap;
    invoke-direct { v2 }, Ljava/util/TreeMap;-><init>()V
  .line 1529
    iget-object v3, p0, Landroidx/room/RoomDatabase$MigrationContainer;->mMigrations:Ljava/util/HashMap;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v3, v0, v2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 1531
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/room/migration/Migration;
    if-eqz v0, :L1
  .line 1533
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Overriding migration "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, " with "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v3, "ROOM"
    invoke-static { v3, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 1535
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v2, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method private findUpMigrationPath(Ljava/util/List;ZII)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/room/migration/Migration;",
      ">;ZII)",
      "Ljava/util/List<",
      "Landroidx/room/migration/Migration;",
      ">;"
    }
  .end annotation
  .registers 9
  :L0
    if-eqz p2, :L1
    if-ge p3, p4, :L12
    goto :L2
  :L1
    if-le p3, p4, :L12
  :L2
  .line 1572
    iget-object v0, p0, Landroidx/room/RoomDatabase$MigrationContainer;->mMigrations:Ljava/util/HashMap;
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/TreeMap;
    const/4 v1, 0
    if-nez v0, :L3
    return-object v1
  :L3
    if-eqz p2, :L4
  .line 1579
    invoke-virtual { v0 }, Ljava/util/TreeMap;->descendingKeySet()Ljava/util/NavigableSet;
    move-result-object v2
    goto :L5
  :L4
  .line 1581
    invoke-virtual { v0 }, Ljava/util/TreeMap;->keySet()Ljava/util/Set;
    move-result-object v2
  :L5
  .line 1584
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L6
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L9
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    if-eqz p2, :L7
    if-gt v3, p4, :L6
    if-le v3, p3, :L6
    goto :L8
  :L7
    if-lt v3, p4, :L6
    if-ge v3, p3, :L6
  :L8
  .line 1592
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-virtual { v0, p3 }, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Landroidx/room/migration/Migration;
    invoke-interface { p1, p3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 p3, 1
    goto :L10
  :L9
    const/4 v0, 0
    move v3, p3
    move p3, v0
  :L10
    if-nez p3, :L11
    return-object v1
  :L11
    move p3, v3
    goto :L0
  :L12
    return-object p1
.end method

.method public addMigrations(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroidx/room/migration/Migration;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 1518
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/room/migration/Migration;
  .line 1519
    invoke-direct { p0, v0 }, Landroidx/room/RoomDatabase$MigrationContainer;->addMigration(Landroidx/room/migration/Migration;)V
    goto :L0
  :L1
    return-void
.end method

.method public varargs addMigrations([Landroidx/room/migration/Migration;)V
  .registers 5
  .line 1506
    array-length v0, p1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
    aget-object v2, p1, v1
  .line 1507
    invoke-direct { p0, v2 }, Landroidx/room/RoomDatabase$MigrationContainer;->addMigration(Landroidx/room/migration/Migration;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public findMigrationPath(II)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II)",
      "Ljava/util/List<",
      "Landroidx/room/migration/Migration;",
      ">;"
    }
  .end annotation
  .registers 5
    if-ne p1, p2, :L0
  .line 1562
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p1
    return-object p1
  :L0
    if-le p2, p1, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
  .line 1565
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 1566
    invoke-direct { p0, v1, v0, p1, p2 }, Landroidx/room/RoomDatabase$MigrationContainer;->findUpMigrationPath(Ljava/util/List;ZII)Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method public getMigrations()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Landroidx/room/migration/Migration;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 1546
    iget-object v0, p0, Landroidx/room/RoomDatabase$MigrationContainer;->mMigrations:Ljava/util/HashMap;
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    return-object v0
.end method
