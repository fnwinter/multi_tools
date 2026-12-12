.class public Lcom/liulishuo/okdownload/core/download/ConnectTrial;
.super Ljava/lang/Object;
.source "ConnectTrial.java"

.field private final static CONTENT_DISPOSITION_NON_QUOTED_PATTERN:Ljava/util/regex/Pattern;

.field private final static CONTENT_DISPOSITION_QUOTED_PATTERN:Ljava/util/regex/Pattern;

.field private final static TAG:Ljava/lang/String; = "ConnectTrial"

.field private acceptRange:Z

.field private final info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;

.field private instanceLength:J

.field private responseCode:I

.field private responseEtag:Ljava/lang/String;

.field private responseFilename:Ljava/lang/String;

.field private final task:Lcom/liulishuo/okdownload/DownloadTask;

.method static constructor <clinit>()V
  .registers 1
  .line 191
    const-string v0, "attachment;\\s*filename\\s*=\\s*\"([^\"]*)\""
  .line 192
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->CONTENT_DISPOSITION_QUOTED_PATTERN:Ljava/util/regex/Pattern;
  .line 194
    const-string v0, "attachment;\\s*filename\\s*=\\s*(.*)"
  .line 195
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->CONTENT_DISPOSITION_NON_QUOTED_PATTERN:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .registers 3
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 67
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 68
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    return-void
.end method

