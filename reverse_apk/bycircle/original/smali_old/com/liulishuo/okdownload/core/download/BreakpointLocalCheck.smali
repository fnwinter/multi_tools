.class public Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;
.super Ljava/lang/Object;
.source "BreakpointLocalCheck.java"

.field private dirty:Z

.field fileExist:Z

.field private final info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;

.field infoRight:Z

.field outputStreamSupport:Z

.field private final responseInstanceLength:J

.field private final task:Lcom/liulishuo/okdownload/DownloadTask;

.method public constructor <init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)V
  .registers 5
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 55
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 56
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .line 57
    iput-wide p3, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->responseInstanceLength:J
    return-void
.end method

.method public check()V
  .registers 3
  .line 131
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->isFileExistToResume()Z
    move-result v0
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->fileExist:Z
  .line 132
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->isInfoRightToResume()Z
    move-result v0
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->infoRight:Z
  .line 133
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->isOutputStreamSupportResume()Z
    move-result v0
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->outputStreamSupport:Z
  .line 134
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->infoRight:Z
    if-eqz v1, :L1
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->fileExist:Z
    if-eqz v1, :L1
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->dirty:Z
    return-void
.end method

.method public getCauseOrThrow()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
  .registers 4
  .line 77
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->infoRight:Z
    if-nez v0, :L0
  .line 78
    sget-object v0, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->INFO_DIRTY:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object v0
  :L0
  .line 79
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->fileExist:Z
    if-nez v0, :L1
  .line 80
    sget-object v0, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->FILE_NOT_EXIST:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object v0
  :L1
  .line 81
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->outputStreamSupport:Z
    if-nez v0, :L2
  .line 82
    sget-object v0, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->OUTPUT_STREAM_NOT_SUPPORT:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object v0
  :L2
  .line 85
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "No cause find with dirty: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-boolean v2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->dirty:Z
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public isDirty()Z
  .registers 2
  .line 68
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->dirty:Z
    return v0
.end method

.method public isFileExistToResume()Z
  .registers 7
  .line 121
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getUri()Landroid/net/Uri;
    move-result-object v0
  .line 122
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isUriContentScheme(Landroid/net/Uri;)Z
    move-result v1
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v1, :L2
  .line 123
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->getSizeFromContentUri(Landroid/net/Uri;)J
    move-result-wide v0
    const-wide/16 v4, 0
    cmp-long v0, v0, v4
    if-lez v0, :L0
    goto :L1
  :L0
    move v2, v3
  :L1
    return v2
  :L2
  .line 125
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L3
  .line 126
    invoke-virtual { v0 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L3
    goto :L4
  :L3
    move v2, v3
  :L4
    return v2
.end method

.method public isInfoRightToResume()Z
  .registers 9
  .line 89
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result v0
    const/4 v1, 0
    if-gtz v0, :L0
    return v1
  :L0
  .line 92
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->isChunked()Z
    move-result v2
    if-eqz v2, :L1
    return v1
  :L1
  .line 93
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object v2
    if-nez v2, :L2
    return v1
  :L2
  .line 94
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v2
  .line 95
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object v3
    invoke-virtual { v3, v2 }, Ljava/io/File;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L3
    return v1
  :L3
  .line 96
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/io/File;->length()J
    move-result-wide v2
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v4
    cmp-long v2, v2, v4
    if-lez v2, :L4
    return v1
  :L4
  .line 98
    iget-wide v2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->responseInstanceLength:J
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-lez v2, :L5
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v2
    iget-wide v6, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->responseInstanceLength:J
    cmp-long v2, v2, v6
    if-eqz v2, :L5
    return v1
  :L5
    move v2, v1
  :L6
    if-ge v2, v0, :L8
  .line 103
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v3, v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v3
  .line 104
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getContentLength()J
    move-result-wide v6
    cmp-long v3, v6, v4
    if-gtz v3, :L7
    return v1
  :L7
    add-int/lit8 v2, v2, 1
    goto :L6
  :L8
    const/4 v0, 1
    return v0
.end method

.method public isOutputStreamSupportResume()Z
  .registers 5
  .line 111
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->outputStreamFactory()Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
    move-result-object v0
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;->supportSeek()Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
  .line 114
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result v0
    const/4 v2, 0
    if-eq v0, v1, :L1
    return v2
  :L1
  .line 115
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object v0
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0, v3 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->isPreAllocateLength(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result v0
    if-eqz v0, :L2
    return v2
  :L2
    return v1
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 138
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "fileExist["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->fileExist:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] infoRight["
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->infoRight:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] outputStreamSupport["
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->outputStreamSupport:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 141
    invoke-super { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
