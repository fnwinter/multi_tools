.class public final Lcom/blankj/utilcode/util/ThreadUtils;
.super Ljava/lang/Object;
.source "ThreadUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/ThreadUtils$SyncValue;,
    Lcom/blankj/utilcode/util/ThreadUtils$Task;,
    Lcom/blankj/utilcode/util/ThreadUtils$SimpleTask;,
    Lcom/blankj/utilcode/util/ThreadUtils$UtilsThreadFactory;,
    Lcom/blankj/utilcode/util/ThreadUtils$LinkedBlockingQueue4Util;,
    Lcom/blankj/utilcode/util/ThreadUtils$ThreadPoolExecutor4Util;
  }
.end annotation

.field private final static CPU_COUNT:I = 0

.field private final static HANDLER:Landroid/os/Handler;

.field private final static TASK_POOL_MAP:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task;",
      "Ljava/util/concurrent/ExecutorService;",
      ">;"
    }
  .end annotation
.end field

.field private final static TIMER:Ljava/util/Timer;

.field private final static TYPE_CACHED:B = -2t

.field private final static TYPE_CPU:B = -8t

.field private final static TYPE_IO:B = -4t

.field private final static TYPE_PRIORITY_POOLS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/util/concurrent/ExecutorService;",
      ">;>;"
    }
  .end annotation
.end field

.field private final static TYPE_SINGLE:B = -1t

.field private static sDeliver:Ljava/util/concurrent/Executor;

.method static constructor <clinit>()V
  .registers 2
  .line 39
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->HANDLER:Landroid/os/Handler;
  .line 41
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->TYPE_PRIORITY_POOLS:Ljava/util/Map;
  .line 43
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
  .line 45
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Runtime;->availableProcessors()I
    move-result v0
    sput v0, Lcom/blankj/utilcode/util/ThreadUtils;->CPU_COUNT:I
  .line 46
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->TIMER:Ljava/util/Timer;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$200()I
  .registers 1
  .line 37
    sget v0, Lcom/blankj/utilcode/util/ThreadUtils;->CPU_COUNT:I
    return v0
.end method

.method static synthetic access$600()Ljava/util/concurrent/Executor;
  .registers 1
  .line 37
    invoke-static { }, Lcom/blankj/utilcode/util/ThreadUtils;->getGlobalDeliver()Ljava/util/concurrent/Executor;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$700()Ljava/util/Map;
  .registers 1
  .line 37
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
    return-object v0
.end method

