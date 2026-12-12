.class public Lcom/bumptech/glide/load/engine/Engine;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/EngineJobListener;
.implements Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;
.implements Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
.source "Engine.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;,
    Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;,
    Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;,
    Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
  }
.end annotation

.field private final static JOB_POOL_SIZE:I = 150

.field private final static TAG:Ljava/lang/String; = "Engine"

.field private final static VERBOSE_IS_LOGGABLE:Z

.field private final activeResources:Lcom/bumptech/glide/load/engine/ActiveResources;

.field private final cache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;

.field private final decodeJobFactory:Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;

.field private final diskCacheProvider:Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;

.field private final engineJobFactory:Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;

.field private final jobs:Lcom/bumptech/glide/load/engine/Jobs;

.field private final keyFactory:Lcom/bumptech/glide/load/engine/EngineKeyFactory;

.field private final resourceRecycler:Lcom/bumptech/glide/load/engine/ResourceRecycler;

.method static constructor <clinit>()V
  .registers 2
  .line 35
    const-string v0, "Engine"
    const/4 v1, 2
    invoke-static { v0, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    sput-boolean v0, Lcom/bumptech/glide/load/engine/Engine;->VERBOSE_IS_LOGGABLE:Z
    return-void
.end method

.method constructor <init>(Lcom/bumptech/glide/load/engine/cache/MemoryCache;Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/Jobs;Lcom/bumptech/glide/load/engine/EngineKeyFactory;Lcom/bumptech/glide/load/engine/ActiveResources;Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;Lcom/bumptech/glide/load/engine/ResourceRecycler;Z)V
  .registers 22
  .line 83
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 84
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/Engine;->cache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;
  .line 85
    new-instance v0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;
    invoke-direct { v0, p2 }, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;-><init>(Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;)V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->diskCacheProvider:Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;
    if-nez p9, :L0
  .line 88
    new-instance p2, Lcom/bumptech/glide/load/engine/ActiveResources;
    move/from16 v1, p13
    invoke-direct { p2, v1 }, Lcom/bumptech/glide/load/engine/ActiveResources;-><init>(Z)V
    goto :L1
  :L0
    move-object/from16 p2, p9
  :L1
  .line 90
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/Engine;->activeResources:Lcom/bumptech/glide/load/engine/ActiveResources;
  .line 91
    invoke-virtual { p2, p0 }, Lcom/bumptech/glide/load/engine/ActiveResources;->setListener(Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;)V
    if-nez p8, :L2
  .line 94
    new-instance p2, Lcom/bumptech/glide/load/engine/EngineKeyFactory;
    invoke-direct { p2 }, Lcom/bumptech/glide/load/engine/EngineKeyFactory;-><init>()V
    goto :L3
  :L2
    move-object/from16 p2, p8
  :L3
  .line 96
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/Engine;->keyFactory:Lcom/bumptech/glide/load/engine/EngineKeyFactory;
    if-nez p7, :L4
  .line 99
    new-instance p7, Lcom/bumptech/glide/load/engine/Jobs;
    invoke-direct { p7 }, Lcom/bumptech/glide/load/engine/Jobs;-><init>()V
  :L4
  .line 101
    iput-object p7, p0, Lcom/bumptech/glide/load/engine/Engine;->jobs:Lcom/bumptech/glide/load/engine/Jobs;
    if-nez p10, :L5
  .line 104
    new-instance v1, Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;
    move-object v7, p0
    move-object v6, p0
    move-object v2, p3
    move-object v3, p4
    move-object v4, p5
    move-object v5, p6
    invoke-direct/range { v1 .. v7 }, Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;-><init>(Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/EngineJobListener;Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;)V
    goto :L6
  :L5
    move-object/from16 v1, p10
  :L6
  .line 113
    iput-object v1, p0, Lcom/bumptech/glide/load/engine/Engine;->engineJobFactory:Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;
    if-nez p11, :L7
  .line 116
    new-instance p2, Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;
    invoke-direct { p2, v0 }, Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;-><init>(Lcom/bumptech/glide/load/engine/DecodeJob$DiskCacheProvider;)V
    goto :L8
  :L7
    move-object/from16 p2, p11
  :L8
  .line 118
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/Engine;->decodeJobFactory:Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;
    if-nez p12, :L9
  .line 121
    new-instance p2, Lcom/bumptech/glide/load/engine/ResourceRecycler;
    invoke-direct { p2 }, Lcom/bumptech/glide/load/engine/ResourceRecycler;-><init>()V
    goto :L10
  :L9
    move-object/from16 p2, p12
  :L10
  .line 123
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/Engine;->resourceRecycler:Lcom/bumptech/glide/load/engine/ResourceRecycler;
  .line 125
    invoke-interface { p1, p0 }, Lcom/bumptech/glide/load/engine/cache/MemoryCache;->setResourceRemovedListener(Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;)V
    return-void
.end method

.method public constructor <init>(Lcom/bumptech/glide/load/engine/cache/MemoryCache;Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Z)V
  .registers 22
    const/4 v11, 0
    const/4 v12, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 0
    move-object v0, p0
    move-object v1, p1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move-object/from16 v4, p4
    move-object/from16 v5, p5
    move-object/from16 v6, p6
    move/from16 v13, p7
  .line 53
    invoke-direct/range { v0 .. v13 }, Lcom/bumptech/glide/load/engine/Engine;-><init>(Lcom/bumptech/glide/load/engine/cache/MemoryCache;Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/executor/GlideExecutor;Lcom/bumptech/glide/load/engine/Jobs;Lcom/bumptech/glide/load/engine/EngineKeyFactory;Lcom/bumptech/glide/load/engine/ActiveResources;Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;Lcom/bumptech/glide/load/engine/ResourceRecycler;Z)V
    return-void
.end method

.method private getEngineResourceFromCache(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      ")",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;"
    }
  .end annotation
  .registers 9
  .line 345
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->cache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;
    invoke-interface { v0, p1 }, Lcom/bumptech/glide/load/engine/cache/MemoryCache;->remove(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/Resource;
    move-result-object v2
    if-nez v2, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 350
    instance-of v0, v2, Lcom/bumptech/glide/load/engine/EngineResource;
    if-eqz v0, :L1
  .line 352
    check-cast v2, Lcom/bumptech/glide/load/engine/EngineResource;
    return-object v2
  :L1
  .line 354
    new-instance v1, Lcom/bumptech/glide/load/engine/EngineResource;
    const/4 v3, 1
    const/4 v4, 1
    move-object v6, p0
    move-object v5, p1
    invoke-direct/range { v1 .. v6 }, Lcom/bumptech/glide/load/engine/EngineResource;-><init>(Lcom/bumptech/glide/load/engine/Resource;ZZLcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;)V
    return-object v1
.end method

.method private loadFromActiveResources(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      ")",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;"
    }
  .end annotation
  .registers 3
  .line 327
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->activeResources:Lcom/bumptech/glide/load/engine/ActiveResources;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/engine/ActiveResources;->get(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
    move-result-object p1
    if-eqz p1, :L0
  .line 329
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/engine/EngineResource;->acquire()V
  :L0
    return-object p1
.end method

.method private loadFromCache(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      ")",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;"
    }
  .end annotation
  .registers 4
  .line 336
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/engine/Engine;->getEngineResourceFromCache(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
    move-result-object v0
    if-eqz v0, :L0
  .line 338
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/EngineResource;->acquire()V
  .line 339
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/Engine;->activeResources:Lcom/bumptech/glide/load/engine/ActiveResources;
    invoke-virtual { v1, p1, v0 }, Lcom/bumptech/glide/load/engine/ActiveResources;->activate(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
  :L0
    return-object v0
.end method

.method private loadFromMemory(Lcom/bumptech/glide/load/engine/EngineKey;ZJ)Lcom/bumptech/glide/load/engine/EngineResource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/EngineKey;",
      "ZJ)",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;"
    }
  .end annotation
  .registers 6
    const/4 v0, 0
    if-nez p2, :L0
    return-object v0
  :L0
  .line 302
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/engine/Engine;->loadFromActiveResources(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
    move-result-object p2
    if-eqz p2, :L2
  .line 304
    sget-boolean v0, Lcom/bumptech/glide/load/engine/Engine;->VERBOSE_IS_LOGGABLE:Z
    if-eqz v0, :L1
  .line 305
    const-string v0, "Loaded resource from active resources"
    invoke-static { v0, p3, p4, p1 }, Lcom/bumptech/glide/load/engine/Engine;->logWithTimeAndKey(Ljava/lang/String;JLcom/bumptech/glide/load/Key;)V
  :L1
    return-object p2
  :L2
  .line 310
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/engine/Engine;->loadFromCache(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
    move-result-object p2
    if-eqz p2, :L4
  .line 312
    sget-boolean v0, Lcom/bumptech/glide/load/engine/Engine;->VERBOSE_IS_LOGGABLE:Z
    if-eqz v0, :L3
  .line 313
    const-string v0, "Loaded resource from cache"
    invoke-static { v0, p3, p4, p1 }, Lcom/bumptech/glide/load/engine/Engine;->logWithTimeAndKey(Ljava/lang/String;JLcom/bumptech/glide/load/Key;)V
  :L3
    return-object p2
  :L4
    return-object v0
.end method

.method private static logWithTimeAndKey(Ljava/lang/String;JLcom/bumptech/glide/load/Key;)V
  .registers 5
  .line 322
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, " in "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-static { p1, p2 }, Lcom/bumptech/glide/util/LogTime;->getElapsedMillis(J)D
    move-result-wide p1
    invoke-virtual { p0, p1, p2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "ms, key: "
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string p1, "Engine"
    invoke-static { p1, p0 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method private waitForExistingOrStartNewJob(Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Lcom/bumptech/glide/load/Key;IILjava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/engine/DiskCacheStrategy;Ljava/util/Map;ZZLcom/bumptech/glide/load/Options;ZZZZLcom/bumptech/glide/request/ResourceCallback;Ljava/util/concurrent/Executor;Lcom/bumptech/glide/load/engine/EngineKey;J)Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/GlideContext;",
      "Ljava/lang/Object;",
      "Lcom/bumptech/glide/load/Key;",
      "II",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Class<",
      "TR;>;",
      "Lcom/bumptech/glide/Priority;",
      "Lcom/bumptech/glide/load/engine/DiskCacheStrategy;",
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/bumptech/glide/load/Transformation<",
      "*>;>;ZZ",
      "Lcom/bumptech/glide/load/Options;",
      "ZZZZ",
      "Lcom/bumptech/glide/request/ResourceCallback;",
      "Ljava/util/concurrent/Executor;",
      "Lcom/bumptech/glide/load/engine/EngineKey;",
      "J)",
      "Lcom/bumptech/glide/load/engine/Engine$LoadStatus;"
    }
  .end annotation
  .registers 43
    move-object/from16 v0, p0
    move-object/from16 v1, p18
    move-object/from16 v2, p19
    move-object/from16 v4, p20
    move-wide/from16 v9, p21
  .line 248
    iget-object v3, v0, Lcom/bumptech/glide/load/engine/Engine;->jobs:Lcom/bumptech/glide/load/engine/Jobs;
    move/from16 v8, p17
    invoke-virtual { v3, v4, v8 }, Lcom/bumptech/glide/load/engine/Jobs;->get(Lcom/bumptech/glide/load/Key;Z)Lcom/bumptech/glide/load/engine/EngineJob;
    move-result-object v3
    if-eqz v3, :L1
  .line 250
    invoke-virtual { v3, v1, v2 }, Lcom/bumptech/glide/load/engine/EngineJob;->addCallback(Lcom/bumptech/glide/request/ResourceCallback;Ljava/util/concurrent/Executor;)V
  .line 251
    sget-boolean v2, Lcom/bumptech/glide/load/engine/Engine;->VERBOSE_IS_LOGGABLE:Z
    if-eqz v2, :L0
  .line 252
    const-string v2, "Added to existing load"
    invoke-static { v2, v9, v10, v4 }, Lcom/bumptech/glide/load/engine/Engine;->logWithTimeAndKey(Ljava/lang/String;JLcom/bumptech/glide/load/Key;)V
  :L0
  .line 254
    new-instance v2, Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
    invoke-direct { v2, v0, v1, v3 }, Lcom/bumptech/glide/load/engine/Engine$LoadStatus;-><init>(Lcom/bumptech/glide/load/engine/Engine;Lcom/bumptech/glide/request/ResourceCallback;Lcom/bumptech/glide/load/engine/EngineJob;)V
    return-object v2
  :L1
  .line 257
    iget-object v3, v0, Lcom/bumptech/glide/load/engine/Engine;->engineJobFactory:Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;
    move/from16 v5, p14
    move/from16 v6, p15
    move/from16 v7, p16
  .line 258
    invoke-virtual/range { v3 .. v8 }, Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;->build(Lcom/bumptech/glide/load/Key;ZZZZ)Lcom/bumptech/glide/load/engine/EngineJob;
    move-result-object v19
  .line 265
    iget-object v3, v0, Lcom/bumptech/glide/load/engine/Engine;->decodeJobFactory:Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;
    move-object/from16 v4, p1
    move-object/from16 v5, p2
    move-object/from16 v7, p3
    move/from16 v8, p4
    move/from16 v9, p5
    move-object/from16 v10, p6
    move-object/from16 v11, p7
    move-object/from16 v12, p8
    move-object/from16 v13, p9
    move-object/from16 v14, p10
    move/from16 v15, p11
    move/from16 v16, p12
    move-object/from16 v18, p13
    move/from16 v17, p17
    move-object/from16 v6, p20
  .line 266
    invoke-virtual/range { v3 .. v19 }, Lcom/bumptech/glide/load/engine/Engine$DecodeJobFactory;->build(Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Lcom/bumptech/glide/load/engine/EngineKey;Lcom/bumptech/glide/load/Key;IILjava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/engine/DiskCacheStrategy;Ljava/util/Map;ZZZLcom/bumptech/glide/load/Options;Lcom/bumptech/glide/load/engine/DecodeJob$Callback;)Lcom/bumptech/glide/load/engine/DecodeJob;
    move-result-object v3
    move-object v4, v6
    move-object/from16 v5, v19
  .line 284
    iget-object v6, v0, Lcom/bumptech/glide/load/engine/Engine;->jobs:Lcom/bumptech/glide/load/engine/Jobs;
    invoke-virtual { v6, v4, v5 }, Lcom/bumptech/glide/load/engine/Jobs;->put(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineJob;)V
  .line 286
    invoke-virtual { v5, v1, v2 }, Lcom/bumptech/glide/load/engine/EngineJob;->addCallback(Lcom/bumptech/glide/request/ResourceCallback;Ljava/util/concurrent/Executor;)V
  .line 287
    invoke-virtual { v5, v3 }, Lcom/bumptech/glide/load/engine/EngineJob;->start(Lcom/bumptech/glide/load/engine/DecodeJob;)V
  .line 289
    sget-boolean v2, Lcom/bumptech/glide/load/engine/Engine;->VERBOSE_IS_LOGGABLE:Z
    if-eqz v2, :L2
  .line 290
    const-string v2, "Started new load"
    move-wide/from16 v9, p21
    invoke-static { v2, v9, v10, v4 }, Lcom/bumptech/glide/load/engine/Engine;->logWithTimeAndKey(Ljava/lang/String;JLcom/bumptech/glide/load/Key;)V
  :L2
  .line 292
    new-instance v2, Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
    invoke-direct { v2, v0, v1, v5 }, Lcom/bumptech/glide/load/engine/Engine$LoadStatus;-><init>(Lcom/bumptech/glide/load/engine/Engine;Lcom/bumptech/glide/request/ResourceCallback;Lcom/bumptech/glide/load/engine/EngineJob;)V
    return-object v2
.end method

.method public clearDiskCache()V
  .registers 2
  .line 404
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->diskCacheProvider:Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->getDiskCache()Lcom/bumptech/glide/load/engine/cache/DiskCache;
    move-result-object v0
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/cache/DiskCache;->clear()V
    return-void
.end method

.method public load(Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Lcom/bumptech/glide/load/Key;IILjava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/engine/DiskCacheStrategy;Ljava/util/Map;ZZLcom/bumptech/glide/load/Options;ZZZZLcom/bumptech/glide/request/ResourceCallback;Ljava/util/concurrent/Executor;)Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<R:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/GlideContext;",
      "Ljava/lang/Object;",
      "Lcom/bumptech/glide/load/Key;",
      "II",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Class<",
      "TR;>;",
      "Lcom/bumptech/glide/Priority;",
      "Lcom/bumptech/glide/load/engine/DiskCacheStrategy;",
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/bumptech/glide/load/Transformation<",
      "*>;>;ZZ",
      "Lcom/bumptech/glide/load/Options;",
      "ZZZZ",
      "Lcom/bumptech/glide/request/ResourceCallback;",
      "Ljava/util/concurrent/Executor;",
      ")",
      "Lcom/bumptech/glide/load/engine/Engine$LoadStatus;"
    }
  .end annotation
  .catchall { :L2 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 45
    move-object/from16 v2, p0
  .line 175
    sget-boolean v0, Lcom/bumptech/glide/load/engine/Engine;->VERBOSE_IS_LOGGABLE:Z
    if-eqz v0, :L0
    invoke-static { }, Lcom/bumptech/glide/util/LogTime;->getLogTime()J
    move-result-wide v0
    goto :L1
  :L0
    const-wide/16 v0, 0
  :L1
  .line 177
    iget-object v3, v2, Lcom/bumptech/glide/load/engine/Engine;->keyFactory:Lcom/bumptech/glide/load/engine/EngineKeyFactory;
    move-object/from16 v4, p2
    move-object/from16 v5, p3
    move/from16 v6, p4
    move/from16 v7, p5
    move-object/from16 v9, p6
    move-object/from16 v10, p7
    move-object/from16 v8, p10
    move-object/from16 v11, p13
  .line 178
    invoke-virtual/range { v3 .. v11 }, Lcom/bumptech/glide/load/engine/EngineKeyFactory;->buildKey(Ljava/lang/Object;Lcom/bumptech/glide/load/Key;IILjava/util/Map;Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/EngineKey;
    move-result-object v3
  .line 189
    monitor-enter p0
    move/from16 v4, p14
  :L2
  .line 190
    invoke-direct { v2, v3, v4, v0, v1 }, Lcom/bumptech/glide/load/engine/Engine;->loadFromMemory(Lcom/bumptech/glide/load/engine/EngineKey;ZJ)Lcom/bumptech/glide/load/engine/EngineResource;
    move-result-object v5
    if-nez v5, :L3
    move-object/from16 v5, p3
    move/from16 v6, p4
    move/from16 v7, p5
    move-object/from16 v8, p6
    move-object/from16 v9, p7
    move-object/from16 v10, p8
    move-object/from16 v11, p9
    move-object/from16 v12, p10
    move/from16 v13, p11
    move/from16 v14, p12
    move-object/from16 v15, p13
    move/from16 v17, p15
    move/from16 v18, p16
    move/from16 v19, p17
    move-object/from16 v20, p18
    move-object/from16 v21, p19
    move-wide/from16 v23, v0
    move-object/from16 v22, v3
    move/from16 v16, v4
    move-object/from16 v3, p1
    move-object/from16 v4, p2
  .line 193
    invoke-direct/range { v2 .. v24 }, Lcom/bumptech/glide/load/engine/Engine;->waitForExistingOrStartNewJob(Lcom/bumptech/glide/GlideContext;Ljava/lang/Object;Lcom/bumptech/glide/load/Key;IILjava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/engine/DiskCacheStrategy;Ljava/util/Map;ZZLcom/bumptech/glide/load/Options;ZZZZLcom/bumptech/glide/request/ResourceCallback;Ljava/util/concurrent/Executor;Lcom/bumptech/glide/load/engine/EngineKey;J)Lcom/bumptech/glide/load/engine/Engine$LoadStatus;
    move-result-object v0
    monitor-exit p0
    return-object v0
  :L3
    move-object v0, v5
  .line 216
    monitor-exit p0
  :L4
  .line 220
    sget-object v1, Lcom/bumptech/glide/load/DataSource;->MEMORY_CACHE:Lcom/bumptech/glide/load/DataSource;
    const/4 v2, 0
    move-object/from16 v3, p18
    invoke-interface { v3, v0, v1, v2 }, Lcom/bumptech/glide/request/ResourceCallback;->onResourceReady(Lcom/bumptech/glide/load/engine/Resource;Lcom/bumptech/glide/load/DataSource;Z)V
    const/4 v0, 0
    return-object v0
  :L5
    move-exception v0
  :L6
  .line 216
    monitor-exit p0
  :L7
    throw v0
.end method

.method public declared-synchronized onEngineJobCancelled(Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/load/Key;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/EngineJob<",
      "*>;",
      "Lcom/bumptech/glide/load/Key;",
      ")V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 383
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->jobs:Lcom/bumptech/glide/load/engine/Jobs;
    invoke-virtual { v0, p2, p1 }, Lcom/bumptech/glide/load/engine/Jobs;->removeIfCurrent(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineJob;)V
  :L1
  .line 384
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized onEngineJobComplete(Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/EngineJob<",
      "*>;",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
    monitor-enter p0
    if-eqz p3, :L1
  :L0
  .line 374
    invoke-virtual { p3 }, Lcom/bumptech/glide/load/engine/EngineResource;->isMemoryCacheable()Z
    move-result v0
    if-eqz v0, :L1
  .line 375
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->activeResources:Lcom/bumptech/glide/load/engine/ActiveResources;
    invoke-virtual { v0, p2, p3 }, Lcom/bumptech/glide/load/engine/ActiveResources;->activate(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
  :L1
  .line 378
    iget-object p3, p0, Lcom/bumptech/glide/load/engine/Engine;->jobs:Lcom/bumptech/glide/load/engine/Jobs;
    invoke-virtual { p3, p2, p1 }, Lcom/bumptech/glide/load/engine/Jobs;->removeIfCurrent(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineJob;)V
  :L2
  .line 379
    monitor-exit p0
    return-void
  :L3
    move-exception p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method

.method public onResourceReleased(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;)V"
    }
  .end annotation
  .registers 4
  .line 395
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->activeResources:Lcom/bumptech/glide/load/engine/ActiveResources;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/engine/ActiveResources;->deactivate(Lcom/bumptech/glide/load/Key;)V
  .line 396
    invoke-virtual { p2 }, Lcom/bumptech/glide/load/engine/EngineResource;->isMemoryCacheable()Z
    move-result v0
    if-eqz v0, :L0
  .line 397
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->cache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;
    invoke-interface { v0, p1, p2 }, Lcom/bumptech/glide/load/engine/cache/MemoryCache;->put(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/Resource;)Lcom/bumptech/glide/load/engine/Resource;
    return-void
  :L0
  .line 399
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/Engine;->resourceRecycler:Lcom/bumptech/glide/load/engine/ResourceRecycler;
    const/4 v0, 0
    invoke-virtual { p1, p2, v0 }, Lcom/bumptech/glide/load/engine/ResourceRecycler;->recycle(Lcom/bumptech/glide/load/engine/Resource;Z)V
    return-void
.end method

.method public onResourceRemoved(Lcom/bumptech/glide/load/engine/Resource;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;)V"
    }
  .end annotation
  .registers 4
  .line 390
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->resourceRecycler:Lcom/bumptech/glide/load/engine/ResourceRecycler;
    const/4 v1, 1
    invoke-virtual { v0, p1, v1 }, Lcom/bumptech/glide/load/engine/ResourceRecycler;->recycle(Lcom/bumptech/glide/load/engine/Resource;Z)V
    return-void
.end method

.method public release(Lcom/bumptech/glide/load/engine/Resource;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 362
    instance-of v0, p1, Lcom/bumptech/glide/load/engine/EngineResource;
    if-eqz v0, :L0
  .line 363
    check-cast p1, Lcom/bumptech/glide/load/engine/EngineResource;
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/engine/EngineResource;->release()V
    return-void
  :L0
  .line 365
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Cannot release anything but an EngineResource"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public shutdown()V
  .registers 2
  .line 409
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->engineJobFactory:Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/Engine$EngineJobFactory;->shutdown()V
  .line 410
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->diskCacheProvider:Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->clearDiskCacheIfCreated()V
  .line 411
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine;->activeResources:Lcom/bumptech/glide/load/engine/ActiveResources;
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/ActiveResources;->shutdown()V
    return-void
.end method
