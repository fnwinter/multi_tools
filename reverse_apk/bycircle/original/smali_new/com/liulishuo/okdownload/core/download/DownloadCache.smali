.class public Lcom/liulishuo/okdownload/core/download/DownloadCache;
.super Ljava/lang/Object;
.source "DownloadCache.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/core/download/DownloadCache$PreError;
  }
.end annotation

.field private volatile fileBusyAfterRun:Z

.field private final outputStream:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;

.field private volatile preAllocateFailed:Z

.field private volatile preconditionFailed:Z

.field private volatile realCause:Ljava/io/IOException;

.field private redirectLocation:Ljava/lang/String;

.field private volatile serverCanceled:Z

.field private volatile unknownError:Z

.field private volatile userCanceled:Z

.method private constructor <init>()V
  .registers 2
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 50
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->outputStream:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    return-void
.end method

.method constructor <init>(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;)V
  .registers 2
  .line 45
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 46
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->outputStream:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    return-void
.end method

.method public catchException(Ljava/io/IOException;)V
  .registers 4
  .line 132
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isUserCanceled()Z
    move-result v0
    if-eqz v0, :L0
    goto :L5
  :L0
  .line 134
    instance-of v0, p1, Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;
    if-eqz v0, :L1
  .line 135
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setPreconditionFailed(Ljava/io/IOException;)V
    return-void
  :L1
  .line 136
    instance-of v0, p1, Lcom/liulishuo/okdownload/core/exception/ServerCanceledException;
    if-eqz v0, :L2
  .line 137
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setServerCanceled(Ljava/io/IOException;)V
    return-void
  :L2
  .line 138
    sget-object v0, Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/FileBusyAfterRunException;
    if-ne p1, v0, :L3
  .line 139
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setFileBusyAfterRun()V
    return-void
  :L3
  .line 140
    instance-of v0, p1, Lcom/liulishuo/okdownload/core/exception/PreAllocateException;
    if-eqz v0, :L4
  .line 141
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setPreAllocateFailed(Ljava/io/IOException;)V
    return-void
  :L4
  .line 142
    sget-object v0, Lcom/liulishuo/okdownload/core/exception/InterruptException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;
    if-eq p1, v0, :L5
  .line 143
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setUnknownError(Ljava/io/IOException;)V
  .line 144
    instance-of v0, p1, Ljava/net/SocketException;
    if-nez v0, :L5
  .line 146
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "catch unknown error "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "DownloadCache"
    invoke-static { v0, p1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  :L5
    return-void
.end method

.method getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->outputStream:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    if-eqz v0, :L0
    return-object v0
  :L0
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-direct { v0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw v0
.end method

.method getRealCause()Ljava/io/IOException;
  .registers 2
  .line 91
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->realCause:Ljava/io/IOException;
    return-object v0
.end method

.method getRedirectLocation()Ljava/lang/String;
  .registers 2
  .line 63
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->redirectLocation:Ljava/lang/String;
    return-object v0
.end method

.method getResumeFailedCause()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
  .registers 2
  .line 95
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->realCause:Ljava/io/IOException;
    check-cast v0, Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/exception/ResumeFailedException;->getResumeFailedCause()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    move-result-object v0
    return-object v0
.end method

.method isFileBusyAfterRun()Z
  .registers 2
  .line 83
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->fileBusyAfterRun:Z
    return v0
.end method

.method public isInterrupt()Z
  .registers 2
  .line 99
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->preconditionFailed:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->userCanceled:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->serverCanceled:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->unknownError:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->fileBusyAfterRun:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->preAllocateFailed:Z
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method public isPreAllocateFailed()Z
  .registers 2
  .line 87
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->preAllocateFailed:Z
    return v0
.end method

.method isPreconditionFailed()Z
  .registers 2
  .line 67
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->preconditionFailed:Z
    return v0
.end method

.method isServerCanceled()Z
  .registers 2
  .line 75
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->serverCanceled:Z
    return v0
.end method

.method isUnknownError()Z
  .registers 2
  .line 79
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->unknownError:Z
    return v0
.end method

.method public isUserCanceled()Z
  .registers 2
  .line 71
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->userCanceled:Z
    return v0
.end method

.method public setFileBusyAfterRun()V
  .registers 2
    const/4 v0, 1
  .line 113
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->fileBusyAfterRun:Z
    return-void
.end method

.method public setPreAllocateFailed(Ljava/io/IOException;)V
  .registers 3
    const/4 v0, 1
  .line 127
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->preAllocateFailed:Z
  .line 128
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->realCause:Ljava/io/IOException;
    return-void
.end method

.method public setPreconditionFailed(Ljava/io/IOException;)V
  .registers 3
    const/4 v0, 1
  .line 104
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->preconditionFailed:Z
  .line 105
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->realCause:Ljava/io/IOException;
    return-void
.end method

.method setRedirectLocation(Ljava/lang/String;)V
  .registers 2
  .line 59
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->redirectLocation:Ljava/lang/String;
    return-void
.end method

.method public setServerCanceled(Ljava/io/IOException;)V
  .registers 3
    const/4 v0, 1
  .line 117
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->serverCanceled:Z
  .line 118
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->realCause:Ljava/io/IOException;
    return-void
.end method

.method public setUnknownError(Ljava/io/IOException;)V
  .registers 3
    const/4 v0, 1
  .line 122
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->unknownError:Z
  .line 123
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->realCause:Ljava/io/IOException;
    return-void
.end method

.method setUserCanceled()V
  .registers 2
    const/4 v0, 1
  .line 109
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCache;->userCanceled:Z
    return-void
.end method
