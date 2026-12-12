.class final Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
.super Ljava/util/concurrent/ThreadPoolExecutor;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "ThreadPoolExecutor4Util"
.end annotation

.field private final mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private mWorkQueue:Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;

.method constructor <init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
  .registers 8
  .line 1039
    invoke-direct/range { p0 .. p7 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    move-object p1, p0
  .line 1031
    new-instance p2, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct { p2 }, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    iput-object p2, p1, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;
  .line 1044
    invoke-static { p6, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;->access$302(Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;)Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
  .line 1045
    iput-object p6, p1, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mWorkQueue:Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    return-void
.end method

.method static synthetic access$100(II)Ljava/util/concurrent/ExecutorService;
  .registers 2
  .line 994
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->createPool(II)Ljava/util/concurrent/ExecutorService;
    move-result-object p0
    return-object p0
.end method

.method private static createPool(II)Ljava/util/concurrent/ExecutorService;
  .registers 15
    const/4 v0, -8
    const/4 v1, 1
    if-eq p0, v0, :L3
    const/4 v0, -4
    if-eq p0, v0, :L2
    const/4 v0, -2
    if-eq p0, v0, :L1
    const/4 v0, -1
    if-eq p0, v0, :L0
  .line 1023
    new-instance v1, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v7, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>()V
    new-instance v8, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "fixed("
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ")"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v8, v0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const-wide/16 v4, 0
    move v3, p0
    move v2, p0
    invoke-direct/range { v1 .. v8 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v1
  :L0
  .line 999
    new-instance v2, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v8, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v8 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>()V
    new-instance v9, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string p0, "single"
    invoke-direct { v9, p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const/4 v3, 1
    const/4 v4, 1
    const-wide/16 v5, 0
    invoke-direct/range { v2 .. v9 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v2
  :L1
  .line 1005
    new-instance v3, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    sget-object v8, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v9, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v9, v1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>(Z)V
    new-instance v10, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string p0, "cached"
    invoke-direct { v10, p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const/4 v4, 0
    const/16 v5, 128
    const-wide/16 v6, 60
    invoke-direct/range { v3 .. v10 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v3
  :L2
  .line 1011
    new-instance v4, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result p0
    mul-int/lit8 p0, p0, 2
    add-int/lit8 v5, p0, 1
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result p0
    mul-int/lit8 p0, p0, 2
    add-int/lit8 v6, p0, 1
    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v10, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v10 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>()V
    new-instance v11, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string p0, "io"
    invoke-direct { v11, p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const-wide/16 v7, 30
    invoke-direct/range { v4 .. v11 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v4
  :L3
  .line 1017
    new-instance v5, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result p0
    add-int/lit8 v6, p0, 1
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result p0
    mul-int/lit8 p0, p0, 2
    add-int/lit8 v7, p0, 1
    sget-object v10, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v11, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v11, v1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>(Z)V
    new-instance v12, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string p0, "cpu"
    invoke-direct { v12, p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const-wide/16 v8, 30
    invoke-direct/range { v5 .. v12 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v5
.end method

.method private getSubmittedCount()I
  .registers 2
  .line 1049
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v0
    return v0
.end method

.method protected afterExecute(Ljava/lang/Runnable;Ljava/lang/Throwable;)V
  .registers 4
  .line 1054
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I
  .line 1055
    invoke-super { p0, p1, p2 }, Ljava/util/concurrent/ThreadPoolExecutor;->afterExecute(Ljava/lang/Runnable;Ljava/lang/Throwable;)V
    return-void
.end method

.method public execute(Ljava/lang/Runnable;)V
  .catch Ljava/util/concurrent/RejectedExecutionException; { :L1 .. :L2 } :L4
  .catchall { :L1 .. :L2 } :L3
  .registers 4
  .line 1060
    invoke-virtual { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->isShutdown()Z
    move-result v0
    if-eqz v0, :L0
    goto :L5
  :L0
  .line 1061
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
  :L1
  .line 1063
    invoke-super { p0, p1 }, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
  :L2
    return-void
  :L3
  .line 1068
    iget-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { p1 }, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I
    goto :L5
  :L4
  .line 1065
    const-string v0, "ThreadUtils"
    const-string v1, "This will not happen!"
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 1066
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mWorkQueue:Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;->offer(Ljava/lang/Runnable;)Z
  :L5
    return-void
.end method
