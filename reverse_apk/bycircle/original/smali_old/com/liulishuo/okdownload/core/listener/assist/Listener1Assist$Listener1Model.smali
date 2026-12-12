.class public Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
.source "Listener1Assist.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Listener1Model"
.end annotation

.field blockCount:I

.field final currentOffset:Ljava/util/concurrent/atomic/AtomicLong;

.field final id:I

.field volatile isFirstConnect:Ljava/lang/Boolean;

.field isFromResumed:Ljava/lang/Boolean;

.field isStarted:Ljava/lang/Boolean;

.field totalLength:J

.method constructor <init>(I)V
  .registers 3
  .line 133
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 131
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct { v0 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
  .line 134
    iput p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->id:I
    return-void
.end method

.method public getId()I
  .registers 2
  .line 142
    iget v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->id:I
    return v0
.end method

.method public getTotalLength()J
  .registers 3
  .line 138
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->totalLength:J
    return-wide v0
.end method

.method public onInfoValid(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .registers 8
  .line 146
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result v0
    iput v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->blockCount:I
  .line 147
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->totalLength:J
  .line 148
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalOffset()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V
  .line 150
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->isStarted:Ljava/lang/Boolean;
    const/4 v0, 0
    if-nez p1, :L0
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->isStarted:Ljava/lang/Boolean;
  :L0
  .line 151
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->isFromResumed:Ljava/lang/Boolean;
    const/4 v1, 1
    if-nez p1, :L2
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { p1 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long p1, v2, v4
    if-lez p1, :L1
    move v0, v1
  :L1
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->isFromResumed:Ljava/lang/Boolean;
  :L2
  .line 152
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->isFirstConnect:Ljava/lang/Boolean;
    if-nez p1, :L3
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;->isFirstConnect:Ljava/lang/Boolean;
  :L3
    return-void
.end method
