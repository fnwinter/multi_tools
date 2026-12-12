.class public Lcom/bumptech/glide/request/RequestFutureTarget;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/FutureTarget;
.implements Lcom/bumptech/glide/request/RequestListener;
.source "RequestFutureTarget.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<R:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/request/FutureTarget<",
    "TR;>;",
    "Lcom/bumptech/glide/request/RequestListener<",
    "TR;>;"
  }
.end annotation

.field private final static DEFAULT_WAITER:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;

.field private final assertBackgroundThread:Z

.field private exception:Lcom/bumptech/glide/load/engine/GlideException;

.field private final height:I

.field private isCancelled:Z

.field private loadFailed:Z

.field private request:Lcom/bumptech/glide/request/Request;

.field private resource:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TR;"
    }
  .end annotation
.end field

.field private resultReceived:Z

.field private final waiter:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;

.field private final width:I

.method static constructor <clinit>()V
  .registers 1
  .line 53
    new-instance v0, Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    invoke-direct { v0 }, Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;-><init>()V
    sput-object v0, Lcom/bumptech/glide/request/RequestFutureTarget;->DEFAULT_WAITER:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    return-void
.end method

.method public constructor <init>(II)V
  .registers 5
    const/4 v0, 1
  .line 84
    sget-object v1, Lcom/bumptech/glide/request/RequestFutureTarget;->DEFAULT_WAITER:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/bumptech/glide/request/RequestFutureTarget;-><init>(IIZLcom/bumptech/glide/request/RequestFutureTarget$Waiter;)V
    return-void
.end method

.method constructor <init>(IIZLcom/bumptech/glide/request/RequestFutureTarget$Waiter;)V
  .registers 5
  .line 87
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 88
    iput p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->width:I
  .line 89
    iput p2, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->height:I
  .line 90
    iput-boolean p3, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->assertBackgroundThread:Z
  .line 91
    iput-object p4, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->waiter:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    return-void
.end method

