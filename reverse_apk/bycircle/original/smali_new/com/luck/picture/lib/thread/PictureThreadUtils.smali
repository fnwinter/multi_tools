.class public final Lcom/luck/picture/lib/thread/PictureThreadUtils;
.super Ljava/lang/Object;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;,
    Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;,
    Lcom/luck/picture/lib/thread/PictureThreadUtils$SyncValue;,
    Lcom/luck/picture/lib/thread/PictureThreadUtils$SimpleTask;,
    Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;,
    Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
  }
.end annotation

.field private final static CPU_COUNT:I = 0

.field private final static HANDLER:Landroid/os/Handler;

.field private final static TASK_POOL_MAP:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;",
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
  .line 35
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->HANDLER:Landroid/os/Handler;
  .line 37
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TYPE_PRIORITY_POOLS:Ljava/util/Map;
  .line 39
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    sput-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
  .line 41
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Runtime;->availableProcessors()I
    move-result v0
    sput v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->CPU_COUNT:I
  .line 42
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    sput-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TIMER:Ljava/util/Timer;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$200()I
  .registers 1
  .line 34
    sget v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->CPU_COUNT:I
    return v0
.end method

.method static synthetic access$600()Ljava/util/concurrent/Executor;
  .registers 1
  .line 34
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getGlobalDeliver()Ljava/util/concurrent/Executor;
    move-result-object v0
    return-object v0
.end method

.method static synthetic access$700()Ljava/util/Map;
  .registers 1
  .line 34
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
    return-object v0
.end method

