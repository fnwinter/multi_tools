.class Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;
.super Ljava/lang/Object;
.implements Landroidx/sqlite/db/SupportSQLiteStatement;
.source "AutoClosingRoomOpenHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/AutoClosingRoomOpenHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "AutoClosingSupportSqliteStatement"
.end annotation

.field private final mAutoCloser:Landroidx/room/AutoCloser;

.field private final mBinds:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field private final mSql:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;Landroidx/room/AutoCloser;)V
  .registers 4
  .line 761
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 757
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
  .line 762
    iput-object p1, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mSql:Ljava/lang/String;
  .line 763
    iput-object p2, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mAutoCloser:Landroidx/room/AutoCloser;
    return-void
.end method

.method private doBinds(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .registers 6
    const/4 v0, 0
  :L0
  .line 778
    iget-object v1, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v0, v1, :L6
    add-int/lit8 v1, v0, 1
  .line 780
    iget-object v2, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L1
  .line 782
    invoke-interface { p1, v1 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindNull(I)V
    goto :L5
  :L1
  .line 783
    instance-of v2, v0, Ljava/lang/Long;
    if-eqz v2, :L2
  .line 784
    check-cast v0, Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v2
    invoke-interface { p1, v1, v2, v3 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindLong(IJ)V
    goto :L5
  :L2
  .line 785
    instance-of v2, v0, Ljava/lang/Double;
    if-eqz v2, :L3
  .line 786
    check-cast v0, Ljava/lang/Double;
    invoke-virtual { v0 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v2
    invoke-interface { p1, v1, v2, v3 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindDouble(ID)V
    goto :L5
  :L3
  .line 787
    instance-of v2, v0, Ljava/lang/String;
    if-eqz v2, :L4
  .line 788
    check-cast v0, Ljava/lang/String;
    invoke-interface { p1, v1, v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindString(ILjava/lang/String;)V
    goto :L5
  :L4
  .line 789
    instance-of v2, v0, [B
    if-eqz v2, :L5
  .line 790
    check-cast v0, [B
    invoke-interface { p1, v1, v0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->bindBlob(I[B)V
  :L5
    move v0, v1
    goto :L0
  :L6
    return-void
.end method

.method private executeSqliteStatementWithRefCount(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Landroidx/arch/core/util/Function<",
      "Landroidx/sqlite/db/SupportSQLiteStatement;",
      "TT;>;)TT;"
    }
  .end annotation
  .registers 4
  .line 767
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mAutoCloser:Landroidx/room/AutoCloser;
    new-instance v1, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0, p1 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda0;-><init>(Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;Landroidx/arch/core/util/Function;)V
    invoke-virtual { v0, v1 }, Landroidx/room/AutoCloser;->executeRefCountingFunction(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method static synthetic lambda$execute$1(Landroidx/sqlite/db/SupportSQLiteStatement;)Ljava/lang/Object;
  .registers 1
  .line 814
    invoke-interface { p0 }, Landroidx/sqlite/db/SupportSQLiteStatement;->execute()V
    const/4 p0, 0
    return-object p0
.end method

.method private saveBinds(ILjava/lang/Object;)V
  .registers 6
    add-int/lit8 p1, p1, -1
  .line 797
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lt p1, v0, :L1
  .line 799
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L0
    if-gt v0, p1, :L1
  .line 800
    iget-object v1, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 803
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
    invoke-virtual { v0, p1, p2 }, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public bindBlob(I[B)V
  .registers 3
  .line 861
    invoke-direct { p0, p1, p2 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->saveBinds(ILjava/lang/Object;)V
    return-void
.end method

.method public bindDouble(ID)V
  .registers 4
  .line 851
    invoke-static { p2, p3 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p2
    invoke-direct { p0, p1, p2 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->saveBinds(ILjava/lang/Object;)V
    return-void
.end method

.method public bindLong(IJ)V
  .registers 4
  .line 846
    invoke-static { p2, p3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p2
    invoke-direct { p0, p1, p2 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->saveBinds(ILjava/lang/Object;)V
    return-void
.end method

.method public bindNull(I)V
  .registers 3
    const/4 v0, 0
  .line 841
    invoke-direct { p0, p1, v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->saveBinds(ILjava/lang/Object;)V
    return-void
.end method

.method public bindString(ILjava/lang/String;)V
  .registers 3
  .line 856
    invoke-direct { p0, p1, p2 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->saveBinds(ILjava/lang/Object;)V
    return-void
.end method

.method public clearBindings()V
  .registers 2
  .line 866
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mBinds:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 1
    return-void
.end method

.method public execute()V
  .registers 2
  .line 813
    new-instance v0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda2;
    invoke-direct { v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda2;-><init>()V
    invoke-direct { p0, v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->executeSqliteStatementWithRefCount(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    return-void
.end method

.method public executeInsert()J
  .registers 3
  .line 826
    new-instance v0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda3;
    invoke-direct { v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda3;-><init>()V
    invoke-direct { p0, v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->executeSqliteStatementWithRefCount(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    return-wide v0
.end method

.method public executeUpdateDelete()I
  .registers 2
  .line 821
    new-instance v0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda5;
    invoke-direct { v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda5;-><init>()V
    invoke-direct { p0, v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->executeSqliteStatementWithRefCount(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method synthetic lambda$executeSqliteStatementWithRefCount$0$androidx\u002droom\u002dAutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement(Landroidx/arch/core/util/Function;Landroidx/sqlite/db/SupportSQLiteDatabase;)Ljava/lang/Object;
  .registers 4
  .line 769
    iget-object v0, p0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->mSql:Ljava/lang/String;
    invoke-interface { p2, v0 }, Landroidx/sqlite/db/SupportSQLiteDatabase;->compileStatement(Ljava/lang/String;)Landroidx/sqlite/db/SupportSQLiteStatement;
    move-result-object p2
  .line 770
    invoke-direct { p0, p2 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->doBinds(Landroidx/sqlite/db/SupportSQLiteStatement;)V
  .line 771
    invoke-interface { p1, p2 }, Landroidx/arch/core/util/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public simpleQueryForLong()J
  .registers 3
  .line 831
    new-instance v0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda4;
    invoke-direct { v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda4;-><init>()V
    invoke-direct { p0, v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->executeSqliteStatementWithRefCount(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Long;
    invoke-virtual { v0 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    return-wide v0
.end method

.method public simpleQueryForString()Ljava/lang/String;
  .registers 2
  .line 836
    new-instance v0, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda1;
    invoke-direct { v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement$$ExternalSyntheticLambda1;-><init>()V
    invoke-direct { p0, v0 }, Landroidx/room/AutoClosingRoomOpenHelper$AutoClosingSupportSqliteStatement;->executeSqliteStatementWithRefCount(Landroidx/arch/core/util/Function;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    return-object v0
.end method