.method public static cancel(Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .registers 1
    if-nez p0, :L0
    return-void
  :L0
  .line 867
    invoke-virtual { p0 }, Lcom/blankj/utilcode/util/ThreadUtils$Task;->cancel()V
    return-void
.end method

.method public static cancel(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task;",
      ">;)V"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L3
  .line 889
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 890
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/ThreadUtils$Task;
    if-nez v0, :L2
    goto :L1
  :L2
  .line 892
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/ThreadUtils$Task;->cancel()V
    goto :L1
  :L3
    return-void
.end method

.method public static cancel(Ljava/util/concurrent/ExecutorService;)V
  .registers 4
  .line 902
    instance-of v0, p0, Lcom/blankj/utilcode/util/ThreadUtils$ThreadPoolExecutor4Util;
    if-eqz v0, :L2
  .line 903
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 904
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    if-ne v2, p0, :L0
  .line 905
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/ThreadUtils$Task;
    invoke-static { v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->cancel(Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    goto :L0
  :L1
    return-void
  :L2
  .line 909
    const-string p0, "ThreadUtils"
    const-string v0, "The executorService is not ThreadUtils's pool."
    invoke-static { p0, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static varargs cancel([Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .registers 4
    if-eqz p0, :L4
  .line 876
    array-length v0, p0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 877
    array-length v0, p0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L4
    aget-object v2, p0, v1
    if-nez v2, :L2
    goto :L3
  :L2
  .line 879
    invoke-virtual { v2 }, Lcom/blankj/utilcode/util/ThreadUtils$Task;->cancel()V
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    return-void
.end method

.method private static execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 9
    const-wide/16 v4, 0
    const/4 v6, 0
    const-wide/16 v2, 0
    move-object v0, p0
    move-object v1, p1
  .line 923
    invoke-static/range { v0 .. v6 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method private static execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 10
  .line 943
    sget-object v1, Lcom/blankj/utilcode/util/ThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
    monitor-enter v1
  :L0
  .line 944
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L1
  .line 945
    const-string p0, "ThreadUtils"
    const-string p1, "Task can only be executed once."
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 946
    monitor-exit v1
    return-void
  :L1
  .line 948
    invoke-interface { v1, p1, p0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 949
    monitor-exit v1
  :L2
    const-wide/16 v0, 0
    cmp-long v2, p4, v0
    if-nez v2, :L4
    cmp-long p4, p2, v0
    if-nez p4, :L3
  .line 952
    invoke-interface { p0, p1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
  :L3
  .line 954
    new-instance p4, Lcom/blankj/utilcode/util/ThreadUtils$1;
    invoke-direct { p4, p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils$1;-><init>(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .line 960
    sget-object p0, Lcom/blankj/utilcode/util/ThreadUtils;->TIMER:Ljava/util/Timer;
    invoke-virtual { p6, p2, p3 }, Ljava/util/concurrent/TimeUnit;->toMillis(J)J
    move-result-wide p1
    invoke-virtual { p0, p4, p1, p2 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    return-void
  :L4
    const/4 v0, 1
  .line 963
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/ThreadUtils$Task;->access$000(Lcom/blankj/utilcode/util/ThreadUtils$Task;Z)V
    move-object v0, p1
  .line 964
    new-instance p1, Lcom/blankj/utilcode/util/ThreadUtils$2;
    invoke-direct { p1, p0, v0 }, Lcom/blankj/utilcode/util/ThreadUtils$2;-><init>(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .line 970
    sget-object p0, Lcom/blankj/utilcode/util/ThreadUtils;->TIMER:Ljava/util/Timer;
    invoke-virtual { p6, p2, p3 }, Ljava/util/concurrent/TimeUnit;->toMillis(J)J
    move-result-wide p2
    invoke-virtual { p6, p4, p5 }, Ljava/util/concurrent/TimeUnit;->toMillis(J)J
    move-result-wide p4
    invoke-virtual/range { p0 .. p5 }, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V
    return-void
  :L5
    move-exception v0
    move-object p0, v0
  :L6
  .line 949
    monitor-exit v1
  :L7
    throw p0
.end method

.method private static executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 938
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCached(Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -2
  .line 452
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCached(Lcom/blankj/utilcode/util/ThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -2
  .line 464
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -2
  .line 540
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -2
  .line 559
    invoke-static { v0, p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 558
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -2
  .line 508
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -2
  .line 524
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -2
  .line 478
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -2
  .line 494
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpu(Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -8
  .line 688
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCpu(Lcom/blankj/utilcode/util/ThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -8
  .line 700
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -8
  .line 776
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -8
  .line 795
    invoke-static { v0, p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 794
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -8
  .line 744
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -8
  .line 760
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -8
  .line 714
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -8
  .line 730
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCustom(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
  .line 807
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCustomAtFixRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 857
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCustomAtFixRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const-wide/16 v2, 0
    move-object v0, p0
    move-object v1, p1
    move-wide v4, p2
    move-object v6, p4
  .line 839
    invoke-static/range { v0 .. v6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCustomWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 823
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixed(ILcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
  .line 204
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByFixed(ILcom/blankj/utilcode/util/ThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
  .line 218
    invoke-static { p0, p2 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 304
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 8
  .line 324
    invoke-static { p0, p7 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
  .line 268
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    const-wide/16 v2, 0
    move-object v1, p1
    move-wide v4, p2
    move-object v6, p4
    invoke-static/range { v0 .. v6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
  .line 286
    invoke-static { p0, p5 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    const-wide/16 v2, 0
    move-object v1, p1
    move-wide v4, p2
    move-object v6, p4
    invoke-static/range { v0 .. v6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedWithDelay(ILcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 234
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedWithDelay(ILcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
  .line 252
    invoke-static { p0, p5 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIo(Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -4
  .line 570
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByIo(Lcom/blankj/utilcode/util/ThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -4
  .line 582
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -4
  .line 658
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -4
  .line 677
    invoke-static { v0, p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 676
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -4
  .line 626
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -4
  .line 642
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -4
  .line 596
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -4
  .line 612
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingle(Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -1
  .line 334
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeBySingle(Lcom/blankj/utilcode/util/ThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -1
  .line 346
    invoke-static { v0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -1
  .line 422
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -1
  .line 441
    invoke-static { v0, p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 440
    invoke-static/range { p0 .. p6 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -1
  .line 390
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -1
  .line 406
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -1
  .line 360
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleWithDelay(Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -1
  .line 376
    invoke-static { v0, p4 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/blankj/utilcode/util/ThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method private static executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/blankj/utilcode/util/ThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const-wide/16 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-wide v2, p2
    move-object v6, p4
  .line 930
    invoke-static/range { v0 .. v6 }, Lcom/blankj/utilcode/util/ThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/blankj/utilcode/util/ThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static getCachedPool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -2
  .line 137
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getCachedPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -2
  .line 149
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getCpuPool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -8
  .line 181
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getCpuPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -8
  .line 193
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getFixedPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 1
  .line 89
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getFixedPool(II)Ljava/util/concurrent/ExecutorService;
  .registers 2
  .line 103
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method private static getGlobalDeliver()Ljava/util/concurrent/Executor;
  .registers 1
  .line 1381
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
    if-nez v0, :L0
  .line 1382
    new-instance v0, Lcom/blankj/utilcode/util/ThreadUtils$3;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/ThreadUtils$3;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
  :L0
  .line 1389
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
    return-object v0
.end method

.method public static getIoPool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -4
  .line 159
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getIoPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -4
  .line 170
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getMainHandler()Landroid/os/Handler;
  .registers 1
  .line 65
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->HANDLER:Landroid/os/Handler;
    return-object v0
.end method

.method private static getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, 5
  .line 975
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method private static getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
  .catchall { :L0 .. :L4 } :L3
  .registers 5
  .line 979
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->TYPE_PRIORITY_POOLS:Ljava/util/Map;
    monitor-enter v0
  :L0
  .line 981
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map;
    if-nez v1, :L1
  .line 983
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v1 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
  .line 984
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils$ThreadPoolExecutor4Util;->access$100(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v2
  .line 985
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v1, p1, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 986
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v0, p0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L1
  .line 988
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/concurrent/ExecutorService;
    if-nez v2, :L2
  .line 990
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/ThreadUtils$ThreadPoolExecutor4Util;->access$100(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v2
  .line 991
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v1, p0, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 994
    monitor-exit v0
    return-object v2
  :L3
    move-exception p0
  .line 995
    monitor-exit v0
  :L4
    throw p0
.end method

.method public static getSinglePool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -1
  .line 114
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getSinglePool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -1
  .line 126
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/ThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static isMainThread()Z
  .registers 2
  .line 61
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    if-ne v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public static runOnUiThread(Ljava/lang/Runnable;)V
  .registers 3
  .line 69
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    if-ne v0, v1, :L0
  .line 70
    invoke-interface { p0 }, Ljava/lang/Runnable;->run()V
    return-void
  :L0
  .line 72
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->HANDLER:Landroid/os/Handler;
    invoke-virtual { v0, p0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public static runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .registers 4
  .line 77
    sget-object v0, Lcom/blankj/utilcode/util/ThreadUtils;->HANDLER:Landroid/os/Handler;
    invoke-virtual { v0, p0, p1, p2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public static setDeliver(Ljava/util/concurrent/Executor;)V
  .registers 1
  .line 919
    sput-object p0, Lcom/blankj/utilcode/util/ThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
    return-void
.end method
