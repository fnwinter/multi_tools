.class public abstract Lcom/liulishuo/okdownload/core/NamedRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "NamedRunnable.java"

.field protected final name:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/NamedRunnable;->name:Ljava/lang/String;
    return-void
.end method

.method protected abstract execute()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
.end method

.method protected abstract finished()V
.end method

.method protected abstract interrupted(Ljava/lang/InterruptedException;)V
.end method

.method public final run()V
  .catch Ljava/lang/InterruptedException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L5 } :L2
  .registers 4
  .line 29
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v0
  .line 30
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/NamedRunnable;->name:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/Thread;->setName(Ljava/lang/String;)V
  :L0
  .line 32
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/NamedRunnable;->execute()V
  :L1
  .line 37
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/Thread;->setName(Ljava/lang/String;)V
  .line 38
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/NamedRunnable;->finished()V
    return-void
  :L2
    move-exception v1
    goto :L6
  :L3
    move-exception v1
  :L4
  .line 34
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Thread;->interrupt()V
  .line 35
    invoke-virtual { p0, v1 }, Lcom/liulishuo/okdownload/core/NamedRunnable;->interrupted(Ljava/lang/InterruptedException;)V
  :L5
  .line 37
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/Thread;->setName(Ljava/lang/String;)V
  .line 38
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/NamedRunnable;->finished()V
    return-void
  :L6
  .line 37
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/Thread;->setName(Ljava/lang/String;)V
  .line 38
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/NamedRunnable;->finished()V
  .line 39
    throw v1
.end method
