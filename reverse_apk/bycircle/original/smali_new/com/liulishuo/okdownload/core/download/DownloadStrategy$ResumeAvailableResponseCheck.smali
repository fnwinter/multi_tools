.class public Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;
.super Ljava/lang/Object;
.source "DownloadStrategy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ResumeAvailableResponseCheck"
.end annotation

.field private blockIndex:I

.field private connected:Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;

.field private info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;

.method protected constructor <init>(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;ILcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .registers 4
  .line 281
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 282
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->connected:Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
  .line 283
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .line 284
    iput p2, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->blockIndex:I
    return-void
.end method

.method public inspect()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 11
  .line 288
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    iget v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->blockIndex:I
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v0
  .line 289
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->connected:Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseCode()I
    move-result v1
  .line 290
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->connected:Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
    const-string v3, "Etag"
    invoke-interface { v2, v3 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 292
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object v3
  .line 293
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v4
    const-wide/16 v6, 0
    cmp-long v4, v4, v6
    const/4 v5, 1
    const/4 v8, 0
    if-eqz v4, :L0
    move v4, v5
    goto :L1
  :L0
    move v4, v8
  :L1
    iget-object v9, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v3, v1, v4, v9, v2 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->getPreconditionFailedCause(IZLcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Ljava/lang/String;)Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    move-result-object v2
    if-nez v2, :L5
  .line 300
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object v2
  .line 301
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v3
    cmp-long v3, v3, v6
    if-eqz v3, :L2
    goto :L3
  :L2
    move v5, v8
  :L3
    invoke-virtual { v2, v1, v5 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isServerCanceled(IZ)Z
    move-result v2
    if-nez v2, :L4
    return-void
  :L4
  .line 304
    new-instance v2, Lcom/liulishuo/okdownload/core/exception/ServerCanceledException;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v3
    invoke-direct { v2, v1, v3, v4 }, Lcom/liulishuo/okdownload/core/exception/ServerCanceledException;-><init>(IJ)V
    throw v2
  :L5
  .line 297
    new-instance v0, Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;
    invoke-direct { v0, v2 }, Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;-><init>(Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
    throw v0
.end method
