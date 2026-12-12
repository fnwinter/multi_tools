.class public Landroidx/room/DatabaseConfiguration;
.super Ljava/lang/Object;
.source "DatabaseConfiguration.java"

.field public final allowDestructiveMigrationOnDowngrade:Z

.field public final allowMainThreadQueries:Z

.field public final autoMigrationSpecs:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;"
    }
  .end annotation
.end field

.field public final callbacks:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;"
    }
  .end annotation
.end field

.field public final context:Landroid/content/Context;

.field public final copyFromAssetPath:Ljava/lang/String;

.field public final copyFromFile:Ljava/io/File;

.field public final copyFromInputStream:Ljava/util/concurrent/Callable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
.end field

.field public final journalMode:Landroidx/room/RoomDatabase$JournalMode;

.field private final mMigrationNotRequiredFrom:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field public final migrationContainer:Landroidx/room/RoomDatabase$MigrationContainer;

.field public final multiInstanceInvalidation:Z

.field public final multiInstanceInvalidationServiceIntent:Landroid/content/Intent;

.field public final name:Ljava/lang/String;

.field public final prepackagedDatabaseCallback:Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;

.field public final queryExecutor:Ljava/util/concurrent/Executor;

.field public final requireMigration:Z

.field public final sqliteOpenHelperFactory:Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;

.field public final transactionExecutor:Ljava/util/concurrent/Executor;

