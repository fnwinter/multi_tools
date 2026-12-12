.class public Lcom/liulishuo/okdownload/StatusUtil;
.super Ljava/lang/Object;
.source "StatusUtil.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/StatusUtil$Status;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static createFinder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
  .registers 4
  .line 115
    new-instance v0, Lcom/liulishuo/okdownload/DownloadTask$Builder;
    invoke-direct { v0, p0, p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .line 116
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask$Builder;->build()Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p0
    return-object p0
.end method

.method public static getCurrentInfo(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 2
  .line 104
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->breakpointStore()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
    move-result-object v0
  .line 105
    invoke-interface { v0, p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->findOrCreateId(Lcom/liulishuo/okdownload/DownloadTask;)I
    move-result p0
  .line 107
    invoke-interface { v0, p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->get(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p0
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 109
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->copy()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p0
  :L1
    return-object p0
.end method

.method public static getCurrentInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 3
  .line 100
    invoke-static { p0, p1, p2 }, Lcom/liulishuo/okdownload/StatusUtil;->createFinder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p0
    invoke-static { p0 }, Lcom/liulishuo/okdownload/StatusUtil;->getCurrentInfo(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p0
    return-object p0
.end method

.method public static getStatus(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/StatusUtil$Status;
  .registers 4
  .line 36
    invoke-static { p0 }, Lcom/liulishuo/okdownload/StatusUtil;->isCompletedOrUnknown(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/StatusUtil$Status;
    move-result-object v0
  .line 37
    sget-object v1, Lcom/liulishuo/okdownload/StatusUtil$Status;->COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;
    if-ne v0, v1, :L0
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L0
  .line 39
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/OkDownload;->downloadDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
    move-result-object v1
  .line 41
    invoke-virtual { v1, p0 }, Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;->isPending(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result v2
    if-eqz v2, :L1
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->PENDING:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L1
  .line 42
    invoke-virtual { v1, p0 }, Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;->isRunning(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result p0
    if-eqz p0, :L2
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->RUNNING:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L2
    return-object v0
.end method

.method public static getStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/StatusUtil$Status;
  .registers 3
  .line 49
    invoke-static { p0, p1, p2 }, Lcom/liulishuo/okdownload/StatusUtil;->createFinder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p0
    invoke-static { p0 }, Lcom/liulishuo/okdownload/StatusUtil;->getStatus(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/StatusUtil$Status;
    move-result-object p0
    return-object p0
.end method

.method public static isCompleted(Lcom/liulishuo/okdownload/DownloadTask;)Z
  .registers 2
  .line 53
    invoke-static { p0 }, Lcom/liulishuo/okdownload/StatusUtil;->isCompletedOrUnknown(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/StatusUtil$Status;
    move-result-object p0
    sget-object v0, Lcom/liulishuo/okdownload/StatusUtil$Status;->COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;
    if-ne p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static isCompleted(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
  .registers 3
  .line 94
    invoke-static { p0, p1, p2 }, Lcom/liulishuo/okdownload/StatusUtil;->createFinder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p0
    invoke-static { p0 }, Lcom/liulishuo/okdownload/StatusUtil;->isCompleted(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result p0
    return p0
.end method

.method public static isCompletedOrUnknown(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/StatusUtil$Status;
  .registers 10
  .line 57
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->breakpointStore()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
    move-result-object v0
  .line 58
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->get(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object v1
  .line 60
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object v2
  .line 61
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadTask;->getParentFile()Ljava/io/File;
    move-result-object v3
  .line 62
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v4
    if-eqz v1, :L3
  .line 65
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->isChunked()Z
    move-result p0
    if-nez p0, :L0
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v5
    const-wide/16 v7, 0
    cmp-long p0, v5, v7
    if-gtz p0, :L0
  .line 66
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->UNKNOWN:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L0
    if-eqz v4, :L1
  .line 67
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object p0
    invoke-virtual { v4, p0 }, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L1
  .line 68
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result p0
    if-eqz p0, :L1
  .line 69
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalOffset()J
    move-result-wide v5
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v7
    cmp-long p0, v5, v7
    if-nez p0, :L1
  .line 70
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L1
    if-nez v2, :L2
  .line 71
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object p0
    if-eqz p0, :L2
  .line 72
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/io/File;->exists()Z
    move-result p0
    if-eqz p0, :L2
  .line 73
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->IDLE:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L2
    if-eqz v4, :L6
  .line 74
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object p0
    invoke-virtual { v4, p0 }, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L6
  .line 75
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result p0
    if-eqz p0, :L6
  .line 76
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->IDLE:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L3
  .line 78
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->isOnlyMemoryCache()Z
    move-result v1
    if-nez v1, :L7
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->isFileDirty(I)Z
    move-result v1
    if-eqz v1, :L4
    goto :L7
  :L4
    if-eqz v4, :L5
  .line 80
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :L5
  .line 81
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L5
  .line 83
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object p0
    invoke-interface { v0, p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->getResponseFilename(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L6
  .line 84
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, v3, p0 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result p0
    if-eqz p0, :L6
  .line 85
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->COMPLETED:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L6
  .line 89
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->UNKNOWN:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
  :L7
  .line 79
    sget-object p0, Lcom/liulishuo/okdownload/StatusUtil$Status;->UNKNOWN:Lcom/liulishuo/okdownload/StatusUtil$Status;
    return-object p0
.end method

.method public static isSameTaskPendingOrRunning(Lcom/liulishuo/okdownload/DownloadTask;)Z
  .registers 2
  .line 31
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->downloadDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;->findSameTask(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method
