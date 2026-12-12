.class public Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
.super Ljava/lang/Object;
.source "DownloadStrategy.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;,
    Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;
  }
.end annotation

.field private final static FOUR_CONNECTION_UPPER_LIMIT:J = 104857600L

.field private final static ONE_CONNECTION_UPPER_LIMIT:J = 1048576L

.field private final static TAG:Ljava/lang/String; = "DownloadStrategy"

.field private final static THREE_CONNECTION_UPPER_LIMIT:J = 52428800L

.field private final static TMP_FILE_NAME_PATTERN:Ljava/util/regex/Pattern;

.field private final static TWO_CONNECTION_UPPER_LIMIT:J = 5242880L

.field isHasAccessNetworkStatePermission:Ljava/lang/Boolean;

.field private manager:Landroid/net/ConnectivityManager;

.method static constructor <clinit>()V
  .registers 1
  .line 139
    const-string v0, ".*\\\\|/([^\\\\|/|?]*)\\??"
  .line 140
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->TMP_FILE_NAME_PATTERN:Ljava/util/regex/Pattern;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 51
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 355
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isHasAccessNetworkStatePermission:Ljava/lang/Boolean;
  .line 356
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->manager:Landroid/net/ConnectivityManager;
    return-void
.end method

.method public determineBlockCount(Lcom/liulishuo/okdownload/DownloadTask;J)I
  .registers 6
  .line 72
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getSetConnectionCount()Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getSetConnectionCount()Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    return p1
  :L0
    const-wide/32 v0, 1048576
    cmp-long p1, p2, v0
    if-gez p1, :L1
    const/4 p1, 1
    return p1
  :L1
    const-wide/32 v0, 5242880
    cmp-long p1, p2, v0
    if-gez p1, :L2
    const/4 p1, 2
    return p1
  :L2
    const-wide/32 v0, 52428800
    cmp-long p1, p2, v0
    if-gez p1, :L3
    const/4 p1, 3
    return p1
  :L3
    const-wide/32 v0, 104857600
    cmp-long p1, p2, v0
    if-gez p1, :L4
    const/4 p1, 4
    return p1
  :L4
    const/4 p1, 5
    return p1
.end method