.method private declared-synchronized doGet(Ljava/lang/Long;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Long;",
      ")TR;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/util/concurrent/ExecutionException;,
      Ljava/lang/InterruptedException;,
      Ljava/util/concurrent/TimeoutException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L15
  .catchall { :L4 .. :L8 } :L15
  .catchall { :L9 .. :L16 } :L15
  .registers 6
    monitor-enter p0
  :L0
  .line 191
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->assertBackgroundThread:Z
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/RequestFutureTarget;->isDone()Z
    move-result v0
    if-nez v0, :L1
  .line 192
    invoke-static { }, Lcom/bumptech/glide/util/Util;->assertBackgroundThread()V
  :L1
  .line 195
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->isCancelled:Z
    if-nez v0, :L14
  .line 197
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->loadFailed:Z
    if-nez v0, :L13
  .line 199
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->resultReceived:Z
    if-eqz v0, :L3
  .line 200
    iget-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->resource:Ljava/lang/Object;
  :L2
    monitor-exit p0
    return-object p1
  :L3
    const-wide/16 v0, 0
    if-nez p1, :L5
  :L4
  .line 204
    iget-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->waiter:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    invoke-virtual { p1, p0, v0, v1 }, Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;->waitForTimeout(Ljava/lang/Object;J)V
    goto :L7
  :L5
  .line 205
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v2
    cmp-long v0, v2, v0
    if-lez v0, :L7
  .line 206
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 207
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v2
    add-long/2addr v2, v0
  :L6
  .line 208
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/RequestFutureTarget;->isDone()Z
    move-result p1
    if-nez p1, :L7
    cmp-long p1, v0, v2
    if-gez p1, :L7
  .line 209
    iget-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->waiter:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    sub-long v0, v2, v0
    invoke-virtual { p1, p0, v0, v1 }, Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;->waitForTimeout(Ljava/lang/Object;J)V
  .line 210
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    goto :L6
  :L7
  .line 214
    invoke-static { }, Ljava/lang/Thread;->interrupted()Z
    move-result p1
    if-nez p1, :L12
  .line 216
    iget-boolean p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->loadFailed:Z
    if-nez p1, :L11
  .line 218
    iget-boolean p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->isCancelled:Z
    if-nez p1, :L10
  .line 220
    iget-boolean p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->resultReceived:Z
    if-eqz p1, :L9
  .line 224
    iget-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->resource:Ljava/lang/Object;
  :L8
    monitor-exit p0
    return-object p1
  :L9
  .line 221
    new-instance p1, Ljava/util/concurrent/TimeoutException;
    invoke-direct { p1 }, Ljava/util/concurrent/TimeoutException;-><init>()V
    throw p1
  :L10
  .line 219
    new-instance p1, Ljava/util/concurrent/CancellationException;
    invoke-direct { p1 }, Ljava/util/concurrent/CancellationException;-><init>()V
    throw p1
  :L11
  .line 217
    new-instance p1, Ljava/util/concurrent/ExecutionException;
    iget-object v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->exception:Lcom/bumptech/glide/load/engine/GlideException;
    invoke-direct { p1, v0 }, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V
    throw p1
  :L12
  .line 215
    new-instance p1, Ljava/lang/InterruptedException;
    invoke-direct { p1 }, Ljava/lang/InterruptedException;-><init>()V
    throw p1
  :L13
  .line 198
    new-instance p1, Ljava/util/concurrent/ExecutionException;
    iget-object v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->exception:Lcom/bumptech/glide/load/engine/GlideException;
    invoke-direct { p1, v0 }, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V
    throw p1
  :L14
  .line 196
    new-instance p1, Ljava/util/concurrent/CancellationException;
    invoke-direct { p1 }, Ljava/util/concurrent/CancellationException;-><init>()V
    throw p1
  :L15
    move-exception p1
    monitor-exit p0
  :L16
    throw p1
.end method

.method public cancel(Z)Z
  .catchall { :L0 .. :L3 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 4
  .line 97
    monitor-enter p0
  :L0
  .line 98
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/RequestFutureTarget;->isDone()Z
    move-result v0
    if-eqz v0, :L1
  .line 99
    monitor-exit p0
    const/4 p1, 0
    return p1
  :L1
    const/4 v0, 1
  .line 102
    iput-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->isCancelled:Z
  .line 103
    iget-object v1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->waiter:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    invoke-virtual { v1, p0 }, Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;->notifyAll(Ljava/lang/Object;)V
    const/4 v1, 0
    if-eqz p1, :L2
  .line 105
    iget-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->request:Lcom/bumptech/glide/request/Request;
  .line 106
    iput-object v1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->request:Lcom/bumptech/glide/request/Request;
    move-object v1, p1
  :L2
  .line 108
    monitor-exit p0
  :L3
    if-eqz v1, :L4
  .line 112
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->clear()V
  :L4
    return v0
  :L5
    move-exception p1
  :L6
  .line 108
    monitor-exit p0
  :L7
    throw p1
.end method

.method public get()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TR;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;,
      Ljava/util/concurrent/ExecutionException;
    }
  .end annotation
  .catch Ljava/util/concurrent/TimeoutException; { :L0 .. :L1 } :L2
  .registers 3
    const/4 v0, 0
  :L0
  .line 130
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/request/RequestFutureTarget;->doGet(Ljava/lang/Long;)Ljava/lang/Object;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 132
    new-instance v1, Ljava/lang/AssertionError;
    invoke-direct { v1, v0 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v1
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/util/concurrent/TimeUnit;",
      ")TR;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;,
      Ljava/util/concurrent/ExecutionException;,
      Ljava/util/concurrent/TimeoutException;
    }
  .end annotation
  .registers 4
  .line 139
    invoke-virtual { p3, p1, p2 }, Ljava/util/concurrent/TimeUnit;->toMillis(J)J
    move-result-wide p1
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/RequestFutureTarget;->doGet(Ljava/lang/Long;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public declared-synchronized getRequest()Lcom/bumptech/glide/request/Request;
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 161
    iget-object v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->request:Lcom/bumptech/glide/request/Request;
  :L1
    monitor-exit p0
    return-object v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public getSize(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
  .registers 4
  .line 145
    iget v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->width:I
    iget v1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->height:I
    invoke-interface { p1, v0, v1 }, Lcom/bumptech/glide/request/target/SizeReadyCallback;->onSizeReady(II)V
    return-void
.end method

.method public declared-synchronized isCancelled()Z
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 119
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->isCancelled:Z
  :L1
    monitor-exit p0
    return v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized isDone()Z
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 2
    monitor-enter p0
  :L0
  .line 124
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->isCancelled:Z
    if-nez v0, :L3
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->resultReceived:Z
    if-nez v0, :L3
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->loadFailed:Z
  :L1
    if-eqz v0, :L2
    goto :L3
  :L2
    const/4 v0, 0
    goto :L4
  :L3
    const/4 v0, 1
  :L4
    monitor-exit p0
    return v0
  :L5
    move-exception v0
  :L6
    monitor-exit p0
  :L7
    throw v0
.end method

.method public onDestroy()V
  .registers 1
    return-void
.end method

.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
  .registers 2
    return-void
.end method

.method public declared-synchronized onLoadFailed(Landroid/graphics/drawable/Drawable;)V
  .registers 2
    monitor-enter p0
  .line 180
    monitor-exit p0
    return-void
.end method

.method public declared-synchronized onLoadFailed(Lcom/bumptech/glide/load/engine/GlideException;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Z)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/GlideException;",
      "Ljava/lang/Object;",
      "Lcom/bumptech/glide/request/target/Target<",
      "TR;>;Z)Z"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
    const/4 p2, 1
  :L0
  .line 245
    iput-boolean p2, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->loadFailed:Z
  .line 246
    iput-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->exception:Lcom/bumptech/glide/load/engine/GlideException;
  .line 247
    iget-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->waiter:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    invoke-virtual { p1, p0 }, Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;->notifyAll(Ljava/lang/Object;)V
  :L1
  .line 248
    monitor-exit p0
    const/4 p1, 0
    return p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public onLoadStarted(Landroid/graphics/drawable/Drawable;)V
  .registers 2
    return-void
.end method

.method public declared-synchronized onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TR;",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "-TR;>;)V"
    }
  .end annotation
  .registers 3
    monitor-enter p0
  .line 187
    monitor-exit p0
    return-void
.end method

.method public declared-synchronized onResourceReady(Ljava/lang/Object;Ljava/lang/Object;Lcom/bumptech/glide/request/target/Target;Lcom/bumptech/glide/load/DataSource;Z)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TR;",
      "Ljava/lang/Object;",
      "Lcom/bumptech/glide/request/target/Target<",
      "TR;>;",
      "Lcom/bumptech/glide/load/DataSource;",
      "Z)Z"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 6
    monitor-enter p0
    const/4 p2, 1
  :L0
  .line 255
    iput-boolean p2, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->resultReceived:Z
  .line 256
    iput-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->resource:Ljava/lang/Object;
  .line 257
    iget-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->waiter:Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;
    invoke-virtual { p1, p0 }, Lcom/bumptech/glide/request/RequestFutureTarget$Waiter;->notifyAll(Ljava/lang/Object;)V
  :L1
  .line 258
    monitor-exit p0
    const/4 p1, 0
    return p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public onStart()V
  .registers 1
    return-void
.end method

.method public onStop()V
  .registers 1
    return-void
.end method

.method public removeCallback(Lcom/bumptech/glide/request/target/SizeReadyCallback;)V
  .registers 2
    return-void
.end method

.method public declared-synchronized setRequest(Lcom/bumptech/glide/request/Request;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 155
    iput-object p1, p0, Lcom/bumptech/glide/request/RequestFutureTarget;->request:Lcom/bumptech/glide/request/Request;
  :L1
  .line 156
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
