.class public Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$AssistExtend;
.implements Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
.source "Listener4SpeedAssistExtend.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;,
    Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$AssistExtend;",
    "Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator<",
    "Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;",
    ">;"
  }
.end annotation

.field private callback:Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create(I)Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
  .registers 3
  .line 101
    new-instance v0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
    invoke-direct { v0, p1 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;-><init>(I)V
    return-object v0
.end method

.method public bridge synthetic create(I)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
  .registers 2
  .line 31
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;->create(I)Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
    move-result-object p1
    return-object p1
.end method

.method public dispatchBlockEnd(Lcom/liulishuo/okdownload/DownloadTask;ILcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;)Z
  .registers 6
  .line 69
    move-object v0, p3
    check-cast v0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
  .line 71
    iget-object v1, v0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->blockSpeeds:Landroid/util/SparseArray;
    invoke-virtual { v1, p2 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/liulishuo/okdownload/SpeedCalculator;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/SpeedCalculator;->endTask()V
  .line 73
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;->callback:Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;
    if-eqz v1, :L0
  .line 74
    iget-object p3, p3, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { p3, p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object p3
  .line 75
    invoke-virtual { v0, p2 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->getBlockSpeed(I)Lcom/liulishuo/okdownload/SpeedCalculator;
    move-result-object v0
  .line 74
    invoke-interface { v1, p1, p2, p3, v0 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;->blockEnd(Lcom/liulishuo/okdownload/DownloadTask;ILcom/liulishuo/okdownload/core/breakpoint/BlockInfo;Lcom/liulishuo/okdownload/SpeedCalculator;)V
  :L0
    const/4 p1, 1
    return p1
.end method

.method public dispatchFetchProgress(Lcom/liulishuo/okdownload/DownloadTask;IJLcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;)Z
  .registers 14
  .line 53
    move-object v0, p5
    check-cast v0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
  .line 55
    iget-object v1, v0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->blockSpeeds:Landroid/util/SparseArray;
    invoke-virtual { v1, p2 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/liulishuo/okdownload/SpeedCalculator;
    invoke-virtual { v1, p3, p4 }, Lcom/liulishuo/okdownload/SpeedCalculator;->downloading(J)V
  .line 56
    iget-object v1, v0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->taskSpeed:Lcom/liulishuo/okdownload/SpeedCalculator;
    invoke-virtual { v1, p3, p4 }, Lcom/liulishuo/okdownload/SpeedCalculator;->downloading(J)V
  .line 58
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;->callback:Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;
    if-eqz v2, :L0
  .line 59
    iget-object p3, p5, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->blockCurrentOffsetMap:Landroid/util/SparseArray;
    invoke-virtual { p3, p2 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/lang/Long;
    invoke-virtual { p3 }, Ljava/lang/Long;->longValue()J
    move-result-wide v5
  .line 60
    invoke-virtual { v0, p2 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->getBlockSpeed(I)Lcom/liulishuo/okdownload/SpeedCalculator;
    move-result-object v7
    move-object v3, p1
    move v4, p2
  .line 59
    invoke-interface/range { v2 .. v7 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;->progressBlock(Lcom/liulishuo/okdownload/DownloadTask;IJLcom/liulishuo/okdownload/SpeedCalculator;)V
  .line 61
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;->callback:Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;
    iget-wide p2, p5, Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;->currentOffset:J
    iget-object p4, v0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->taskSpeed:Lcom/liulishuo/okdownload/SpeedCalculator;
    invoke-interface { p1, v3, p2, p3, p4 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;->progress(Lcom/liulishuo/okdownload/DownloadTask;JLcom/liulishuo/okdownload/SpeedCalculator;)V
  :L0
    const/4 p1, 1
    return p1
.end method

.method public dispatchInfoReady(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;ZLcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;)Z
  .registers 6
  .line 44
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;->callback:Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;
    if-eqz v0, :L0
  .line 45
    check-cast p4, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;->infoReady(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;ZLcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;)V
  :L0
    const/4 p1, 1
    return p1
.end method

.method public dispatchTaskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;Lcom/liulishuo/okdownload/core/listener/assist/Listener4Assist$Listener4Model;)Z
  .registers 6
  .line 84
    check-cast p4, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;
  .line 86
    iget-object v0, p4, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->taskSpeed:Lcom/liulishuo/okdownload/SpeedCalculator;
    if-eqz v0, :L0
  .line 87
    iget-object p4, p4, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedModel;->taskSpeed:Lcom/liulishuo/okdownload/SpeedCalculator;
  .line 88
    invoke-virtual { p4 }, Lcom/liulishuo/okdownload/SpeedCalculator;->endTask()V
    goto :L1
  :L0
  .line 90
    new-instance p4, Lcom/liulishuo/okdownload/SpeedCalculator;
    invoke-direct { p4 }, Lcom/liulishuo/okdownload/SpeedCalculator;-><init>()V
  :L1
  .line 93
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;->callback:Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;
    if-eqz v0, :L2
  .line 94
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;->taskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;Lcom/liulishuo/okdownload/SpeedCalculator;)V
  :L2
    const/4 p1, 1
    return p1
.end method

.method public setCallback(Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;)V
  .registers 2
  .line 38
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend;->callback:Lcom/liulishuo/okdownload/core/listener/assist/Listener4SpeedAssistExtend$Listener4SpeedCallback;
    return-void
.end method