.method private static findEtag(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Ljava/lang/String;
  .registers 2
  .line 237
    const-string v0, "Etag"
    invoke-interface { p0, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static findFilename(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 188
    const-string v0, "Content-Disposition"
    invoke-interface { p0, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->parseContentDisposition(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static findInstanceLength(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)J
  .registers 6
  .line 242
    const-string v0, "Content-Range"
  .line 243
    invoke-interface { p0, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 242
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->parseContentRangeFoInstanceLength(Ljava/lang/String;)J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long v4, v0, v2
    if-eqz v4, :L0
    return-wide v0
  :L0
  .line 247
    const-string v0, "Transfer-Encoding"
  .line 248
    invoke-interface { p0, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 247
    invoke-static { p0 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->parseTransferEncoding(Ljava/lang/String;)Z
    move-result p0
    if-nez p0, :L1
  .line 250
    const-string p0, "ConnectTrial"
    const-string v0, "Transfer-Encoding isn't chunked but there is no valid instance length found either!"
    invoke-static { p0, v0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  :L1
    return-wide v2
.end method

.method private static isAcceptRange(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 180
    invoke-interface { p0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseCode()I
    move-result v0
    const/16 v1, 206
    if-ne v0, v1, :L0
    const/4 p0, 1
    return p0
  :L0
  .line 182
    const-string v0, "Accept-Ranges"
    invoke-interface { p0, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 183
    const-string v0, "bytes"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method private static parseContentDisposition(Ljava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/IllegalStateException; { :L0 .. :L5 } :L6
  .registers 6
    const-string v0, "The filename ["
    const/4 v1, 0
    if-nez p0, :L0
    return-object v1
  :L0
  .line 213
    sget-object v2, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->CONTENT_DISPOSITION_QUOTED_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v2, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v2
  .line 214
    invoke-virtual { v2 }, Ljava/util/regex/Matcher;->find()Z
    move-result v3
    const/4 v4, 1
    if-eqz v3, :L1
  .line 215
    invoke-virtual { v2, v4 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p0
    goto :L3
  :L1
  .line 217
    sget-object v2, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->CONTENT_DISPOSITION_NON_QUOTED_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { v2, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  .line 218
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    if-eqz v2, :L2
  .line 219
    invoke-virtual { p0, v4 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object p0
    goto :L3
  :L2
    move-object p0, v1
  :L3
    if-eqz p0, :L5
  .line 223
    const-string v2, "../"
    invoke-virtual { p0, v2 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L4
    goto :L5
  :L4
  .line 224
    new-instance v2, Lcom/liulishuo/okdownload/core/exception/DownloadSecurityException;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, "] from the response is not allowable, because it contains '../', which can raise the directory traversal vulnerability"
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v2, p0 }, Lcom/liulishuo/okdownload/core/exception/DownloadSecurityException;-><init>(Ljava/lang/String;)V
    throw v2
  :L5
    return-object p0
  :L6
    return-object v1
.end method

.method private static parseContentRangeFoInstanceLength(Ljava/lang/String;)J
  .catch Ljava/lang/NumberFormatException; { :L1 .. :L2 } :L3
  .registers 6
    const-wide/16 v0, -1
    if-nez p0, :L0
    return-wide v0
  :L0
  .line 322
    const-string v2, "/"
    invoke-virtual { p0, v2 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
  .line 323
    array-length v3, v2
    const/4 v4, 2
    if-lt v3, v4, :L4
    const/4 v3, 1
  :L1
  .line 325
    aget-object v2, v2, v3
    invoke-static { v2 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  :L2
    return-wide v0
  :L3
  .line 327
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "parse instance length failed with "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v2, "ConnectTrial"
    invoke-static { v2, p0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  :L4
    return-wide v0
.end method

.method private static parseTransferEncoding(Ljava/lang/String;)Z
  .registers 2
    if-eqz p0, :L0
  .line 316
    const-string v0, "chunked"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public executeTrial()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L6
  .registers 7
    const-string v0, "task["
  .line 72
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object v1
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1, v2 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->inspectNetworkOnWifi(Lcom/liulishuo/okdownload/DownloadTask;)V
  .line 73
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->inspectNetworkAvailable()V
  .line 75
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/OkDownload;->connectionFactory()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
    move-result-object v1
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1, v2 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;->create(Ljava/lang/String;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    move-result-object v1
  :L0
  .line 78
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L1
  .line 79
    const-string v2, "If-Match"
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object v3
    invoke-interface { v1, v2, v3 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 81
    const-string v2, "Range"
    const-string v3, "bytes=0-0"
    invoke-interface { v1, v2, v3 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 82
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getHeaderMapFields()Ljava/util/Map;
    move-result-object v2
    if-eqz v2, :L2
  .line 83
    invoke-static { v2, v1 }, Lcom/liulishuo/okdownload/core/Util;->addUserRequestHeaderField(Ljava/util/Map;Lcom/liulishuo/okdownload/core/connection/DownloadConnection;)V
  :L2
  .line 85
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v2
  .line 86
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->getRequestProperties()Ljava/util/Map;
    move-result-object v3
  .line 87
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-interface { v2, v4, v3 }, Lcom/liulishuo/okdownload/DownloadListener;->connectTrialStart(Lcom/liulishuo/okdownload/DownloadTask;Ljava/util/Map;)V
  .line 89
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->execute()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
    move-result-object v3
  .line 90
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-interface { v3 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getRedirectLocation()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Lcom/liulishuo/okdownload/DownloadTask;->setRedirectLocation(Ljava/lang/String;)V
  .line 91
    const-string v4, "ConnectTrial"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, "] redirect location: "
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v5, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 92
    invoke-virtual { v5 }, Lcom/liulishuo/okdownload/DownloadTask;->getRedirectLocation()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 91
    invoke-static { v4, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 94
    invoke-interface { v3 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseCode()I
    move-result v0
    iput v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseCode:I
  .line 95
    invoke-static { v3 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->isAcceptRange(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->acceptRange:Z
  .line 96
    invoke-static { v3 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->findInstanceLength(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)J
    move-result-wide v4
    iput-wide v4, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->instanceLength:J
  .line 97
    invoke-static { v3 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->findEtag(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseEtag:Ljava/lang/String;
  .line 98
    invoke-static { v3 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->findFilename(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseFilename:Ljava/lang/String;
  .line 99
    invoke-interface { v3 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderFields()Ljava/util/Map;
    move-result-object v0
    if-nez v0, :L3
  .line 100
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  :L3
  .line 101
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    iget v5, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseCode:I
    invoke-interface { v2, v4, v5, v0 }, Lcom/liulishuo/okdownload/DownloadListener;->connectTrialEnd(Lcom/liulishuo/okdownload/DownloadTask;ILjava/util/Map;)V
  .line 103
    iget-wide v4, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->instanceLength:J
    invoke-virtual { p0, v4, v5, v3 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->isNeedTrialHeadMethodForInstanceLength(JLcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Z
    move-result v0
  :L4
  .line 106
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->release()V
    if-eqz v0, :L5
  .line 110
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->trialHeadMethodForInstanceLength()V
  :L5
    return-void
  :L6
    move-exception v0
  .line 106
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->release()V
  .line 107
    throw v0
.end method

.method public getInstanceLength()J
  .registers 3
  .line 120
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->instanceLength:J
    return-wide v0
.end method

.method public getResponseCode()I
  .registers 2
  .line 165
    iget v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseCode:I
    return v0
.end method

.method public getResponseEtag()Ljava/lang/String;
  .registers 2
  .line 147
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseEtag:Ljava/lang/String;
    return-object v0
.end method

.method public getResponseFilename()Ljava/lang/String;
  .registers 2
  .line 156
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseFilename:Ljava/lang/String;
    return-object v0
.end method

.method public isAcceptRange()Z
  .registers 2
  .line 129
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->acceptRange:Z
    return v0
.end method

.method public isChunked()Z
  .registers 5
  .line 138
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->instanceLength:J
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isEtagOverdue()Z
  .registers 3
  .line 175
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->responseEtag:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method isNeedTrialHeadMethodForInstanceLength(JLcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;)Z
  .registers 6
    const-wide/16 v0, -1
    cmp-long p1, p1, v0
    const/4 p2, 0
    if-eqz p1, :L0
    return p2
  :L0
  .line 264
    const-string p1, "Content-Range"
    invoke-interface { p3, p1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L1
  .line 265
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    if-lez p1, :L1
    return p2
  :L1
  .line 270
    const-string p1, "Transfer-Encoding"
  .line 271
    invoke-interface { p3, p1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 270
    invoke-static { p1 }, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->parseTransferEncoding(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L2
    return p2
  :L2
  .line 277
    const-string p1, "Content-Length"
    invoke-interface { p3, p1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L4
  .line 278
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    if-gtz p1, :L3
    goto :L4
  :L3
    const/4 p1, 1
    return p1
  :L4
    return p2
.end method

.method trialHeadMethodForInstanceLength()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L3
  .registers 7
  .line 295
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->connectionFactory()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 296
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;->create(Ljava/lang/String;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    move-result-object v0
  .line 297
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v1
  :L0
  .line 299
    const-string v2, "HEAD"
    invoke-interface { v0, v2 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->setRequestMethod(Ljava/lang/String;)Z
  .line 300
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getHeaderMapFields()Ljava/util/Map;
    move-result-object v2
    if-eqz v2, :L1
  .line 301
    invoke-static { v2, v0 }, Lcom/liulishuo/okdownload/core/Util;->addUserRequestHeaderField(Ljava/util/Map;Lcom/liulishuo/okdownload/core/connection/DownloadConnection;)V
  :L1
  .line 303
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->getRequestProperties()Ljava/util/Map;
    move-result-object v3
    invoke-interface { v1, v2, v3 }, Lcom/liulishuo/okdownload/DownloadListener;->connectTrialStart(Lcom/liulishuo/okdownload/DownloadTask;Ljava/util/Map;)V
  .line 304
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->execute()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
    move-result-object v2
  .line 305
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-interface { v2 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseCode()I
    move-result v4
  .line 306
    invoke-interface { v2 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderFields()Ljava/util/Map;
    move-result-object v5
  .line 305
    invoke-interface { v1, v3, v4, v5 }, Lcom/liulishuo/okdownload/DownloadListener;->connectTrialEnd(Lcom/liulishuo/okdownload/DownloadTask;ILjava/util/Map;)V
  .line 308
    const-string v1, "Content-Length"
  .line 309
    invoke-interface { v2, v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 308
    invoke-static { v1 }, Lcom/liulishuo/okdownload/core/Util;->parseContentLength(Ljava/lang/String;)J
    move-result-wide v1
    iput-wide v1, p0, Lcom/liulishuo/okdownload/core/download/ConnectTrial;->instanceLength:J
  :L2
  .line 311
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->release()V
    return-void
  :L3
    move-exception v1
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->release()V
  .line 312
    throw v1
.end method
