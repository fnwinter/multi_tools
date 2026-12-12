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
  .line 1031
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-direct { p1 }, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V
    iput-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;
  .line 1044
    invoke-static { p6, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;->access$302(Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;)Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
  .line 1045
    iput-object p6, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mWorkQueue:Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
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
  .registers 26
    move/from16 v2, p0
    move/from16 v0, p1
    const/4 v1, -8
    const/4 v3, 1
    if-eq v2, v1, :L3
    const/4 v1, -4
    if-eq v2, v1, :L2
    const/4 v1, -2
    if-eq v2, v1, :L1
    const/4 v1, -1
    if-eq v2, v1, :L0
  .line 1023
    new-instance v8, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v6, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v6 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>()V
    new-instance v7, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "fixed("
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, ")"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v7, v1, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const-wide/16 v3, 0
    move-object v0, v8
    move/from16 v1, p0
    move/from16 v2, p0
    invoke-direct/range { v0 .. v7 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v8
  :L0
  .line 999
    new-instance v1, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    sget-object v14, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v15, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v15 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>()V
    new-instance v2, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string v3, "single"
    invoke-direct { v2, v3, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const/4 v10, 1
    const/4 v11, 1
    const-wide/16 v12, 0
    move-object v9, v1
    move-object/from16 v16, v2
    invoke-direct/range { v9 .. v16 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v1
  :L1
  .line 1005
    new-instance v1, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    sget-object v21, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v2, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v2, v3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>(Z)V
    new-instance v3, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string v4, "cached"
    invoke-direct { v3, v4, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const/16 v17, 0
    const/16 v18, 128
    const-wide/16 v19, 60
    move-object/from16 v16, v1
    move-object/from16 v22, v2
    move-object/from16 v23, v3
    invoke-direct/range { v16 .. v23 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v1
  :L2
  .line 1011
    new-instance v1, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result v2
    mul-int/lit8 v2, v2, 2
    add-int/lit8 v5, v2, 1
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result v2
    mul-int/lit8 v2, v2, 2
    add-int/lit8 v6, v2, 1
    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v10, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v10 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>()V
    new-instance v11, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string v2, "io"
    invoke-direct { v11, v2, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const-wide/16 v7, 30
    move-object v4, v1
    invoke-direct/range { v4 .. v11 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v1
  :L3
  .line 1017
    new-instance v1, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result v2
    add-int/lit8 v13, v2, 1
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$200()I
    move-result v2
    mul-int/lit8 v2, v2, 2
    add-int/lit8 v14, v2, 1
    sget-object v17, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v2, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;
    invoke-direct { v2, v3 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;-><init>(Z)V
    new-instance v3, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;
    const-string v4, "cpu"
    invoke-direct { v3, v4, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$UtilsThreadFactory;-><init>(Ljava/lang/String;I)V
    const-wide/16 v15, 30
    move-object v12, v1
    move-object/from16 v18, v2
    move-object/from16 v19, v3
    invoke-direct/range { v12 .. v19 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;-><init>(IIJLjava/util/concurrent/TimeUnit;Lcom/luck/picture/lib/thread/PictureThreadUtils$LinkedBlockingQueue4Util;Ljava/util/concurrent/ThreadFactory;)V
    return-object v1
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
    return-void
  :L0
  .line 1061
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$ThreadPoolExecutor4Util;->mSubmittedCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
  :L1
  .line 1063
    invoke-super { p0, p1 }, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
  :L2
    goto :L5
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