.method public static cancel(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .registers 1
    if-nez p0, :L0
    return-void
  :L0
  .line 863
    invoke-virtual { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->cancel()V
    return-void
.end method

.method public static cancel(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;",
      ">;)V"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L3
  .line 885
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 886
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    if-nez v0, :L2
    goto :L1
  :L2
  .line 888
    invoke-virtual { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->cancel()V
    goto :L1
  :L3
    return-void
.end method

.method public static cancel(Ljava/util/concurrent/ExecutorService;)V
  .registers 4
  .line 898
    instance-of v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    if-eqz v0, :L2
  .line 899
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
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
  .line 900
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    if-ne v2, p0, :L0
  .line 901
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
    invoke-static { v1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->cancel(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    goto :L0
  :L1
    return-void
  :L2
  .line 905
    const-string p0, "ThreadUtils"
    const-string v0, "The executorService is not ThreadUtils's pool."
    invoke-static { p0, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public static varargs cancel([Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .registers 4
    if-eqz p0, :L4
  .line 872
    array-length v0, p0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 873
    array-length v0, p0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L4
    aget-object v2, p0, v1
    if-nez v2, :L2
    goto :L3
  :L2
  .line 875
    invoke-virtual { v2 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->cancel()V
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    return-void
.end method

.method private static execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 9
    const-wide/16 v4, 0
    const/4 v6, 0
    const-wide/16 v2, 0
    move-object v0, p0
    move-object v1, p1
  .line 919
    invoke-static/range { v0 .. v6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method private static execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 10
  .line 939
    sget-object v1, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TASK_POOL_MAP:Ljava/util/Map;
    monitor-enter v1
  :L0
  .line 940
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L1
  .line 941
    const-string p0, "ThreadUtils"
    const-string p1, "Task can only be executed once."
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 942
    monitor-exit v1
    return-void
  :L1
  .line 944
    invoke-interface { v1, p1, p0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 945
    monitor-exit v1
  :L2
    const-wide/16 v0, 0
    cmp-long v2, p4, v0
    if-nez v2, :L4
    cmp-long p4, p2, v0
    if-nez p4, :L3
  .line 948
    invoke-interface { p0, p1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
  :L3
  .line 950
    new-instance p4, Lcom/luck/picture/lib/thread/PictureThreadUtils$1;
    invoke-direct { p4, p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$1;-><init>(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .line 956
    sget-object p0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TIMER:Ljava/util/Timer;
    invoke-virtual { p6, p2, p3 }, Ljava/util/concurrent/TimeUnit;->toMillis(J)J
    move-result-wide p1
    invoke-virtual { p0, p4, p1, p2 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    return-void
  :L4
    const/4 v0, 1
  .line 959
    invoke-static { p1, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->access$000(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;Z)V
    move-object v0, p1
  .line 960
    new-instance p1, Lcom/luck/picture/lib/thread/PictureThreadUtils$2;
    invoke-direct { p1, p0, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$2;-><init>(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .line 966
    sget-object p0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TIMER:Ljava/util/Timer;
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
  .line 945
    monitor-exit v1
  :L7
    throw p0
.end method

.method private static executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 934
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCached(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -2
  .line 448
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCached(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -2
  .line 460
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -2
  .line 536
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -2
  .line 555
    invoke-static { v0, p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 554
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -2
  .line 504
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -2
  .line 520
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -2
  .line 474
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCachedWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -2
  .line 490
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpu(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -8
  .line 684
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCpu(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -8
  .line 696
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -8
  .line 772
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -8
  .line 791
    invoke-static { v0, p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 790
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -8
  .line 740
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -8
  .line 756
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -8
  .line 710
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCpuWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -8
  .line 726
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCustom(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
  .line 803
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByCustomAtFixRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 853
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCustomAtFixRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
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
  .line 835
    invoke-static/range { v0 .. v6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByCustomWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 819
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixed(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
  .line 200
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByFixed(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
  .line 214
    invoke-static { p0, p2 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 300
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 8
  .line 320
    invoke-static { p0, p7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
  .line 264
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    const-wide/16 v2, 0
    move-object v1, p1
    move-wide v4, p2
    move-object v6, p4
    invoke-static/range { v0 .. v6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedAtFixRate(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
  .line 282
    invoke-static { p0, p5 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    const-wide/16 v2, 0
    move-object v1, p1
    move-wide v4, p2
    move-object v6, p4
    invoke-static/range { v0 .. v6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedWithDelay(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 230
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByFixedWithDelay(ILcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
  .line 248
    invoke-static { p0, p5 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIo(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -4
  .line 566
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByIo(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -4
  .line 578
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -4
  .line 654
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -4
  .line 673
    invoke-static { v0, p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 672
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -4
  .line 622
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -4
  .line 638
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -4
  .line 592
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeByIoWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -4
  .line 608
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingle(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
    const/4 v0, -1
  .line 330
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeBySingle(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;I)V"
    }
  .end annotation
  .registers 3
    const/4 v0, -1
  .line 342
    invoke-static { v0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-static { p1, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 14
    const/4 v0, -1
  .line 418
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    move-object v2, p0
    move-wide v3, p1
    move-wide v5, p3
    move-object v7, p5
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;JJ",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 10
    const/4 v0, -1
  .line 437
    invoke-static { v0, p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p6
    move-wide v1, p1
    move-object p1, p0
    move-object p0, p6
    move-object p6, p5
    move-wide p4, p3
    move-wide p2, v1
  .line 436
    invoke-static/range { p0 .. p6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 12
    const/4 v0, -1
  .line 386
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleAtFixRate(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 13
    const/4 v0, -1
  .line 402
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v1
    const-wide/16 v3, 0
    move-object v2, p0
    move-wide v5, p1
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeAtFixedRate(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      ")V"
    }
  .end annotation
  .registers 5
    const/4 v0, -1
  .line 356
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    invoke-static { v0, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static executeBySingleWithDelay(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;J",
      "Ljava/util/concurrent/TimeUnit;",
      "I)V"
    }
  .end annotation
  .registers 6
    const/4 v0, -1
  .line 372
    invoke-static { v0, p4 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p4
    invoke-static { p4, p0, p1, p2, p3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method private static executeWithDelay(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JLjava/util/concurrent/TimeUnit;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/concurrent/ExecutorService;",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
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
  .line 926
    invoke-static/range { v0 .. v6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->execute(Ljava/util/concurrent/ExecutorService;Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;JJLjava/util/concurrent/TimeUnit;)V
    return-void
.end method

.method public static getCachedPool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -2
  .line 133
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getCachedPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -2
  .line 145
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getCpuPool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -8
  .line 177
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getCpuPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -8
  .line 189
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getFixedPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 1
  .line 85
    invoke-static { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getFixedPool(II)Ljava/util/concurrent/ExecutorService;
  .registers 2
  .line 99
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method private static getGlobalDeliver()Ljava/util/concurrent/Executor;
  .registers 1
  .line 1377
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
    if-nez v0, :L0
  .line 1378
    new-instance v0, Lcom/luck/picture/lib/thread/PictureThreadUtils$3;
    invoke-direct { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$3;-><init>()V
    sput-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
  :L0
  .line 1385
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
    return-object v0
.end method

.method public static getIoPool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -4
  .line 155
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getIoPool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -4
  .line 166
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static getMainHandler()Landroid/os/Handler;
  .registers 1
  .line 61
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->HANDLER:Landroid/os/Handler;
    return-object v0
.end method

.method private static getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, 5
  .line 971
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method private static getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
  .catchall { :L0 .. :L4 } :L3
  .registers 5
  .line 975
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->TYPE_PRIORITY_POOLS:Ljava/util/Map;
    monitor-enter v0
  :L0
  .line 977
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map;
    if-nez v1, :L1
  .line 979
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v1 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
  .line 980
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->access$100(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v2
  .line 981
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v1, p1, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 982
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v0, p0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L2
  :L1
  .line 984
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/concurrent/ExecutorService;
    if-nez v2, :L2
  .line 986
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->access$100(II)Ljava/util/concurrent/ExecutorService;
    move-result-object v2
  .line 987
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v1, p0, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 990
    monitor-exit v0
    return-object v2
  :L3
    move-exception p0
  .line 991
    monitor-exit v0
  :L4
    throw p0
.end method

.method public static getSinglePool()Ljava/util/concurrent/ExecutorService;
  .registers 1
    const/4 v0, -1
  .line 110
    invoke-static { v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(I)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    return-object v0
.end method

.method public static getSinglePool(I)Ljava/util/concurrent/ExecutorService;
  .registers 2
    const/4 v0, -1
  .line 122
    invoke-static { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->getPoolByTypeAndPriority(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method public static isInUiThread()Z
  .registers 2
  .line 57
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
  .line 65
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    if-ne v0, v1, :L0
  .line 66
    invoke-interface { p0 }, Ljava/lang/Runnable;->run()V
    return-void
  :L0
  .line 68
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->HANDLER:Landroid/os/Handler;
    invoke-virtual { v0, p0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public static runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .registers 4
  .line 73
    sget-object v0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->HANDLER:Landroid/os/Handler;
    invoke-virtual { v0, p0, p1, p2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public static setDeliver(Ljava/util/concurrent/Executor;)V
  .registers 1
  .line 915
    sput-object p0, Lcom/luck/picture/lib/thread/PictureThreadUtils;->sDeliver:Ljava/util/concurrent/Executor;
    return-void
.end method
