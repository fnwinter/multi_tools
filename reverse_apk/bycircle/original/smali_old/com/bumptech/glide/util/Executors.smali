.class public final Lcom/bumptech/glide/util/Executors;
.super Ljava/lang/Object;
.source "Executors.java"

.field private final static DIRECT_EXECUTOR:Ljava/util/concurrent/Executor;

.field private final static MAIN_THREAD_EXECUTOR:Ljava/util/concurrent/Executor;

.method static constructor <clinit>()V
  .registers 1
  .line 15
    new-instance v0, Lcom/bumptech/glide/util/Executors$1;
    invoke-direct { v0 }, Lcom/bumptech/glide/util/Executors$1;-><init>()V
    sput-object v0, Lcom/bumptech/glide/util/Executors;->MAIN_THREAD_EXECUTOR:Ljava/util/concurrent/Executor;
  .line 22
    new-instance v0, Lcom/bumptech/glide/util/Executors$2;
    invoke-direct { v0 }, Lcom/bumptech/glide/util/Executors$2;-><init>()V
    sput-object v0, Lcom/bumptech/glide/util/Executors;->DIRECT_EXECUTOR:Ljava/util/concurrent/Executor;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static directExecutor()Ljava/util/concurrent/Executor;
  .registers 1
  .line 37
    sget-object v0, Lcom/bumptech/glide/util/Executors;->DIRECT_EXECUTOR:Ljava/util/concurrent/Executor;
    return-object v0
.end method

.method public static mainThreadExecutor()Ljava/util/concurrent/Executor;
  .registers 1
  .line 32
    sget-object v0, Lcom/bumptech/glide/util/Executors;->MAIN_THREAD_EXECUTOR:Ljava/util/concurrent/Executor;
    return-object v0
.end method

.method public static shutdownAndAwaitTermination(Ljava/util/concurrent/ExecutorService;)V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L2 } :L3
  .registers 4
  .line 43
    invoke-interface { p0 }, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
  :L0
  .line 45
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    const-wide/16 v1, 5
    invoke-interface { p0, v1, v2, v0 }, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    move-result v0
    if-nez v0, :L2
  .line 46
    invoke-interface { p0 }, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
  .line 47
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-interface { p0, v1, v2, v0 }, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 48
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "Failed to shutdown"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
    return-void
  :L3
    move-exception v0
  .line 52
    invoke-interface { p0 }, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
  .line 53
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Thread;->interrupt()V
  .line 54
    new-instance p0, Ljava/lang/RuntimeException;
    invoke-direct { p0, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw p0
.end method