.field public final typeConverters:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroid/content/Intent;ZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "Landroid/content/Intent;",
      "ZZ",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/io/File;",
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;",
      "Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;",
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;",
      "Ljava/util/List<",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;)V"
    }
  .end annotation
  .registers 20
  .line 568
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 569
    iput-object p3, p0, Landroidx/room/DatabaseConfiguration;->sqliteOpenHelperFactory:Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;
  .line 570
    iput-object p1, p0, Landroidx/room/DatabaseConfiguration;->context:Landroid/content/Context;
  .line 571
    iput-object p2, p0, Landroidx/room/DatabaseConfiguration;->name:Ljava/lang/String;
  .line 572
    iput-object p4, p0, Landroidx/room/DatabaseConfiguration;->migrationContainer:Landroidx/room/RoomDatabase$MigrationContainer;
  .line 573
    iput-object p5, p0, Landroidx/room/DatabaseConfiguration;->callbacks:Ljava/util/List;
  .line 574
    iput-boolean p6, p0, Landroidx/room/DatabaseConfiguration;->allowMainThreadQueries:Z
  .line 575
    iput-object p7, p0, Landroidx/room/DatabaseConfiguration;->journalMode:Landroidx/room/RoomDatabase$JournalMode;
  .line 576
    iput-object p8, p0, Landroidx/room/DatabaseConfiguration;->queryExecutor:Ljava/util/concurrent/Executor;
  .line 577
    iput-object p9, p0, Landroidx/room/DatabaseConfiguration;->transactionExecutor:Ljava/util/concurrent/Executor;
  .line 578
    iput-object p10, p0, Landroidx/room/DatabaseConfiguration;->multiInstanceInvalidationServiceIntent:Landroid/content/Intent;
    if-eqz p10, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 580
    iput-boolean p1, p0, Landroidx/room/DatabaseConfiguration;->multiInstanceInvalidation:Z
  .line 581
    iput-boolean p11, p0, Landroidx/room/DatabaseConfiguration;->requireMigration:Z
  .line 582
    iput-boolean p12, p0, Landroidx/room/DatabaseConfiguration;->allowDestructiveMigrationOnDowngrade:Z
  .line 583
    iput-object p13, p0, Landroidx/room/DatabaseConfiguration;->mMigrationNotRequiredFrom:Ljava/util/Set;
  .line 584
    iput-object p14, p0, Landroidx/room/DatabaseConfiguration;->copyFromAssetPath:Ljava/lang/String;
  .line 585
    iput-object p15, p0, Landroidx/room/DatabaseConfiguration;->copyFromFile:Ljava/io/File;
    move-object/from16 p1, p16
  .line 586
    iput-object p1, p0, Landroidx/room/DatabaseConfiguration;->copyFromInputStream:Ljava/util/concurrent/Callable;
    move-object/from16 p1, p17
  .line 587
    iput-object p1, p0, Landroidx/room/DatabaseConfiguration;->prepackagedDatabaseCallback:Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;
    if-nez p18, :L2
  .line 588
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p1
    goto :L3
  :L2
    move-object/from16 p1, p18
  :L3
    iput-object p1, p0, Landroidx/room/DatabaseConfiguration;->typeConverters:Ljava/util/List;
    if-nez p19, :L4
  .line 590
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p1
    goto :L5
  :L4
    move-object/from16 p1, p19
  :L5
    iput-object p1, p0, Landroidx/room/DatabaseConfiguration;->autoMigrationSpecs:Ljava/util/List;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "ZZZ",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 34
    const/16 v18, 0
    const/16 v19, 0
    const/4 v14, 0
    const/4 v15, 0
    const/16 v16, 0
    const/16 v17, 0
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move/from16 v6, p6
    move-object/from16 v7, p7
    move-object/from16 v8, p8
    move-object/from16 v9, p9
    move/from16 v10, p10
    move/from16 v11, p11
    move/from16 v12, p12
    move-object/from16 v13, p13
  .line 230
    invoke-direct/range { v0 .. v19 }, Landroidx/room/DatabaseConfiguration;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "ZZZ",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/io/File;",
      ")V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 36
    const/16 v18, 0
    const/16 v19, 0
    const/16 v16, 0
    const/16 v17, 0
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move/from16 v6, p6
    move-object/from16 v7, p7
    move-object/from16 v8, p8
    move-object/from16 v9, p9
    move/from16 v10, p10
    move/from16 v11, p11
    move/from16 v12, p12
    move-object/from16 v13, p13
    move-object/from16 v14, p14
    move-object/from16 v15, p15
  .line 280
    invoke-direct/range { v0 .. v19 }, Landroidx/room/DatabaseConfiguration;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "ZZZ",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/io/File;",
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 37
    const/16 v18, 0
    const/16 v19, 0
    const/16 v17, 0
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move/from16 v6, p6
    move-object/from16 v7, p7
    move-object/from16 v8, p8
    move-object/from16 v9, p9
    move/from16 v10, p10
    move/from16 v11, p11
    move/from16 v12, p12
    move-object/from16 v13, p13
    move-object/from16 v14, p14
    move-object/from16 v15, p15
    move-object/from16 v16, p16
  .line 333
    invoke-direct/range { v0 .. v19 }, Landroidx/room/DatabaseConfiguration;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "ZZZ",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/io/File;",
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;",
      "Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;",
      ")V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 38
    const/16 v18, 0
    const/16 v19, 0
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move/from16 v6, p6
    move-object/from16 v7, p7
    move-object/from16 v8, p8
    move-object/from16 v9, p9
    move/from16 v10, p10
    move/from16 v11, p11
    move/from16 v12, p12
    move-object/from16 v13, p13
    move-object/from16 v14, p14
    move-object/from16 v15, p15
    move-object/from16 v16, p16
    move-object/from16 v17, p17
  .line 390
    invoke-direct/range { v0 .. v19 }, Landroidx/room/DatabaseConfiguration;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "ZZZ",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/io/File;",
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;",
      "Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;",
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 39
    const/16 v19, 0
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move/from16 v6, p6
    move-object/from16 v7, p7
    move-object/from16 v8, p8
    move-object/from16 v9, p9
    move/from16 v10, p10
    move/from16 v11, p11
    move/from16 v12, p12
    move-object/from16 v13, p13
    move-object/from16 v14, p14
    move-object/from16 v15, p15
    move-object/from16 v16, p16
    move-object/from16 v17, p17
    move-object/from16 v18, p18
  .line 449
    invoke-direct/range { v0 .. v19 }, Landroidx/room/DatabaseConfiguration;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Ljava/util/concurrent/Executor;",
      "ZZZ",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/io/File;",
      "Ljava/util/concurrent/Callable<",
      "Ljava/io/InputStream;",
      ">;",
      "Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;",
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;",
      "Ljava/util/List<",
      "Landroidx/room/migration/AutoMigrationSpec;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 42
    if-eqz p10, :L0
  .line 512
    new-instance v0, Landroid/content/Intent;
    const-class v1, Landroidx/room/MultiInstanceInvalidationService;
    move-object/from16 v3, p1
    invoke-direct { v0, v3, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    goto :L1
  :L0
    move-object/from16 v3, p1
    const/4 v0, 0
  :L1
    move-object/from16 v2, p0
    move-object/from16 v4, p2
    move-object/from16 v5, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p5
    move/from16 v8, p6
    move-object/from16 v9, p7
    move-object/from16 v10, p8
    move-object/from16 v11, p9
    move/from16 v13, p11
    move/from16 v14, p12
    move-object/from16 v15, p13
    move-object/from16 v16, p14
    move-object/from16 v17, p15
    move-object/from16 v18, p16
    move-object/from16 v19, p17
    move-object/from16 v20, p18
    move-object/from16 v21, p19
    move-object v12, v0
  .line 510
    invoke-direct/range { v2 .. v21 }, Landroidx/room/DatabaseConfiguration;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Landroid/content/Intent;ZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;ZLjava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/lang/String;",
      "Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;",
      "Landroidx/room/RoomDatabase$MigrationContainer;",
      "Ljava/util/List<",
      "Landroidx/room/RoomDatabase$Callback;",
      ">;Z",
      "Landroidx/room/RoomDatabase$JournalMode;",
      "Ljava/util/concurrent/Executor;",
      "Z",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 31
    const/16 v18, 0
    const/16 v19, 0
    const/4 v10, 0
    const/4 v12, 0
    const/4 v14, 0
    const/4 v15, 0
    const/16 v16, 0
    const/16 v17, 0
    move-object/from16 v9, p8
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move/from16 v6, p6
    move-object/from16 v7, p7
    move-object/from16 v8, p8
    move/from16 v11, p9
    move-object/from16 v13, p10
  .line 184
    invoke-direct/range { v0 .. v19 }, Landroidx/room/DatabaseConfiguration;-><init>(Landroid/content/Context;Ljava/lang/String;Landroidx/sqlite/db/SupportSQLiteOpenHelper$Factory;Landroidx/room/RoomDatabase$MigrationContainer;Ljava/util/List;ZLandroidx/room/RoomDatabase$JournalMode;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;ZZZLjava/util/Set;Ljava/lang/String;Ljava/io/File;Ljava/util/concurrent/Callable;Landroidx/room/RoomDatabase$PrepackagedDatabaseCallback;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public isMigrationRequired(II)Z
  .registers 4
    const/4 v0, 0
    if-le p1, p2, :L0
  .line 618
    iget-boolean p2, p0, Landroidx/room/DatabaseConfiguration;->allowDestructiveMigrationOnDowngrade:Z
    if-eqz p2, :L0
    return v0
  :L0
  .line 625
    iget-boolean p2, p0, Landroidx/room/DatabaseConfiguration;->requireMigration:Z
    if-eqz p2, :L2
    iget-object p2, p0, Landroidx/room/DatabaseConfiguration;->mMigrationNotRequiredFrom:Ljava/util/Set;
    if-eqz p2, :L1
  .line 627
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { p2, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
  :L1
    const/4 p1, 1
    return p1
  :L2
    return v0
.end method

.method public isMigrationRequiredFrom(I)Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    add-int/lit8 v0, p1, 1
  .line 604
    invoke-virtual { p0, p1, v0 }, Landroidx/room/DatabaseConfiguration;->isMigrationRequired(II)Z
    move-result p1
    return p1
.end method
