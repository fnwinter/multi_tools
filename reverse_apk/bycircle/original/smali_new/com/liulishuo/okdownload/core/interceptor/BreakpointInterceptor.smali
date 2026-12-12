.class public Lcom/liulishuo/okdownload/core/interceptor/BreakpointInterceptor;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Connect;
.implements Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Fetch;
.source "BreakpointInterceptor.java"

.field private final static CONTENT_RANGE_RIGHT_VALUE:Ljava/util/regex/Pattern;

.field private final static TAG:Ljava/lang/String; = "BreakpointInterceptor"

.method static constructor <clinit>()V
  .registers 1
  .line 135
    const-string v0, ".*\\d+ *- *(\\d+) */ *\\d+"
  .line 136
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/liulishuo/okdownload/core/interceptor/BreakpointInterceptor;->CONTENT_RANGE_RIGHT_VALUE:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static getRangeRightFromContentRange(Ljava/lang/String;)J
  .registers 3
  .line 164
    sget-object v0, Lcom/liulishuo/okdownload/core/interceptor/BreakpointInterceptor;->CONTENT_RANGE_RIGHT_VALUE:Ljava/util/regex/Pattern;
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  .line 165
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
  .line 166
    invoke-virtual { p0, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
    return-wide v0
  :L0
    const-wide/16 v0, -1
    return-wide v0
.end method

.method getExactContentLengthRangeFrom0(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)J
  .registers 8
  .line 143
    const-string v0, "Content-Range"
    invoke-interface { p1, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 145
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    const-wide/16 v2, 0
    if-nez v1, :L0
  .line 146
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/interceptor/BreakpointInterceptor;->getRangeRightFromContentRange(Ljava/lang/String;)J
    move-result-wide v0
    cmp-long v4, v0, v2
    if-lez v4, :L0
    const-wide/16 v4, 1
    add-long/2addr v0, v4
    goto :L1
  :L0
    const-wide/16 v0, -1
  :L1
    cmp-long v2, v0, v2
    if-gez v2, :L2
  .line 153
    const-string v2, "Content-Length"
    invoke-interface { p1, v2 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 154
    invoke-static { p1 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L2
  .line 155
    invoke-static { p1 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  :L2
    return-wide v0
.end method

.method public interceptConnect(Lcom/liulishuo/okdownload/core/download/DownloadChain;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L4 .. :L6 } :L6
  .registers 15
  .line 48
    const-string v0, "Update store failed!"
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->processConnect()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
    move-result-object v1
  .line 49
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getInfo()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object v2
  .line 51
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getCache()Lcom/liulishuo/okdownload/core/download/DownloadCache;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isInterrupt()Z
    move-result v3
    if-nez v3, :L7
  .line 55
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result v3
    const/4 v4, 1
    if-ne v3, v4, :L3
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->isChunked()Z
    move-result v3
    if-nez v3, :L3
  .line 58
    invoke-virtual { p0, v1 }, Lcom/liulishuo/okdownload/core/interceptor/BreakpointInterceptor;->getExactContentLengthRangeFrom0(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)J
    move-result-wide v5
  .line 59
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v7
    const-wide/16 v9, 0
    cmp-long v3, v5, v9
    if-lez v3, :L3
    cmp-long v3, v5, v7
    if-eqz v3, :L3
  .line 61
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v11, "SingleBlock special check: the response instance-length["
    invoke-direct { v3, v11 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v11, "] isn't equal to the instance length from trial-connection["
    invoke-virtual { v3, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v7, v8 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v7, "]"
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v7, "BreakpointInterceptor"
    invoke-static { v7, v3 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v3, 0
  .line 64
    invoke-virtual { v2, v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v8
  .line 65
    invoke-virtual { v8 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getRangeLeft()J
    move-result-wide v11
    cmp-long v8, v11, v9
    if-eqz v8, :L0
    goto :L1
  :L0
    move v4, v3
  :L1
  .line 67
    new-instance v3, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    invoke-direct { v3, v9, v10, v5, v6 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;-><init>(JJ)V
  .line 68
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->resetBlockInfos()V
  .line 69
    invoke-virtual { v2, v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->addBlock(Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;)V
    if-nez v4, :L2
  .line 77
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v3
  .line 78
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getTask()Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object v4
    sget-object v5, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->CONTENT_LENGTH_CHANGED:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    invoke-interface { v3, v4, v2, v5 }, Lcom/liulishuo/okdownload/DownloadListener;->downloadFromBeginning(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
    goto :L3
  :L2
  .line 74
    const-string p1, "Discard breakpoint because of on this special case, we have to download from beginning"
    invoke-static { v7, p1 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  .line 75
    new-instance v0, Lcom/liulishuo/okdownload/core/exception/RetryException;
    invoke-direct { v0, p1 }, Lcom/liulishuo/okdownload/core/exception/RetryException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 83
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getDownloadStore()Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    move-result-object p1
  :L4
  .line 85
    invoke-interface { p1, v2 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->update(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Z
    move-result p1
    if-eqz p1, :L5
    return-object v1
  :L5
  .line 86
    new-instance p1, Ljava/io/IOException;
    invoke-direct { p1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
    move-exception p1
  .line 89
    new-instance v1, Ljava/io/IOException;
    invoke-direct { v1, v0, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
  :L7
  .line 52
    sget-object p1, Lcom/liulishuo/okdownload/core/exception/InterruptException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;
    throw p1
.end method

.method public interceptFetch(Lcom/liulishuo/okdownload/core/download/DownloadChain;)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L2 .. :L3 } :L8
  .registers 14
  .line 97
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getResponseContentLength()J
    move-result-wide v0
  .line 98
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getBlockIndex()I
    move-result v2
    const-wide/16 v3, -1
    cmp-long v5, v0, v3
    if-eqz v5, :L0
    const/4 v5, 1
    goto :L1
  :L0
    const/4 v5, 0
  :L1
  .line 104
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    move-result-object v6
    const-wide/16 v7, 0
  :L2
  .line 108
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->loopFetch()J
    move-result-wide v9
  :L3
    cmp-long v11, v9, v3
    if-nez v11, :L7
  .line 117
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->flushNoCallbackIncreaseBytes()V
  .line 118
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getCache()Lcom/liulishuo/okdownload/core/download/DownloadCache;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isUserCanceled()Z
    move-result p1
    if-nez p1, :L4
    invoke-virtual { v6, v2 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->done(I)V
  :L4
    if-eqz v5, :L6
  .line 123
    invoke-virtual { v6, v2 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->inspectComplete(I)V
    cmp-long p1, v7, v0
    if-nez p1, :L5
    goto :L6
  :L5
  .line 127
    new-instance p1, Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Fetch-length isn't equal to the response content-length, "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v7, v8 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "!= "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
    return-wide v7
  :L7
    add-long/2addr v7, v9
    goto :L2
  :L8
    move-exception v0
  .line 117
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->flushNoCallbackIncreaseBytes()V
  .line 118
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getCache()Lcom/liulishuo/okdownload/core/download/DownloadCache;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isUserCanceled()Z
    move-result p1
    if-nez p1, :L9
    invoke-virtual { v6, v2 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->done(I)V
  :L9
  .line 119
    throw v0
.end method