.method protected determineFilename(Ljava/lang/String;Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 172
    invoke-static { p1 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L4
  .line 174
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object p1
  .line 175
    sget-object p2, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->TMP_FILE_NAME_PATTERN:Ljava/util/regex/Pattern;
    invoke-virtual { p2, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p2
    const/4 v0, 0
  :L0
  .line 177
    invoke-virtual { p2 }, Ljava/util/regex/Matcher;->find()Z
    move-result v1
    if-eqz v1, :L1
    const/4 v0, 1
  .line 178
    invoke-virtual { p2, v0 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v0
    goto :L0
  :L1
  .line 181
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-eqz p2, :L2
  .line 182
    invoke-static { p1 }, Lcom/liulishuo/okdownload/core/Util;->md5(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L2
    if-eqz v0, :L3
    return-object v0
  :L3
  .line 186
    new-instance p1, Ljava/io/IOException;
    const-string p2, "Can't find valid filename."
    invoke-direct { p1, p2 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    return-object p1
.end method

.method public getPreconditionFailedCause(IZLcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Ljava/lang/String;)Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
  .registers 6
  .line 313
    invoke-virtual { p3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object p3
    const/16 v0, 412
    if-ne p1, v0, :L0
  .line 315
    sget-object p1, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->RESPONSE_PRECONDITION_FAILED:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object p1
  :L0
  .line 318
    invoke-static { p3 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L1
    invoke-static { p4 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L1
  .line 319
    invoke-virtual { p4, p3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p3
    if-nez p3, :L1
  .line 322
    sget-object p1, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->RESPONSE_ETAG_CHANGED:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object p1
  :L1
    const/16 p3, 201
    if-ne p1, p3, :L2
    if-eqz p2, :L2
  .line 332
    sget-object p1, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->RESPONSE_CREATED_RANGE_NOT_FROM_0:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object p1
  :L2
    const/16 p3, 205
    if-ne p1, p3, :L3
    if-eqz p2, :L3
  .line 336
    sget-object p1, Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;->RESPONSE_RESET_RANGE_NOT_FROM_0:Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    return-object p1
  :L3
    const/4 p1, 0
    return-object p1
.end method

.method public inspectAnotherSameInfo(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)Z
  .registers 11
  .line 101
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->isFilenameFromResponse()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 103
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->breakpointStore()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
    move-result-object v0
  .line 104
    invoke-interface { v0, p1, p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->findAnotherInfoFromCompare(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p1
    if-nez p1, :L1
    return v1
  :L1
  .line 107
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getId()I
    move-result v2
    invoke-interface { v0, v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->remove(I)V
  .line 109
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalOffset()J
    move-result-wide v2
  .line 110
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->reuseIdledSameInfoThresholdBytes()J
    move-result-wide v4
    cmp-long v0, v2, v4
    if-gtz v0, :L2
    return v1
  :L2
  .line 114
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L3
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getEtag()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    return v1
  :L3
  .line 118
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v2
    cmp-long p3, v2, p3
    if-eqz p3, :L4
    return v1
  :L4
  .line 122
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object p3
    if-eqz p3, :L6
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFile()Ljava/io/File;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/io/File;->exists()Z
    move-result p3
    if-nez p3, :L5
    goto :L6
  :L5
  .line 124
    invoke-virtual { p2, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->reuseBlocks(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .line 126
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p3, "Reuse another same info: "
    invoke-direct { p1, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "DownloadStrategy"
    invoke-static { p2, p1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    const/4 p1, 1
    return p1
  :L6
    return v1
.end method

.method public inspectFilenameFromResume(Ljava/lang/String;Lcom/liulishuo/okdownload/DownloadTask;)V
  .registers 4
  .line 144
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object v0
  .line 145
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 146
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilenameHolder()Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;->set(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public inspectNetworkAvailable()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/net/UnknownHostException;
    }
  .end annotation
  .registers 3
  .line 359
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isHasAccessNetworkStatePermission:Ljava/lang/Boolean;
    if-nez v0, :L0
  .line 360
    const-string v0, "android.permission.ACCESS_NETWORK_STATE"
  .line 361
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->checkPermission(Ljava/lang/String;)Z
    move-result v0
  .line 360
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isHasAccessNetworkStatePermission:Ljava/lang/Boolean;
  :L0
  .line 365
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isHasAccessNetworkStatePermission:Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-nez v0, :L1
    return-void
  :L1
  .line 367
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->manager:Landroid/net/ConnectivityManager;
    if-nez v0, :L2
  .line 368
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->context()Landroid/content/Context;
    move-result-object v0
    const-string v1, "connectivity"
  .line 369
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/net/ConnectivityManager;
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->manager:Landroid/net/ConnectivityManager;
  :L2
  .line 372
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->manager:Landroid/net/ConnectivityManager;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isNetworkAvailable(Landroid/net/ConnectivityManager;)Z
    move-result v0
    if-eqz v0, :L3
    return-void
  :L3
  .line 373
    new-instance v0, Ljava/net/UnknownHostException;
    const-string v1, "network is not available!"
    invoke-direct { v0, v1 }, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public inspectNetworkOnWifi(Lcom/liulishuo/okdownload/DownloadTask;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 378
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isHasAccessNetworkStatePermission:Ljava/lang/Boolean;
    if-nez v0, :L0
  .line 379
    const-string v0, "android.permission.ACCESS_NETWORK_STATE"
  .line 380
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->checkPermission(Ljava/lang/String;)Z
    move-result v0
  .line 379
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isHasAccessNetworkStatePermission:Ljava/lang/Boolean;
  :L0
  .line 383
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->isWifiRequired()Z
    move-result p1
    if-nez p1, :L1
    return-void
  :L1
  .line 385
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->isHasAccessNetworkStatePermission:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L4
  .line 392
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->manager:Landroid/net/ConnectivityManager;
    if-nez p1, :L2
  .line 393
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/OkDownload;->context()Landroid/content/Context;
    move-result-object p1
    const-string v0, "connectivity"
  .line 394
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/net/ConnectivityManager;
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->manager:Landroid/net/ConnectivityManager;
  :L2
  .line 397
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->manager:Landroid/net/ConnectivityManager;
    invoke-static { p1 }, Lcom/liulishuo/okdownload/core/Util;->isNetworkNotOnWifiType(Landroid/net/ConnectivityManager;)Z
    move-result p1
    if-nez p1, :L3
    return-void
  :L3
  .line 398
    new-instance p1, Lcom/liulishuo/okdownload/core/exception/NetworkPolicyException;
    invoke-direct { p1 }, Lcom/liulishuo/okdownload/core/exception/NetworkPolicyException;-><init>()V
    throw p1
  :L4
  .line 386
    new-instance p1, Ljava/io/IOException;
    const-string v0, "required for access network state but don't have the permission of Manifest.permission.ACCESS_NETWORK_STATE, please declare this permission first on your AndroidManifest, so we can handle the case of downloading required wifi state."
    invoke-direct { p1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public isServerCanceled(IZ)Z
  .registers 6
    const/16 v0, 206
    const/4 v1, 1
    const/16 v2, 200
    if-eq p1, v0, :L0
    if-eq p1, v2, :L0
    return v1
  :L0
    if-ne p1, v2, :L1
    if-eqz p2, :L1
    return v1
  :L1
    const/4 p1, 0
    return p1
.end method

.method public isUseMultiBlock(Z)Z
  .registers 3
  .line 133
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->outputStreamFactory()Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
    move-result-object v0
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;->supportSeek()Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
  :L0
    return p1
.end method

.method public resumeAvailableResponseCheck(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;ILcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;
  .registers 5
  .line 68
    new-instance v0, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;
    invoke-direct { v0, p1, p2, p3 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$ResumeAvailableResponseCheck;-><init>(Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;ILcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    return-object v0
.end method

.method public reuseIdledSameInfoThresholdBytes()J
  .registers 3
    const-wide/16 v0, 10240
    return-wide v0
.end method

.method public validFilenameFromResponse(Ljava/lang/String;Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L2
  .registers 5
  .line 153
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L4
  .line 154
    invoke-virtual { p0, p1, p2 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->determineFilename(Ljava/lang/String;Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/String;
    move-result-object p1
  .line 157
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L4
  .line 158
    monitor-enter p2
  :L0
  .line 159
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
  .line 160
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilenameHolder()Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;->set(Ljava/lang/String;)V
  .line 161
    invoke-virtual { p3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFilenameHolder()Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;
    move-result-object p3
    invoke-virtual { p3, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;->set(Ljava/lang/String;)V
  :L1
  .line 164
    monitor-exit p2
    goto :L4
  :L2
    move-exception p1
    monitor-exit p2
  :L3
    throw p1
  :L4
    return-void
.end method

.method public validFilenameFromStore(Lcom/liulishuo/okdownload/DownloadTask;)Z
  .registers 4
  .line 199
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->breakpointStore()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
    move-result-object v0
  .line 200
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;->getResponseFilename(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 203
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilenameHolder()Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy$FilenameHolder;->set(Ljava/lang/String;)V
    const/4 p1, 1
    return p1
.end method

.method public validInfoOnCompleted(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
  .registers 12
  .line 211
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
    invoke-interface { p2, v0 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->getAfterCompleted(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p2
    if-nez p2, :L4
  .line 213
    new-instance p2, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getParentFile()Ljava/io/File;
    move-result-object v2
  .line 214
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object v3
    invoke-direct { p2, v0, v1, v2, v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;-><init>(ILjava/lang/String;Ljava/io/File;Ljava/lang/String;)V
  .line 216
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUri()Landroid/net/Uri;
    move-result-object v0
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->isUriContentScheme(Landroid/net/Uri;)Z
    move-result v0
    if-eqz v0, :L1
  .line 217
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUri()Landroid/net/Uri;
    move-result-object v0
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/Util;->getSizeFromContentUri(Landroid/net/Uri;)J
    move-result-wide v0
  :L0
    move-wide v7, v0
    goto :L3
  :L1
  .line 219
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v0
    if-nez v0, :L2
  .line 222
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "file is not ready on valid info for task on complete state "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "DownloadStrategy"
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
    const-wide/16 v0, 0
    goto :L0
  :L2
  .line 225
    invoke-virtual { v0 }, Ljava/io/File;->length()J
    move-result-wide v0
    goto :L0
  :L3
  .line 228
    new-instance v0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    const-wide/16 v3, 0
    move-object v2, v0
    move-wide v5, v7
    invoke-direct/range { v2 .. v8 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;-><init>(JJJ)V
    invoke-virtual { p2, v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->addBlock(Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;)V
  :L4
  .line 230
    invoke-static { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask$TaskHideWrapper;->setBreakpointInfo(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    return-void
.end method
