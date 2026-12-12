.class public abstract Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PictureThreadUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/thread/PictureThreadUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Task"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Ljava/lang/Runnable;"
  }
.end annotation

.field private final static CANCELLED:I = 4

.field private final static COMPLETING:I = 3

.field private final static EXCEPTIONAL:I = 2

.field private final static INTERRUPTED:I = 5

.field private final static NEW:I = 0

.field private final static RUNNING:I = 1

.field private final static TIMEOUT:I = 6

.field private deliver:Ljava/util/concurrent/Executor;

.field private volatile isSchedule:Z

.field private mTimeoutListener:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;

.field private mTimeoutMillis:J

.field private mTimer:Ljava/util/Timer;

.field private volatile runner:Ljava/lang/Thread;

.field private final state:Ljava/util/concurrent/atomic/AtomicInteger;

.method public constructor <init>()V
  .registers 3
  .line 1164
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1174
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V
    iput-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;Z)V
  .registers 2
  .line 1164
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->setSchedule(Z)V
    return-void
.end method

.method static synthetic access$400(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
  .registers 1
  .line 1164
    iget-object p0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimeoutListener:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
    return-object p0
.end method

.method static synthetic access$500(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
  .registers 1
  .line 1164
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->timeout()V
    return-void
.end method

.method private getDeliver()Ljava/util/concurrent/Executor;
  .registers 2
  .line 1318
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->deliver:Ljava/util/concurrent/Executor;
    if-nez v0, :L0
  .line 1319
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$600()Ljava/util/concurrent/Executor;
    move-result-object v0
  :L0
    return-object v0
.end method

.method private setSchedule(Z)V
  .registers 2
  .line 1314
    iput-boolean p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->isSchedule:Z
    return-void
.end method

.method private timeout()V
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 4
  .line 1281
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    monitor-enter v0
  :L0
  .line 1282
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v1
    const/4 v2, 1
    if-le v1, v2, :L1
    monitor-exit v0
    return-void
  :L1
  .line 1283
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v2, 6
    invoke-virtual { v1, v2 }, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V
  .line 1284
    monitor-exit v0
  :L2
  .line 1285
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->runner:Ljava/lang/Thread;
    if-eqz v0, :L3
  .line 1286
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->runner:Ljava/lang/Thread;
    invoke-virtual { v0 }, Ljava/lang/Thread;->interrupt()V
  :L3
    return-void
  :L4
    move-exception v1
  :L5
  .line 1284
    monitor-exit v0
  :L6
    throw v1
.end method

.method public cancel()V
  .registers 2
    const/4 v0, 1
  .line 1257
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->cancel(Z)V
    return-void
.end method

.method public cancel(Z)V
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 5
  .line 1261
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    monitor-enter v0
  :L0
  .line 1262
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v1
    const/4 v2, 1
    if-le v1, v2, :L1
    monitor-exit v0
    return-void
  :L1
  .line 1263
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v2, 4
    invoke-virtual { v1, v2 }, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V
  .line 1264
    monitor-exit v0
  :L2
    if-eqz p1, :L3
  .line 1266
    iget-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->runner:Ljava/lang/Thread;
    if-eqz p1, :L3
  .line 1267
    iget-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->runner:Ljava/lang/Thread;
    invoke-virtual { p1 }, Ljava/lang/Thread;->interrupt()V
  :L3
  .line 1271
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->getDeliver()Ljava/util/concurrent/Executor;
    move-result-object p1
    new-instance v0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$5;
    invoke-direct { v0, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$5;-><init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    invoke-interface { p1, v0 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    return-void
  :L4
    move-exception p1
  :L5
  .line 1264
    monitor-exit v0
  :L6
    throw p1
.end method

.method public abstract doInBackground()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
.end method

.method public isCanceled()Z
  .registers 3
  .line 1292
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v0
    const/4 v1, 4
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isDone()Z
  .registers 3
  .line 1296
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v0
    const/4 v1, 1
    if-le v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method public abstract onCancel()V
.end method

.method protected onDone()V
  .registers 2
  .line 1326
    invoke-static { }, Lcom/luck/picture/lib/thread/PictureThreadUtils;->access$700()Ljava/util/Map;
    move-result-object v0
    invoke-interface { v0, p0 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 1327
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimer:Ljava/util/Timer;
    if-eqz v0, :L0
  .line 1328
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
    const/4 v0, 0
  .line 1329
    iput-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimer:Ljava/util/Timer;
  .line 1330
    iput-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimeoutListener:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
  :L0
    return-void
.end method

.method public abstract onFail(Ljava/lang/Throwable;)V
.end method

.method public abstract onSuccess(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
.end method

.method public run()V
  .catch Ljava/lang/InterruptedException; { :L4 .. :L8 } :L11
  .catchall { :L4 .. :L8 } :L9
  .registers 6
  .line 1195
    iget-boolean v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->isSchedule:Z
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L2
  .line 1196
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->runner:Ljava/lang/Thread;
    if-nez v0, :L1
  .line 1197
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 1198
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->runner:Ljava/lang/Thread;
  .line 1199
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimeoutListener:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
    if-eqz v0, :L4
  .line 1200
    const-string v0, "ThreadUtils"
    const-string v1, "Scheduled task doesn't support timeout."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L4
  :L1
  .line 1203
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v0
    if-eq v0, v2, :L4
    return-void
  :L2
  .line 1206
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z
    move-result v0
    if-nez v0, :L3
    return-void
  :L3
  .line 1207
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->runner:Ljava/lang/Thread;
  .line 1208
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimeoutListener:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
    if-eqz v0, :L4
  .line 1209
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimer:Ljava/util/Timer;
  .line 1210
    new-instance v1, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$1;-><init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;)V
    iget-wide v3, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimeoutMillis:J
    invoke-virtual { v0, v1, v3, v4 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
  :L4
  .line 1223
    invoke-virtual { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->doInBackground()Ljava/lang/Object;
    move-result-object v0
  .line 1224
    iget-boolean v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->isSchedule:Z
    if-eqz v1, :L6
  .line 1225
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-virtual { v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v1
    if-eq v1, v2, :L5
    return-void
  :L5
  .line 1226
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->getDeliver()Ljava/util/concurrent/Executor;
    move-result-object v1
    new-instance v3, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$2;
    invoke-direct { v3, p0, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$2;-><init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;Ljava/lang/Object;)V
    invoke-interface { v1, v3 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    goto :L12
  :L6
  .line 1233
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v3, 3
    invoke-virtual { v1, v2, v3 }, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z
    move-result v1
    if-nez v1, :L7
    return-void
  :L7
  .line 1234
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->getDeliver()Ljava/util/concurrent/Executor;
    move-result-object v1
    new-instance v3, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$3;
    invoke-direct { v3, p0, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$3;-><init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;Ljava/lang/Object;)V
    invoke-interface { v1, v3 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
  :L8
    goto :L12
  :L9
    move-exception v0
  .line 1245
    iget-object v1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v3, 2
    invoke-virtual { v1, v2, v3 }, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z
    move-result v1
    if-nez v1, :L10
    return-void
  :L10
  .line 1246
    invoke-direct { p0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->getDeliver()Ljava/util/concurrent/Executor;
    move-result-object v1
    new-instance v2, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;
    invoke-direct { v2, p0, v0 }, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$4;-><init>(Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;Ljava/lang/Throwable;)V
    invoke-interface { v1, v2 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    goto :L12
  :L11
  .line 1243
    iget-object v0, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->state:Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v1, 4
    const/4 v2, 5
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z
  :L12
    return-void
.end method

.method public setDeliver(Ljava/util/concurrent/Executor;)Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Executor;",
      ")",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 1300
    iput-object p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->deliver:Ljava/util/concurrent/Executor;
    return-object p0
.end method

.method public setTimeout(JLcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;)Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;",
      ")",
      "Lcom/luck/picture/lib/thread/PictureThreadUtils$Task<",
      "TT;>;"
    }
  .end annotation
  .registers 4
  .line 1308
    iput-wide p1, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimeoutMillis:J
  .line 1309
    iput-object p3, p0, Lcom/luck/picture/lib/thread/PictureThreadUtils$Task;->mTimeoutListener:Lcom/luck/picture/lib/thread/PictureThreadUtils$Task$OnTimeoutListener;
    return-object p0
.end method
