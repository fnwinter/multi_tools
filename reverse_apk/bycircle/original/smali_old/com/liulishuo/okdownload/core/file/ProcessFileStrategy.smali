.class public Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
.super Ljava/lang/Object;
.source "ProcessFileStrategy.java"

.field private final fileLock:Lcom/liulishuo/okdownload/core/file/FileLock;

.method public constructor <init>()V
  .registers 2
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-instance v0, Lcom/liulishuo/okdownload/core/file/FileLock;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/file/FileLock;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->fileLock:Lcom/liulishuo/okdownload/core/file/FileLock;
    return-void
.end method

.method public completeProcessStream(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;Lcom/liulishuo/okdownload/DownloadTask;)V
  .registers 3
    return-void
.end method

.method public createProcessStream(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
  .registers 5
  .line 35
    new-instance v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    invoke-direct { v0, p1, p2, p3 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;-><init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
    return-object v0
.end method

.method public discardProcess(Lcom/liulishuo/okdownload/DownloadTask;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 44
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object p1
    if-nez p1, :L0
    return-void
  :L0
  .line 48
    invoke-virtual { p1 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p1 }, Ljava/io/File;->delete()Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
  .line 49
    new-instance p1, Ljava/io/IOException;
    const-string v0, "Delete file failed!"
    invoke-direct { p1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    return-void
.end method

.method public getFileLock()Lcom/liulishuo/okdownload/core/file/FileLock;
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->fileLock:Lcom/liulishuo/okdownload/core/file/FileLock;
    return-object v0
.end method

.method public isPreAllocateLength(Lcom/liulishuo/okdownload/DownloadTask;)Z
  .registers 3
  .line 59
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->outputStreamFactory()Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
    move-result-object v0
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;->supportSeek()Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 62
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getSetPreAllocateLength()Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getSetPreAllocateLength()Ljava/lang/Boolean;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method
