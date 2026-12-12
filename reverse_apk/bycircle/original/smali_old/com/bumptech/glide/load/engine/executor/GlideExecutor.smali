.class public final Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/ExecutorService;
.source "GlideExecutor.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;,
    Lcom/bumptech/glide/load/engine/executor/GlideExecutor$DefaultThreadFactory;,
    Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;
  }
.end annotation

.field private final static DEFAULT_ANIMATION_EXECUTOR_NAME:Ljava/lang/String; = "animation"

.field private final static DEFAULT_DISK_CACHE_EXECUTOR_NAME:Ljava/lang/String; = "disk-cache"

.field private final static DEFAULT_DISK_CACHE_EXECUTOR_THREADS:I = 1

.field private final static DEFAULT_SOURCE_EXECUTOR_NAME:Ljava/lang/String; = "source"

.field private final static DEFAULT_SOURCE_UNLIMITED_EXECUTOR_NAME:Ljava/lang/String; = "source-unlimited"

.field private final static KEEP_ALIVE_TIME_MS:J = 0L

.field private final static MAXIMUM_AUTOMATIC_THREAD_COUNT:I = 4

.field private final static TAG:Ljava/lang/String; = "GlideExecutor"

.field private static volatile bestThreadCount:I

.field private final delegate:Ljava/util/concurrent/ExecutorService;

.method static constructor <clinit>()V
  .registers 3
  .line 55
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    const-wide/16 v1, 10
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/TimeUnit;->toMillis(J)J
    move-result-wide v0
    sput-wide v0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->KEEP_ALIVE_TIME_MS:J
    return-void
.end method

.method constructor <init>(Ljava/util/concurrent/ExecutorService;)V
  .registers 2
  .line 214
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 215
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    return-void
.end method

.method public static calculateBestThreadCount()I
  .registers 2
  .line 305
    sget v0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->bestThreadCount:I
    if-nez v0, :L0
    const/4 v0, 4
  .line 307
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/RuntimeCompat;->availableProcessors()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    sput v0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->bestThreadCount:I
  :L0
  .line 309
    sget v0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->bestThreadCount:I
    return v0
.end method

.method public static newAnimationBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
  .registers 3
  .line 183
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->calculateBestThreadCount()I
    move-result v0
    const/4 v1, 4
    const/4 v2, 1
    if-lt v0, v1, :L0
    const/4 v0, 2
    goto :L1
  :L0
    move v0, v2
  :L1
  .line 191
    new-instance v1, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    invoke-direct { v1, v2 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;-><init>(Z)V
  .line 192
    invoke-virtual { v1, v0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setThreadCount(I)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    const-string v1, "animation"
  .line 193
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setName(Ljava/lang/String;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    return-object v0
.end method

.method public static newAnimationExecutor()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .registers 1
  .line 198
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newAnimationBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object v0
    return-object v0
.end method

.method public static newAnimationExecutor(ILcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 207
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newAnimationBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
  .line 208
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setThreadCount(I)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 209
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setUncaughtThrowableStrategy(Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 210
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object p0
    return-object p0
.end method

.method public static newDiskCacheBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
  .registers 2
  .line 74
    new-instance v0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;-><init>(Z)V
  .line 75
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setThreadCount(I)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    const-string v1, "disk-cache"
  .line 76
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setName(Ljava/lang/String;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    return-object v0
.end method

.method public static newDiskCacheExecutor()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .registers 1
  .line 81
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newDiskCacheBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object v0
    return-object v0
.end method

.method public static newDiskCacheExecutor(ILjava/lang/String;Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 102
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newDiskCacheBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
  .line 103
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setThreadCount(I)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 104
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setName(Ljava/lang/String;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 105
    invoke-virtual { p0, p2 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setUncaughtThrowableStrategy(Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 106
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object p0
    return-object p0
.end method

.method public static newDiskCacheExecutor(Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 93
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newDiskCacheBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setUncaughtThrowableStrategy(Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object p0
    return-object p0
.end method

.method public static newSourceBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
  .registers 2
  .line 119
    new-instance v0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;-><init>(Z)V
  .line 120
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->calculateBestThreadCount()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setThreadCount(I)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    const-string v1, "source"
  .line 121
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setName(Ljava/lang/String;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    return-object v0
.end method

.method public static newSourceExecutor()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .registers 1
  .line 126
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newSourceBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object v0
    return-object v0
.end method

.method public static newSourceExecutor(ILjava/lang/String;Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 144
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newSourceBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
  .line 145
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setThreadCount(I)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 146
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setName(Ljava/lang/String;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 147
    invoke-virtual { p0, p2 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setUncaughtThrowableStrategy(Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
  .line 148
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object p0
    return-object p0
.end method

.method public static newSourceExecutor(Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 135
    invoke-static { }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->newSourceBuilder()Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->setUncaughtThrowableStrategy(Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;)Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$Builder;->build()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    move-result-object p0
    return-object p0
.end method

.method public static newUnlimitedSourceExecutor()Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
  .registers 10
  .line 165
    new-instance v0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;
    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor;
    sget-wide v4, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->KEEP_ALIVE_TIME_MS:J
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v7, Ljava/util/concurrent/SynchronousQueue;
    invoke-direct { v7 }, Ljava/util/concurrent/SynchronousQueue;-><init>()V
    new-instance v8, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$DefaultThreadFactory;
    sget-object v1, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;->DEFAULT:Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;
    const/4 v2, 0
    const-string v3, "source-unlimited"
    invoke-direct { v8, v3, v1, v2 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor$DefaultThreadFactory;-><init>(Ljava/lang/String;Lcom/bumptech/glide/load/engine/executor/GlideExecutor$UncaughtThrowableStrategy;Z)V
    const v3, 2147483647
    move-object v1, v9
    invoke-direct/range { v1 .. v8 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    invoke-direct { v0, v9 }, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;-><init>(Ljava/util/concurrent/ExecutorService;)V
    return-object v0
.end method

.method public awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .registers 5
  .line 293
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1, p2, p3 }, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    move-result p1
    return p1
.end method

.method public execute(Ljava/lang/Runnable;)V
  .registers 3
  .line 220
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method public invokeAll(Ljava/util/Collection;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "+",
      "Ljava/util/concurrent/Callable<",
      "TT;>;>;)",
      "Ljava/util/List<",
      "Ljava/util/concurrent/Future<",
      "TT;>;>;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .registers 3
  .line 233
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/ExecutorService;->invokeAll(Ljava/util/Collection;)Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method public invokeAll(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "+",
      "Ljava/util/concurrent/Callable<",
      "TT;>;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")",
      "Ljava/util/List<",
      "Ljava/util/concurrent/Future<",
      "TT;>;>;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .registers 6
  .line 241
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1, p2, p3, p4 }, Ljava/util/concurrent/ExecutorService;->invokeAll(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/util/List;
    move-result-object p1
    return-object p1
.end method

.method public invokeAny(Ljava/util/Collection;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "+",
      "Ljava/util/concurrent/Callable<",
      "TT;>;>;)TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;,
      Ljava/util/concurrent/ExecutionException;
    }
  .end annotation
  .registers 3
  .line 248
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/ExecutorService;->invokeAny(Ljava/util/Collection;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public invokeAny(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "+",
      "Ljava/util/concurrent/Callable<",
      "TT;>;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;,
      Ljava/util/concurrent/ExecutionException;,
      Ljava/util/concurrent/TimeoutException;
    }
  .end annotation
  .registers 6
  .line 255
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1, p2, p3, p4 }, Ljava/util/concurrent/ExecutorService;->invokeAny(Ljava/util/Collection;JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public isShutdown()Z
  .registers 2
  .line 282
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0 }, Ljava/util/concurrent/ExecutorService;->isShutdown()Z
    move-result v0
    return v0
.end method

.method public isTerminated()Z
  .registers 2
  .line 287
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0 }, Ljava/util/concurrent/ExecutorService;->isTerminated()Z
    move-result v0
    return v0
.end method

.method public shutdown()V
  .registers 2
  .line 271
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0 }, Ljava/util/concurrent/ExecutorService;->shutdown()V
    return-void
.end method

.method public shutdownNow()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Runnable;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 277
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0 }, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Runnable;",
      ")",
      "Ljava/util/concurrent/Future<",
      "*>;"
    }
  .end annotation
  .registers 3
  .line 226
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    move-result-object p1
    return-object p1
.end method

.method public submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Runnable;",
      "TT;)",
      "Ljava/util/concurrent/Future<",
      "TT;>;"
    }
  .end annotation
  .registers 4
  .line 261
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1, p2 }, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;Ljava/lang/Object;)Ljava/util/concurrent/Future;
    move-result-object p1
    return-object p1
.end method

.method public submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/Callable<",
      "TT;>;)",
      "Ljava/util/concurrent/Future<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 266
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    move-result-object p1
    return-object p1
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 298
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/executor/GlideExecutor;->delegate:Ljava/util/concurrent/ExecutorService;
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
